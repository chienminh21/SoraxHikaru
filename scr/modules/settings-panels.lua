--@part modules/settings-panels
    ---------------------------------------------------------------
    -- Module settings and notification panels (opened by the gear and the bell of a module)
    -- spec = { Title, Subtitle, Rows = function() return { row, ... } end }
    -- row  = { Type = "Toggle" | "Segmented" | "Keybind" | "Slider" | "Button", Name, Get(), Set(value),
    --          Options, Min, Max, Step, Action() }
    ---------------------------------------------------------------
    local modulePanel = nil

    local function closeModulePanel()
        if not modulePanel then
            return
        end
        local open = modulePanel
        modulePanel = nil
        open.cleanup()
        open.overlay:Destroy()
    end

    local function openModulePanel(spec)
        closeModulePanel()

        local T = CurrentTheme
        local panelConnections = {}
        local rowConnections = {}
        local viewport = workspace.CurrentCamera.ViewportSize
        local panelScale = math.clamp(math.min((viewport.X - 24) / 324, (viewport.Y - 24) / 420), 0.55, 1)
        local semibold = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

        local Overlay = mk('TextButton', {
            Name = 'ModulePanelOverlay',
            Text = '',
            AutoButtonColor = false,
            Position = UDim2.new(0, 0, 0, -100),
            Size = UDim2.new(1, 0, 1, 100),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 100,
        }, MainGui)

        local Card = mk('Frame', {
            Name = 'ModulePanelCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 300, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = T.ModuleBackground,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 101,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, Card)
        mk('UIStroke', { Color = T.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)
        local CardScale = mk('UIScale', { Scale = panelScale * 0.92 }, Card)
        mk('UIPadding', {
            PaddingTop = UDim.new(0, 18),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 18),
        }, Card)
        mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)

        local Header = mk('Frame', { Name = 'PanelHeader', BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 1 }, Card)
        mk('TextLabel', {
            Name = 'PanelTitle',
            Size = UDim2.new(1, -40, 0, 18),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(spec.Title or 'Module'),
            ZIndex = 102,
        }, Header)
        mk('TextLabel', {
            Name = 'Description',
            Position = UDim2.fromOffset(0, 19),
            Size = UDim2.new(1, -40, 0, 14),
            BackgroundTransparency = 1,
            FontFace = semibold,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = tostring(spec.Subtitle or ''),
            ZIndex = 102,
        }, Header)
        local CloseButton = mk('TextButton', {
            Name = 'PanelClose',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(26, 26),
            AutoButtonColor = false,
            BackgroundColor3 = T.Card,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = T.TextSecondary,
            Text = 'X',
            ZIndex = 103,
        }, Header)
        mk('UICorner', { CornerRadius = UDim.new(0, 6) }, CloseButton)

        -- The body is as tall as its rows but never taller than the screen leaves room for: longer content scrolls
        local Body = mk('ScrollingFrame', {
            Name = 'PanelBody',
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = T.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ClipsDescendants = true,
            LayoutOrder = 2,
            ZIndex = 102,
        }, Card)
        local BodyLayout = mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Body)
        mk('UIPadding', { PaddingRight = UDim.new(0, 8) }, Body)
        local maxBodyHeight = math.clamp(math.floor(viewport.Y / panelScale) - 150, 120, 340)
        local function fitBody()
            Body.Size = UDim2.new(1, 0, 0, math.min(BodyLayout.AbsoluteContentSize.Y, maxBodyHeight))
        end
        table.insert(panelConnections, BodyLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(fitBody))

        local function clearRows()
            for _, connection in ipairs(rowConnections) do
                connection:Disconnect()
            end
            table.clear(rowConnections)
            for _, child in ipairs(Body:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end
        end

        local render

        local function addRow(row, order)
            local Line = mk('Frame', {
                Name = 'PanelRow',
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = order,
            }, Body)
            mk('UIListLayout', { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, Line)

            if row.Type == 'Button' then
                local Button = mk('TextButton', {
                    Name = 'PanelButton',
                    Size = UDim2.new(1, 0, 0, 26),
                    AutoButtonColor = false,
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.15,
                    BorderSizePixel = 0,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = row.Name,
                    ZIndex = 103,
                }, Line)
                mk('UICorner', { CornerRadius = UDim.new(0, 6) }, Button)
                mk('UIStroke', { Color = T.Accent, Transparency = 0.4 }, Button)
                table.insert(rowConnections, Button.MouseEnter:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), { BackgroundTransparency = 0 }):Play()
                end))
                table.insert(rowConnections, Button.MouseLeave:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), { BackgroundTransparency = 0.15 }):Play()
                end))
                table.insert(rowConnections, Button.MouseButton1Click:Connect(function()
                    row.Action()
                    render()
                end))
                return
            end

            local Top = mk('Frame', { Name = 'PanelTop', Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1 }, Line)
            mk('TextLabel', {
                Name = 'PanelLabel',
                Size = UDim2.new(1, -90, 1, 0),
                BackgroundTransparency = 1,
                FontFace = semibold,
                TextSize = 11,
                TextColor3 = T.TextPrimary,
                TextTransparency = 0.2,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = row.Name,
                ZIndex = 103,
            }, Top)

            if row.Type == 'Toggle' then
                local state = row.Get() == true
                local Track = mk('TextButton', {
                    Name = 'PanelToggle',
                    Text = '',
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(25, 12),
                    BackgroundColor3 = state and T.Accent or Color3.new(0, 0, 0),
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Track)
                local Knob = mk('Frame', {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = state and UDim2.fromScale(0.53, 0.5) or UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    BackgroundColor3 = state and T.Accent or T.ToggleOff,
                    BackgroundTransparency = 0.2,
                    BorderSizePixel = 0,
                    ZIndex = 104,
                }, Track)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Knob)
                table.insert(rowConnections, Track.MouseButton1Click:Connect(function()
                    state = not state
                    local info = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    TweenService:Create(Track, info, { BackgroundColor3 = state and T.Accent or Color3.new(0, 0, 0) }):Play()
                    TweenService:Create(Knob, info, {
                        BackgroundColor3 = state and T.Accent or T.ToggleOff,
                        Position = state and UDim2.fromScale(0.53, 0.5) or UDim2.fromScale(0, 0.5),
                    }):Play()
                    row.Set(state)
                end))

            elseif row.Type == 'Segmented' then
                local Segments = mk('Frame', {
                    Name = 'PanelSegments',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(0, 22),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(0, 4) }, Segments)
                mk('UIListLayout', { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Segments)
                mk('UIPadding', { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) }, Segments)
                local buttons = {}
                local function paint(value)
                    for option, button in pairs(buttons) do
                        local selected = option == value
                        button.BackgroundTransparency = selected and 0.7 or 1
                        button.TextTransparency = selected and 0.1 or 0.6
                    end
                end
                for index, option in ipairs(row.Options) do
                    local Button = mk('TextButton', {
                        AutoButtonColor = false,
                        Size = UDim2.fromOffset(0, 18),
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = T.Accent,
                        BorderSizePixel = 0,
                        FontFace = semibold,
                        TextSize = 10,
                        TextColor3 = T.TextPrimary,
                        Text = option,
                        LayoutOrder = index,
                        ZIndex = 104,
                    }, Segments)
                    mk('UICorner', { CornerRadius = UDim.new(0, 3) }, Button)
                    mk('UIPadding', { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, Button)
                    buttons[option] = Button
                    table.insert(rowConnections, Button.MouseButton1Click:Connect(function()
                        row.Set(option)
                        paint(option)
                    end))
                end
                paint(row.Get())

            elseif row.Type == 'Keybind' then
                local Chip = mk('TextButton', {
                    Name = 'PanelKeybind',
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(72, 20),
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                    FontFace = semibold,
                    TextSize = 10,
                    TextColor3 = T.TextPrimary,
                    Text = row.Get() or 'None',
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(0, 3) }, Chip)
                local listening = false
                table.insert(rowConnections, Chip.MouseButton1Click:Connect(function()
                    if listening or Library._choosing_keybind then
                        return
                    end
                    listening = true
                    Library._choosing_keybind = true
                    Chip.Text = '...'

                    local connection
                    connection = UserInputService.InputBegan:Connect(function(input)
                        if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
                            return
                        end
                        connection:Disconnect()
                        listening = false
                        -- Escape also closes the panel: keep the "choosing" flag until this frame is over
                        task.defer(function()
                            Library._choosing_keybind = false
                        end)
                        if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
                            row.Set(nil)
                        else
                            row.Set(input.KeyCode)
                        end
                        Chip.Text = row.Get() or 'None'
                    end)
                    table.insert(rowConnections, connection)
                end))

            elseif row.Type == 'Slider' then
                local minimum, maximum, step = row.Min or 0, row.Max or 100, row.Step
                local value = math.clamp(row.Get() or minimum, minimum, maximum)
                local ValueLabel = mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(60, 13),
                    BackgroundTransparency = 1,
                    FontFace = semibold,
                    TextSize = 10,
                    TextColor3 = T.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = tostring(value),
                    ZIndex = 103,
                }, Top)
                local Holder = mk('Frame', { Name = 'PanelSlider', Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, LayoutOrder = 2 }, Line)
                local Bar = mk('Frame', {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 4),
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Holder)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Bar)
                local BarFill = mk('Frame', { Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Accent, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 104 }, Bar)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, BarFill)
                local BarKnob = mk('Frame', {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(8, 8),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 105,
                }, Bar)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, BarKnob)

                local function renderSlider()
                    local fraction = maximum == minimum and 0 or (value - minimum) / (maximum - minimum)
                    BarFill.Size = UDim2.fromScale(fraction, 1)
                    BarKnob.Position = UDim2.fromScale(fraction, 0.5)
                    ValueLabel.Text = tostring(value)
                end
                renderSlider()

                local function setFromPosition(position)
                    local fraction = math.clamp((position.X - Bar.AbsolutePosition.X) / math.max(Bar.AbsoluteSize.X, 1), 0, 1)
                    local newValue = minimum + (maximum - minimum) * fraction
                    if step and step > 0 then
                        newValue = math.clamp(math.floor(newValue / step + 0.5) * step, minimum, maximum)
                    end
                    if newValue ~= value then
                        value = newValue
                        renderSlider()
                        row.Set(value)
                    end
                end

                local dragging = false
                table.insert(rowConnections, Holder.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        setFromPosition(input.Position)
                    end
                end))
                table.insert(rowConnections, UserInputService.InputChanged:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        setFromPosition(input.Position)
                    end
                end))
                table.insert(rowConnections, UserInputService.InputEnded:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                        dragging = false
                    end
                end))
            end
        end

        -- Builds the rows again from the current values (after Reset)
        render = function()
            clearRows()
            for index, row in ipairs(spec.Rows()) do
                addRow(row, index)
            end
            fitBody()
        end
        render()

        table.insert(panelConnections, Overlay.MouseButton1Click:Connect(closeModulePanel))
        table.insert(panelConnections, CloseButton.MouseButton1Click:Connect(closeModulePanel))
        table.insert(panelConnections, UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Escape and not Library._choosing_keybind then
                closeModulePanel()
            end
        end))

        modulePanel = {
            overlay = Overlay,
            cleanup = function()
                for _, connection in ipairs(panelConnections) do
                    connection:Disconnect()
                end
                clearRows()
            end,
        }

        TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 0.45 }):Play()
        TweenService:Create(CardScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = panelScale }):Play()
    end

