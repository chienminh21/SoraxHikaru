--@part window/command-palette
    if GG.CommandPalette then
        local PALETTE_ROW_HEIGHT = 38
        local PALETTE_VISIBLE_ROWS = 8
        local paletteOpen = false
        local paletteRows = {}   -- { kind = 'command' | 'entry', command | entry, title, subtitle, label }
        local paletteButtons = {}
        local selectedIndex = 1

        local Overlay = mk('TextButton', {
            Name = 'CommandPaletteOverlay',
            Text = '',
            AutoButtonColor = false,
            Visible = false,
            Position = UDim2.new(0, 0, 0, -100),
            Size = UDim2.new(1, 0, 1, 100),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            ZIndex = 120,
        }, MainGui)

        local PaletteCard = mk('Frame', {
            Name = 'CommandPaletteCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 70),
            Size = UDim2.fromOffset(420, 58),
            BackgroundColor3 = CurrentTheme.ModuleBackground,
            BorderSizePixel = 0,
            ZIndex = 121,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, PaletteCard)
        local PaletteStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, PaletteCard)
        mk('UIScale', { Scale = math.clamp((workspace.CurrentCamera.ViewportSize.X - 24) / 440, 0.6, 1) }, PaletteCard)

        local PaletteInput = mk('TextBox', {
            Name = 'CommandPaletteInput',
            Position = UDim2.fromOffset(12, 12),
            Size = UDim2.new(1, -24, 0, 34),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            Font = Enum.Font.Gotham,
            TextSize = 13,
            TextColor3 = CurrentTheme.TextPrimary,
            PlaceholderText = 'Type to find a feature or a command...',
            PlaceholderColor3 = CurrentTheme.TextSecondary,
            Text = '',
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 122,
        }, PaletteCard)
        mk('UICorner', { CornerRadius = UDim.new(0, 8) }, PaletteInput)
        mk('UIPadding', { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, PaletteInput)

        local PaletteResults = mk('ScrollingFrame', {
            Name = 'CommandPaletteResults',
            Position = UDim2.fromOffset(10, 54),
            Size = UDim2.new(1, -20, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = CurrentTheme.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 122,
        }, PaletteCard)
        mk('UIListLayout', { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, PaletteResults)

        -- Commands: the built-in ones are made each time the palette opens, so they follow the tabs, themes and profiles that exist now
        local function builtInCommands()
            local list = {}
            local function add(name, description, callback)
                table.insert(list, { Name = name, Description = description, Keywords = '', Callback = callback })
            end

            for _, tabManager in ipairs(self._tabs or {}) do
                if not tabManager._destroyed then
                    local title = findTitle(tabManager.Frame) or 'Tab'
                    add('Go to tab: ' .. title, 'Open this tab', function()
                        tabManager:Select()
                    end)
                end
            end

            for _, themeName in ipairs(Library.GetThemes()) do
                add('Theme: ' .. themeName, 'Change the colors of the UI', function()
                    GG.AccentColor, GG.TextColor, GG.TextSecondaryColor = nil, nil, nil
                    Library.SetTheme(themeName)
                end)
            end

            for _, mode in ipairs({ 'new', 'old', 'dynamic' }) do
                add('Notifications: ' .. mode, 'Change the notification style', function()
                    Library.SetNotifyMode(mode)
                end)
            end

            add('Toggle the window size', 'Collapse or open the window', function()
                self._ui_open = not self._ui_open
                self:change_visiblity(self._ui_open)
            end)
            add('Open search', 'Search modules and controls', function()
                Library.OpenSearch()
            end)
            if GG.NotificationHistory then
                add('Open notification history', 'See the last notifications', function()
                    Library.OpenNotificationHistory()
                end)
            end
            if GG.ArrayList then
                add('Array list: show or hide', 'The list of enabled modules', function()
                    Library.SetArrayList(not Library.GetArrayList())
                end)
            end
            if GG.ResizableWindow then
                add('Reset the window size', 'Back to the normal size', function()
                    Library.SetWindowScale(1)
                end)
            end

            if Library.GetActiveProfile() then
                add('Profile: save "' .. Library.GetActiveProfile() .. '"', 'Save the active profile', function()
                    Library.SaveProfile()
                end)
            end
            for _, profileName in ipairs(Library.GetProfiles()) do
                add('Profile: load ' .. profileName, 'Put this profile into the window', function()
                    Library.LoadProfile(profileName)
                end)
            end

            for _, command in ipairs(Library._get_extra_commands()) do
                table.insert(list, command)
            end
            return list
        end

        local function paintSelection()
            for index, button in ipairs(paletteButtons) do
                local selected = index == selectedIndex
                button.BackgroundColor3 = selected and CurrentTheme.Accent or CurrentTheme.Card
                button.BackgroundTransparency = selected and 0.8 or 0.5
            end

            -- keep the chosen row in view
            local top = (selectedIndex - 1) * (PALETTE_ROW_HEIGHT + 2)
            local view = PaletteResults.AbsoluteWindowSize.Y / math.max(UIScale.Scale, 0.01)
            if top < PaletteResults.CanvasPosition.Y then
                PaletteResults.CanvasPosition = Vector2.new(0, top)
            elseif top + PALETTE_ROW_HEIGHT > PaletteResults.CanvasPosition.Y + view then
                PaletteResults.CanvasPosition = Vector2.new(0, top + PALETTE_ROW_HEIGHT - view)
            end
        end

        local closePalette

        local function runRow(row)
            if not row then
                return
            end
            closePalette()
            if row.kind == 'command' then
                local ok, err = pcall(row.command.Callback)
                if not ok then
                    warn('[Sora x Hikaru] command "' .. row.command.Name .. '" failed: ' .. tostring(err))
                end
            else
                task.defer(goToEntry, row.entry)
            end
        end

        local function renderPalette()
            for _, child in ipairs(PaletteResults:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end
            table.clear(paletteButtons)
            table.clear(paletteRows)

            local query = PaletteInput.Text
            for _, command in ipairs(Library._rank_commands(builtInCommands(), query)) do
                if #paletteRows >= 8 and query == '' then
                    break
                end
                table.insert(paletteRows, { kind = 'command', command = command, title = command.Name, subtitle = command.Description, label = 'Command' })
            end
            for _, entry in ipairs(searchEntries(query)) do
                table.insert(paletteRows, { kind = 'entry', entry = entry, title = entry.Title, subtitle = entry.Context, label = entry.Kind })
            end

            for index, row in ipairs(paletteRows) do
                local Button = mk('TextButton', {
                    Name = 'PaletteRow',
                    Text = '',
                    AutoButtonColor = false,
                    Size = UDim2.new(1, -6, 0, PALETTE_ROW_HEIGHT),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.5,
                    BorderSizePixel = 0,
                    LayoutOrder = index,
                    ZIndex = 123,
                }, PaletteResults)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Button)
                mk('TextLabel', {
                    Name = 'PaletteRowTitle',
                    Position = UDim2.fromOffset(12, 4),
                    Size = UDim2.new(1, -100, 0, 16),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 12,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = row.title,
                    ZIndex = 124,
                }, Button)
                mk('TextLabel', {
                    Name = 'Description',
                    Position = UDim2.fromOffset(12, 21),
                    Size = UDim2.new(1, -24, 0, 13),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = row.subtitle or '',
                    ZIndex = 124,
                }, Button)
                mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -10, 0, 6),
                    Size = UDim2.fromOffset(74, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 9,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = row.label,
                    ZIndex = 124,
                }, Button)

                Button.MouseEnter:Connect(function()
                    selectedIndex = index
                    paintSelection()
                end)
                Button.MouseButton1Click:Connect(function()
                    runRow(row)
                end)
                paletteButtons[index] = Button
            end

            local visibleRows = math.min(#paletteRows, PALETTE_VISIBLE_ROWS)
            PaletteResults.Size = UDim2.new(1, -20, 0, visibleRows * (PALETTE_ROW_HEIGHT + 2))
            PaletteCard.Size = UDim2.fromOffset(420, 58 + visibleRows * (PALETTE_ROW_HEIGHT + 2) + (visibleRows > 0 and 8 or 0))
            PaletteResults.CanvasPosition = Vector2.new(0, 0)
            selectedIndex = 1
            paintSelection()
        end

        closePalette = function()
            if not paletteOpen then
                return
            end
            paletteOpen = false
            Overlay.Visible = false
            PaletteInput:ReleaseFocus()
        end

        local function openPalette()
            if paletteOpen then
                return
            end
            Library.CloseSearch()
            Library.CloseNotificationHistory()
            paletteOpen = true
            PaletteInput.Text = ''
            Overlay.Visible = true
            renderPalette()
            PaletteInput:CaptureFocus()
            -- the key that opened the palette may have typed a letter
            task.defer(function()
                if paletteOpen then
                    PaletteInput.Text = ''
                end
            end)
        end

        PaletteInput:GetPropertyChangedSignal('Text'):Connect(function()
            if paletteOpen then
                renderPalette()
            end
        end)
        PaletteInput.FocusLost:Connect(function(enterPressed)
            if paletteOpen and enterPressed then
                runRow(paletteRows[selectedIndex])
            end
        end)
        Overlay.MouseButton1Click:Connect(closePalette)

        Connections['palette_keys'] = UserInputService.InputBegan:Connect(function(input, processed)
            if paletteOpen then
                -- the box has the focus, so these keys arrive as "processed"
                if input.KeyCode == Enum.KeyCode.Escape then
                    closePalette()
                elseif input.KeyCode == Enum.KeyCode.Down and #paletteRows > 0 then
                    selectedIndex = selectedIndex % #paletteRows + 1
                    paintSelection()
                elseif input.KeyCode == Enum.KeyCode.Up and #paletteRows > 0 then
                    selectedIndex = (selectedIndex - 2) % #paletteRows + 1
                    paintSelection()
                end
                return
            end

            if processed or not MainGui.Enabled then
                return
            end
            local controlDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
            if controlDown and input.KeyCode == (GG.CommandPaletteKey or Enum.KeyCode.K) then
                openPalette()
            end
        end)

        table.insert(Library._theme_hooks, function()
            PaletteCard.BackgroundColor3 = CurrentTheme.ModuleBackground
            PaletteStroke.Color = CurrentTheme.Stroke
            PaletteInput.BackgroundColor3 = CurrentTheme.Card
            PaletteInput.TextColor3 = CurrentTheme.TextPrimary
            PaletteInput.PlaceholderColor3 = CurrentTheme.TextSecondary
            PaletteResults.ScrollBarImageColor3 = CurrentTheme.Accent
            if paletteOpen then
                renderPalette()
            end
        end)

        function Library.OpenCommandPalette()
            openPalette()
        end

        function Library.CloseCommandPalette()
            closePalette()
        end
    end

