--@part window/watermark-pill
    ---------------------------------------------------------------
    -- "Show watermark" pill (bottom-right of the window)
    ---------------------------------------------------------------
    local Pill = mk('TextButton', {
        Name = 'WatermarkPill',
        Text = '',
        AutoButtonColor = false,
        Visible = GG.Watermark ~= false,  -- GG.Watermark = false removes the button
        ZIndex = 5,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -12, 1, -8),
        Size = UDim2.fromOffset(140, 28),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(0, 9) }, Pill)
    local PillStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Pill)
    local PillIcon = mk('ImageLabel', {
        Name = 'PillIcon',
        Position = UDim2.fromOffset(8, 6),
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
    }, Pill)
    -- Shows the same image as the watermark (GG.WatermarkIcon)
    local function refreshPillIcon()
        PillIcon.Visible = applyIcon(PillIcon, GG.WatermarkIcon, nil)
    end
    refreshPillIcon()
    Library._refresh_pill_icon = refreshPillIcon
    local PillText = mk('TextLabel', {
        Name = 'PillText',
        Position = UDim2.fromOffset(28, 0),
        Size = UDim2.fromOffset(76, 28),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = CurrentTheme.TextPrimary,
        Text = 'Show watermark',
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Pill)

    local PillTrack = mk('Frame', {
        Name = 'PillTrack',
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(26, 14),
        BackgroundColor3 = CurrentTheme.ToggleOff,
        BorderSizePixel = 0,
    }, Pill)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, PillTrack)
    local PillKnob = mk('Frame', {
        Name = 'PillKnob',
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 2, 0.5, 0),
        Size = UDim2.fromOffset(10, 10),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, PillTrack)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, PillKnob)

    local function paintPill(state)
        TweenService:Create(PillTrack, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            BackgroundColor3 = state and CurrentTheme.Accent or CurrentTheme.ToggleOff,
        }):Play()
        TweenService:Create(PillKnob, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = state and UDim2.new(1, -12, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
        }):Play()
    end
    Library._paint_watermark_pill = paintPill

    -- The whole pill is the button
    Pill.MouseButton1Click:Connect(function()
        Library.SetWatermark(not Library._watermark_on)
    end)

    -- Repaint the extra pieces when the theme changes
    table.insert(Library._theme_hooks, function()
        InfoCard.BackgroundColor3 = CurrentTheme.ModuleBackground
        InfoStroke.Color = CurrentTheme.Stroke
        InfoDot.BackgroundColor3 = CurrentTheme.Accent
        InfoLetter.TextColor3 = contrastText(CurrentTheme.Accent)
        InfoTitle.TextColor3 = CurrentTheme.TextPrimary
        InfoSub.TextColor3 = CurrentTheme.TextSecondary
        StarChip.BackgroundColor3 = CurrentTheme.Card
        StarChip.TextColor3 = CurrentTheme.TextPrimary
        KeyChip.BackgroundColor3 = CurrentTheme.Card
        KeyChip.TextColor3 = CurrentTheme.TextPrimary
        HintLabel.TextColor3 = CurrentTheme.TextSecondary
        Pill.BackgroundColor3 = CurrentTheme.ModuleBackground
        PillStroke.Color = CurrentTheme.Stroke
        PillText.TextColor3 = CurrentTheme.TextPrimary
        paintPill(Library._watermark_on)
    end)
    
