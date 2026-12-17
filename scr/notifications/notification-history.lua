--@part window/notification-history

    if GG.NotificationHistory then
        local HISTORY_ROW_HEIGHT = 44
        local HISTORY_SHOWN = 40
        local historyOpen = false

        local function typeColor(kind)
            if kind == 'success' then
                return Color3.fromRGB(95, 220, 140)
            elseif kind == 'warning' then
                return Color3.fromRGB(255, 190, 70)
            elseif kind == 'error' then
                return Color3.fromRGB(255, 95, 95)
            end
            return CurrentTheme.Accent
        end

        local function ago(timestamp)
            local seconds = os.time() - timestamp
            if seconds < 5 then
                return 'now'
            elseif seconds < 60 then
                return seconds .. 's'
            elseif seconds < 3600 then
                return math.floor(seconds / 60) .. 'm'
            end
            return math.floor(seconds / 3600) .. 'h'
        end

        local HistoryButton = mk('TextButton', {
            Name = 'HistoryButton',
            Text = '',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, GG.Search ~= false and -46 or -12, 0, 4),
            Size = UDim2.fromOffset(28, 28),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            ZIndex = 45,
        }, Handler)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, HistoryButton)
        local HistoryButtonStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, HistoryButton)

        local HistoryIcon = mk('ImageLabel', {
            Name = 'HistoryIcon',
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 46,
        }, HistoryButton)
        if not applyIcon(HistoryIcon, 'bell') then
            HistoryIcon.Visible = false
            mk('TextLabel', {
                Name = 'HistoryFallback',
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = '\240\159\148\148',
                TextSize = 13,
                ZIndex = 46,
            }, HistoryButton)
        end

        local Badge = mk('Frame', {
            Name = 'HistoryBadge',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 4, 0, -4),
            Size = UDim2.fromOffset(16, 16),
            BackgroundColor3 = CurrentTheme.Accent,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 47,
        }, HistoryButton)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Badge)
        local BadgeText = mk('TextLabel', {
            Name = 'BadgeText',
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextColor3 = contrastText(CurrentTheme.Accent),
            Text = '',
            ZIndex = 48,
        }, Badge)

        local HistoryPanel = mk('Frame', {
            Name = 'HistoryPanel',
            Visible = false,
            Active = true, -- also stops the window drag while using the panel
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 38),
            Size = UDim2.fromOffset(300, 336),
            BackgroundColor3 = CurrentTheme.ModuleBackground,
            BackgroundTransparency = 0.02,
            BorderSizePixel = 0,
            ZIndex = 40,
        }, Handler)
        mk('UICorner', { CornerRadius = UDim.new(0, 12) }, HistoryPanel)
        local HistoryPanelStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, HistoryPanel)

        local HistoryTitle = mk('TextLabel', {
            Name = 'HistoryTitle',
            Position = UDim2.fromOffset(14, 10),
            Size = UDim2.fromOffset(180, 20),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = CurrentTheme.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = 'Notifications',
            ZIndex = 41,
        }, HistoryPanel)

        local ClearButton = mk('TextButton', {
            Name = 'HistoryClear',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 10),
            Size = UDim2.fromOffset(52, 20),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = CurrentTheme.TextSecondary,
            Text = 'Clear',
            ZIndex = 41,
        }, HistoryPanel)
        mk('UICorner', { CornerRadius = UDim.new(0, 6) }, ClearButton)

        local HistoryList = mk('ScrollingFrame', {
            Name = 'HistoryList',
            Position = UDim2.fromOffset(10, 40),
            Size = UDim2.new(1, -20, 1, -50),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = CurrentTheme.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 41,
        }, HistoryPanel)
        mk('UIListLayout', { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, HistoryList)

        local function updateBadge()
            local unread = Library.GetUnreadNotifications()
            Badge.Visible = unread > 0 and not historyOpen
            BadgeText.Text = unread > 99 and '99+' or tostring(unread)
        end

        -- Newest first
        local function renderHistory()
            for _, child in ipairs(HistoryList:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end

            local entries = Library.GetNotificationHistory()
            if #entries == 0 then
                mk('TextLabel', {
                    Name = 'Description', -- recolored with the secondary text color on theme changes
                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextSecondary,
                    Text = 'No notifications yet',
                    ZIndex = 42,
                }, HistoryList)
                return
            end

            local shown = 0
            for index = #entries, 1, -1 do
                local entry = entries[index]
                shown += 1
                if shown > HISTORY_SHOWN then
                    break
                end

                local Row = mk('Frame', {
                    Name = 'HistoryRow',
                    Size = UDim2.new(1, -6, 0, HISTORY_ROW_HEIGHT),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    LayoutOrder = shown,
                    ZIndex = 42,
                }, HistoryList)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Row)

                local Dot = mk('Frame', {
                    Name = 'HistoryDot',
                    Position = UDim2.fromOffset(10, 18),
                    Size = UDim2.fromOffset(8, 8),
                    BackgroundColor3 = typeColor(entry.type),
                    BorderSizePixel = 0,
                    ZIndex = 43,
                }, Row)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Dot)

                mk('TextLabel', {
                    Name = 'HistoryRowTitle',
                    Position = UDim2.fromOffset(26, 6),
                    Size = UDim2.new(1, -86, 0, 15),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.title or 'Notification',
                    ZIndex = 43,
                }, Row)
                mk('TextLabel', {
                    Name = 'Description',
                    Position = UDim2.fromOffset(26, 22),
                    Size = UDim2.new(1, -36, 0, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.text or '',
                    ZIndex = 43,
                }, Row)
                mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -8, 0, 7),
                    Size = UDim2.fromOffset(46, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 9,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = ago(entry.time),
                    ZIndex = 43,
                }, Row)
            end
        end

        local function closeHistory()
            if not historyOpen then
                return
            end
            historyOpen = false
            HistoryPanel.Visible = false
            Connections:disconnect('history_outside')
            updateBadge()
        end

        local function openHistory()
            if historyOpen then
                return
            end
            Library.CloseSearch()
            historyOpen = true
            Library.MarkNotificationsRead()
            renderHistory()
            HistoryPanel.Visible = true
            updateBadge()

            -- Click or tap outside the panel closes it
            Connections['history_outside'] = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                if not isInside(HistoryPanel, input.Position) and not isInside(HistoryButton, input.Position) then
                    closeHistory()
                end
            end)
        end

        HistoryButton.MouseButton1Click:Connect(function()
            if historyOpen then
                closeHistory()
            else
                openHistory()
            end
        end)
        ClearButton.MouseButton1Click:Connect(function()
            Library.ClearNotificationHistory()
        end)

        Connections['history_keys'] = UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Escape and historyOpen then
                closeHistory()
            end
        end)

        local stopListening = Library.OnNotificationHistory(function()
            updateBadge()
            if historyOpen then
                renderHistory()
            end
        end)
        self:removed(stopListening)

        table.insert(Library._theme_hooks, function()
            HistoryButton.BackgroundColor3 = CurrentTheme.Card
            HistoryButtonStroke.Color = CurrentTheme.Stroke
            Badge.BackgroundColor3 = CurrentTheme.Accent
            BadgeText.TextColor3 = contrastText(CurrentTheme.Accent)
            HistoryPanel.BackgroundColor3 = CurrentTheme.ModuleBackground
            HistoryPanelStroke.Color = CurrentTheme.Stroke
            HistoryTitle.TextColor3 = CurrentTheme.TextPrimary
            ClearButton.BackgroundColor3 = CurrentTheme.Card
            ClearButton.TextColor3 = CurrentTheme.TextSecondary
            HistoryList.ScrollBarImageColor3 = CurrentTheme.Accent
            if historyOpen then
                renderHistory()
            end
        end)

        function Library.OpenNotificationHistory()
            openHistory()
        end

        function Library.CloseNotificationHistory()
            closeHistory()
        end

        updateBadge()
    end

