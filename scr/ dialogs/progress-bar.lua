--@part dialogs/progress-bar
    ---------------------------------------------------------------
    -- Progress bar (small card in the top-right corner of the window)
    --   Tab:ProgressBar({ Title, Desc, Icon, Value = { Min, Max, Default },
    --       Callback(value), OnComplete(), AutoHide = true, HideDelay = 1.5, Closable = true, Visible = true })
    --   Methods: Set, Increment, Get, SetTitle, SetDesc, SetRange, Run(seconds), Stop, Reset, Show, Hide, Destroy
    ---------------------------------------------------------------
    local ProgressHolder = mk('Frame', {
        Name = 'ProgressHolder',
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 42),
        Size = UDim2.new(0, 214, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ZIndex = 20,
    }, Handler)
    mk('UIListLayout', {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
    }, ProgressHolder)
    local progressOrder = 0

    local function createProgressBar(settings)
        settings = settings or {}
        local T = CurrentTheme
        local valueConfig = settings.Value or {}
        local minValue = tonumber(valueConfig.Min) or 0
        local maxValue = tonumber(valueConfig.Max) or 100
        local value = math.clamp(tonumber(valueConfig.Default) or minValue, minValue, maxValue)
        local completed = false
        local runToken = 0
        local destroyed = false
        local autoHide = settings.AutoHide ~= false
        local hideDelay = tonumber(settings.HideDelay) or 1.5
        progressOrder += 1

        local Card = mk('CanvasGroup', {
            Name = 'ProgressCard',
            Size = UDim2.new(0, 214, 0, 54),
            BackgroundColor3 = T.ModuleBackground,
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            GroupTransparency = 1,
            LayoutOrder = progressOrder,
            Visible = settings.Visible ~= false,
            ZIndex = 21,
        }, ProgressHolder)
        mk('UICorner', { CornerRadius = UDim.new(0, 10) }, Card)
        mk('UIStroke', { Color = T.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)

        local titleX = 12
        if settings.Icon ~= nil and settings.Icon ~= '' then
            local CardIcon = mk('ImageLabel', {
                Name = 'ProgressIcon',
                Position = UDim2.fromOffset(10, 7),
                Size = UDim2.fromOffset(14, 14),
                BackgroundTransparency = 1,
                ImageColor3 = T.Accent,
            }, Card)
            if applyIcon(CardIcon, settings.Icon) then
                titleX = 30
            else
                CardIcon:Destroy()
            end
        end

        local TitleLabel = mk('TextLabel', {
            Name = 'ProgressTitle',
            Position = UDim2.fromOffset(titleX, 7),
            Size = UDim2.new(1, -(titleX + 62), 0, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(settings.Title or 'Progress'),
        }, Card)

        local PercentLabel = mk('TextLabel', {
            Name = 'ProgressPercent',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -28, 0, 7),
            Size = UDim2.fromOffset(40, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Right,
            Text = '0%',
        }, Card)

        local CloseButton = mk('TextButton', {
            Name = 'ProgressClose',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, 7),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            Text = 'X',
            AutoButtonColor = false,
            Visible = settings.Closable ~= false,
        }, Card)

        local DescLabel = mk('TextLabel', {
            Name = 'ProgressDesc',
            Position = UDim2.fromOffset(12, 23),
            Size = UDim2.new(1, -24, 0, 12),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(settings.Desc or ''),
        }, Card)

        local Track = mk('Frame', {
            Name = 'ProgressTrack',
            Position = UDim2.fromOffset(12, 40),
            Size = UDim2.new(1, -24, 0, 6),
            BackgroundColor3 = T.Card,
            BorderSizePixel = 0,
        }, Card)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Track)

        local Fill = mk('Frame', {
            Name = 'ProgressFill',
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
        }, Track)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Fill)
        mk('UIGradient', { Color = ColorSequence.new(T.Accent, T.AccentHover or T.Accent) }, Fill)

        local manager = {}

        local function render()
            local fraction = (maxValue == minValue) and 1 or math.clamp((value - minValue) / (maxValue - minValue), 0, 1)
            PercentLabel.Text = string.format('%d%%', math.floor(fraction * 100 + 0.5))
            TweenService:Create(Fill, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(fraction, 0, 1, 0),
            }):Play()
        end

        function manager:Show()
            if destroyed then return end
            Card.Visible = true
            TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 0 }):Play()
        end

        function manager:Hide()
            if destroyed then return end
            local fade = TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 1 })
            fade:Play()
            fade.Completed:Once(function()
                if not destroyed then
                    Card.Visible = false
                end
            end)
        end

        function manager:Destroy()
            destroyed = true
            runToken += 1
            Card:Destroy()
        end

        function manager:Set(newValue)
            if destroyed then return end
            value = math.clamp(tonumber(newValue) or value, minValue, maxValue)
            render()

            if settings.Callback then
                pcall(settings.Callback, value)
            end

            if value >= maxValue then
                if not completed then
                    completed = true
                    if settings.OnComplete then
                        pcall(settings.OnComplete)
                    end
                    if autoHide then
                        task.delay(hideDelay, function()
                            if completed and not destroyed then
                                manager:Hide()
                            end
                        end)
                    end
                end
            else
                completed = false
            end
        end

        function manager:Increment(amount)
            manager:Set(value + (tonumber(amount) or 1))
        end

        function manager:Get()
            return value
        end

        function manager:SetTitle(text)
            TitleLabel.Text = tostring(text)
        end

        function manager:SetDesc(text)
            DescLabel.Text = tostring(text)
        end

        function manager:SetRange(newMin, newMax)
            minValue = tonumber(newMin) or minValue
            maxValue = tonumber(newMax) or maxValue
            manager:Set(value)
        end

        -- Fill the bar up to the max over `seconds`
        function manager:Run(seconds)
            runToken += 1
            local token = runToken
            local startValue = value
            local duration = math.max(tonumber(seconds) or 5, 0.1)
            manager:Show()
            task.spawn(function()
                local elapsed = 0
                while token == runToken and not destroyed and elapsed < duration do
                    elapsed += task.wait(0.05)
                    manager:Set(startValue + (maxValue - startValue) * math.min(elapsed / duration, 1))
                end
            end)
        end

        function manager:Stop()
            runToken += 1
        end

        function manager:Reset()
            runToken += 1
            completed = false
            value = minValue
            render()
            manager:Show()
        end

        CloseButton.MouseButton1Click:Connect(function()
            runToken += 1
            manager:Hide()
        end)

        render()
        if Card.Visible then
            TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 0 }):Play()
        end
        if value >= maxValue then
            completed = true
        end

        return manager
    end

    function self:ProgressBar(settings)
        return createProgressBar(settings)
    end

