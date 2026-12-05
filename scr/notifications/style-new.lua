--@part notifications/style-new
-- ===== NEW style (rounded dark pill with a round icon on the left) =====
local function sendNew(settings)
    settings = settings or {}

    local accent = CurrentTheme.Accent
    local kinds = {
        info = { color = accent, symbol = "i" },
        success = { color = accent, symbol = "\226\156\147" },
        warning = { color = Color3.fromRGB(245, 180, 50), symbol = "!" },
        error = { color = Color3.fromRGB(240, 85, 85), symbol = "x" },
    }
    local kind = kinds[settings.type] and settings.type or "info"
    local style = kinds[kind]
    local duration = tonumber(settings.duration) or 4
    order += 1

    local wrapper = mk("Frame", {
        Name = "Notification",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = order,
    }, holder)

    local inner = mk("Frame", {
        Name = "Inner",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(1, 40, 0, 0),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
    }, wrapper)
    mk("UICorner", { CornerRadius = UDim.new(0, 14) }, inner)
    mk("UIStroke", { Color = CurrentTheme.Stroke, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inner)

    -- Round icon on the left
    local icon = mk("Frame", {
        Name = "Icon",
        Position = UDim2.fromOffset(12, 9),
        Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = style.color,
        BorderSizePixel = 0,
    }, inner)
    mk("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
    -- settings.icon (Lucide name / asset id / URL) replaces the default symbol
    local iconApplied = false
    if settings.icon then
        local symbolImage = mk("ImageLabel", {
            Name = "SymbolImage",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            ImageColor3 = contrastText(style.color),
        }, icon)
        iconApplied = applyIcon(symbolImage, settings.icon)
        if not iconApplied then
            symbolImage:Destroy()
        end
    end
    if not iconApplied then
        mk("TextLabel", {
            Name = "Symbol",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = contrastText(style.color),
            Text = style.symbol,
        }, icon)
    end

    local content = mk("Frame", {
        Name = "Content",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }, inner)
    mk("UIPadding", {
        PaddingTop = UDim.new(0, 11),
        PaddingBottom = UDim.new(0, 11),
        PaddingLeft = UDim.new(0, 46),
        PaddingRight = UDim.new(0, 14),
    }, content)
    mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, content)

    local function label(text, font, size, textColor, layoutOrder)
        return mk("TextLabel", {
            Name = "NotifyText",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = font,
            TextSize = size,
            TextColor3 = textColor,
            Text = text,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            LayoutOrder = layoutOrder,
        }, content)
    end

    if settings.title and settings.title ~= "" then
        label(tostring(settings.title), Enum.Font.GothamMedium, 13, CurrentTheme.TextPrimary, 1)
    end
    if settings.text and settings.text ~= "" then
        label(tostring(settings.text), Enum.Font.Gotham, 11, CurrentTheme.TextSecondary, 2)
    end

    local closing = false
    local entry = {}

    local function dismiss()
        if closing then return end
        closing = true
        local idx = table.find(active, entry)
        if idx then table.remove(active, idx) end
        local out = TweenService:Create(inner, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 40, 0, 0),
            BackgroundTransparency = 1,
        })
        out:Play()
        out.Completed:Once(function()
            wrapper:Destroy()
        end)
    end
    entry.Dismiss = dismiss

    table.insert(active, entry)
    if #active > MAX_VISIBLE then
        active[1].Dismiss()
    end

    inner.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dismiss()
        end
    end)

    TweenService:Create(inner, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 0.03,
    }):Play()
    task.delay(duration, dismiss)

    return entry
end

