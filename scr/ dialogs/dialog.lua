--@part dialogs/dialog
    ---------------------------------------------------------------
    -- Dialog (modal window with icon, title, text and buttons)
    --   Window:Dialog({ Icon, IconThemed, Title, Content, Dismissible, Buttons = {
    --       { Title, Icon, Variant = "Primary" | "Secondary" | "Destructive" | "Tertiary", Callback, Close = true } } })
    ---------------------------------------------------------------
    function self:Dialog(config)
        config = config or {}
        local T = CurrentTheme
        local closed = false
        local accentB = T.Accent:Lerp(Color3.fromRGB(139, 92, 246), 0.55)

        local Overlay = mk('TextButton', {
            Name = 'DialogOverlay',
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
            Name = 'DialogCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 50),
            Size = UDim2.new(0, 300, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = T.ModuleBackground,
            BorderSizePixel = 0,
            ZIndex = 101,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, Card)
        mk('UIStroke', { Color = T.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)
        local CardScale = mk('UIScale', { Scale = 0.92 }, Card)
        local targetScale = math.clamp((workspace.CurrentCamera.ViewportSize.X - 24) / 324, 0.6, 1)
        mk('UIPadding', {
            PaddingTop = UDim.new(0, 18),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 18),
        }, Card)
        mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)

        -- Header: icon + title
        local Header = mk('Frame', {
            Name = 'DialogHeader',
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 24),
            LayoutOrder = 1,
        }, Card)

        local titleX = 0
        if config.Icon ~= nil and config.Icon ~= '' then
            local DialogIcon = mk('ImageLabel', {
                Name = 'DialogIcon',
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                BackgroundTransparency = 1,
                ZIndex = 102,
            }, Header)
            if applyIcon(DialogIcon, config.Icon, config.IconThemed and T.Accent or nil) then
                titleX = 30
            else
                DialogIcon:Destroy()
            end
        end

        mk('TextLabel', {
            Name = 'DialogTitle',
            Position = UDim2.fromOffset(titleX, 0),
            Size = UDim2.new(1, -titleX, 1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(config.Title or 'Dialog'),
            ZIndex = 102,
        }, Header)

        if config.Content and config.Content ~= '' then
            mk('TextLabel', {
                Name = 'DialogContent',
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Font = Enum.Font.Gotham,
                TextSize = 12,
                TextColor3 = T.TextSecondary,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Text = tostring(config.Content),
                LayoutOrder = 2,
                ZIndex = 102,
            }, Card)
        end

        local Row = mk('Frame', {
            Name = 'DialogButtons',
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            LayoutOrder = 3,
        }, Card)
        mk('UIListLayout', {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, Row)

        local dialog = {}

        local function close()
            if closed then return end
            closed = true
            TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
            local out = TweenService:Create(CardScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.92 })
            out:Play()
            out.Completed:Once(function()
                Overlay:Destroy()
            end)
        end
        dialog.Close = close
        dialog.Destroy = close
        dialog.Overlay = Overlay

        local buttons = config.Buttons
        if type(buttons) ~= 'table' or #buttons == 0 then
            buttons = { { Title = 'OK', Variant = 'Primary' } }
        end

        for index, info in ipairs(buttons) do
            local variant = info.Variant or (index == 1 and 'Primary' or 'Secondary')
            local background, foreground = T.Card, T.TextPrimary
            local backgroundTransparency = 0
            local useStroke, useGradient = true, false

            if variant == 'Primary' then
                background, foreground = Color3.new(1, 1, 1), contrastText(T.Accent)
                useStroke, useGradient = false, true
            elseif variant == 'Destructive' then
                background, foreground = Color3.fromRGB(240, 85, 85), Color3.new(1, 1, 1)
                useStroke = false
            elseif variant == 'Tertiary' then
                backgroundTransparency, foreground = 1, T.TextSecondary
                useStroke = false
            end

            local Button = mk('TextButton', {
                Name = 'DialogButton',
                Text = '',
                AutoButtonColor = false,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = background,
                BackgroundTransparency = backgroundTransparency,
                BorderSizePixel = 0,
                LayoutOrder = index,
                ZIndex = 102,
            }, Row)
            mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Button)
            mk('UIPadding', { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Button)
            if useStroke then
                mk('UIStroke', { Color = T.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Button)
            end
            if useGradient then
                mk('UIGradient', { Color = ColorSequence.new(T.Accent, accentB) }, Button)
            end

            local Inner = mk('Frame', {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                ZIndex = 103,
            }, Button)
            mk('UIListLayout', {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, Inner)

            if info.Icon ~= nil and info.Icon ~= '' then
                local ButtonIcon = mk('ImageLabel', {
                    Name = 'ButtonIcon',
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundTransparency = 1,
                    ImageColor3 = foreground,
                    LayoutOrder = 1,
                    ZIndex = 104,
                }, Inner)
                if not applyIcon(ButtonIcon, info.Icon) then
                    ButtonIcon:Destroy()
                end
            end

            mk('TextLabel', {
                Name = 'ButtonText',
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = foreground,
                Text = tostring(info.Title or 'Button'),
                LayoutOrder = 2,
                ZIndex = 104,
            }, Inner)

            Button.MouseEnter:Connect(function()
                if variant == 'Primary' or variant == 'Destructive' then
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundTransparency = 0.12 }):Play()
                elseif variant == 'Tertiary' then
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundTransparency = 0.6 }):Play()
                else
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundColor3 = T.Card:Lerp(T.Accent, 0.15) }):Play()
                end
            end)
            Button.MouseLeave:Connect(function()
                TweenService:Create(Button, TweenInfo.new(0.15), {
                    BackgroundTransparency = backgroundTransparency,
                    BackgroundColor3 = background,
                }):Play()
            end)

            Button.MouseButton1Click:Connect(function()
                if info.Callback then
                    local ok, err = pcall(info.Callback)
                    if not ok then
                        warn('[Sora x Hikaru] dialog callback error:', err)
                    end
                end
                if info.Close ~= false then
                    close()
                end
            end)
        end

        Overlay.MouseButton1Click:Connect(function()
            if config.Dismissible then
                close()
            end
        end)

        TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 0.45 }):Play()
        TweenService:Create(CardScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = targetScale }):Play()

        return dialog
    end

