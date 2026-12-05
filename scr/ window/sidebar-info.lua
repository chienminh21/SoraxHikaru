--@part window/sidebar-info
    ---------------------------------------------------------------
    -- Info card (bottom-left of the sidebar)
    ---------------------------------------------------------------
    local InfoCard = mk('Frame', {
        Name = 'InfoCard',
        Position = UDim2.fromOffset(10, 397),
        Size = UDim2.fromOffset(144, 44),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(0, 9) }, InfoCard)
    local InfoStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, InfoCard)

    local InfoDot = mk('Frame', {
        Name = 'InfoDot',
        Position = UDim2.fromOffset(10, 14),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = CurrentTheme.Accent,
        BorderSizePixel = 0,
    }, InfoCard)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, InfoDot)
    local InfoLetter = mk('TextLabel', {
        Name = 'InfoLetter',
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = contrastText(CurrentTheme.Accent),
        Text = 'i',
    }, InfoDot)

    local InfoTitle = mk('TextLabel', {
        Name = 'InfoTitle',
        Position = UDim2.fromOffset(34, 8),
        Size = UDim2.fromOffset(104, 14),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = CurrentTheme.TextPrimary,
        Text = UI_NAME .. ' ' .. VERSION,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, InfoCard)
    local InfoSub = mk('TextLabel', {
        Name = 'InfoSub',
        Position = UDim2.fromOffset(34, 23),
        Size = UDim2.fromOffset(104, 12),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextColor3 = CurrentTheme.TextSecondary,
        Text = 'Have a good day! ♡',
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, InfoCard)

    ---------------------------------------------------------------
    -- Key hint: [*] [Insert] to toggle UI
    ---------------------------------------------------------------
    local toggleKeyName = (typeof(GG.ToggleKey) == 'EnumItem' and GG.ToggleKey.Name) or tostring(GG.ToggleKey or 'Insert')
    local keyWidth = TextService:GetTextSize(toggleKeyName, 10, Enum.Font.GothamMedium, Vector2.new(1000, 100)).X + 14

    local function makeChip(text, x, width)
        local chip = mk('TextLabel', {
            Name = 'KeyChip',
            Text = text,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = CurrentTheme.TextPrimary,
            BackgroundColor3 = CurrentTheme.Card,
            Position = UDim2.fromOffset(x, 452),
            Size = UDim2.fromOffset(width, 18),
            BorderSizePixel = 0,
        }, Handler)
        mk('UICorner', { CornerRadius = UDim.new(0, 5) }, chip)
        return chip
    end

    local StarChip = makeChip('*', 14, 18)
    local KeyChip = makeChip(toggleKeyName, 36, keyWidth)
    local HintLabel = mk('TextLabel', {
        Name = 'KeyHint',
        Text = 'to toggle UI',
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = CurrentTheme.TextSecondary,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(36 + keyWidth + 6, 452),
        Size = UDim2.fromOffset(60, 18),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Handler)

