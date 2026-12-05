--@part notifications/style-old
-- ===== OLD style (original notification: colored bar on the left + progress bar) =====
local function sendOld(settings)
    settings = settings or {}
    local colors = getNotifyColors()
    local kind = (settings.type and colors[settings.type]) and settings.type or "info"
    local color = colors[kind]
    local duration = tonumber(settings.duration) or 4
    order += 1

    local wrapper = Instance.new("Frame")
    wrapper.Name = "Notification"
    wrapper.BackgroundTransparency = 1
    wrapper.Size = UDim2.new(1, 0, 0, 0)
    wrapper.AutomaticSize = Enum.AutomaticSize.Y
    wrapper.LayoutOrder = order
    wrapper.Parent = holder

    local inner = Instance.new("Frame")
    inner.Name = "Inner"
    inner.Size = UDim2.new(1, 0, 0, 0)
    inner.AutomaticSize = Enum.AutomaticSize.Y
    inner.Position = UDim2.new(1, 40, 0, 0)
    inner.BackgroundColor3 = colors.bg
    inner.BackgroundTransparency = 1
    inner.BorderSizePixel = 0
    inner.ClipsDescendants = true
    inner.Active = true
    inner.Parent = wrapper

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = inner

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Transparency = 0.55
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = inner

    local accent = Instance.new("Frame")
    accent.Name = "Accent"
    accent.Size = UDim2.new(0, 3, 1, 0)
    accent.BackgroundColor3 = color
    accent.BorderSizePixel = 0
    accent.ZIndex = 2
    accent.Parent = inner

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Size = UDim2.new(1, 0, 0, 0)
    content.AutomaticSize = Enum.AutomaticSize.Y
    content.BackgroundTransparency = 1
    content.Parent = inner

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 14)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 3)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = content

    local function makeLabel(text, font, size, col, layoutOrder)
        local lb = Instance.new("TextLabel")
        lb.BackgroundTransparency = 1
        lb.Size = UDim2.new(1, 0, 0, 0)
        lb.AutomaticSize = Enum.AutomaticSize.Y
        lb.Font = font
        lb.TextSize = size
        lb.TextColor3 = col
        lb.Text = text
        lb.TextWrapped = true
        lb.TextXAlignment = Enum.TextXAlignment.Left
        lb.TextYAlignment = Enum.TextYAlignment.Top
        lb.LayoutOrder = layoutOrder
        lb.Parent = content
        return lb
    end

    if settings.title and settings.title ~= "" then
        makeLabel(tostring(settings.title), Enum.Font.GothamBold, 14, colors.title, 1)
    end
    if settings.text and settings.text ~= "" then
        makeLabel(tostring(settings.text), Enum.Font.Gotham, 12, colors.body, 2)
    end

    local progress = Instance.new("Frame")
    progress.Name = "Progress"
    progress.AnchorPoint = Vector2.new(0, 1)
    progress.Position = UDim2.new(0, 0, 1, 0)
    progress.Size = UDim2.new(1, 0, 0, 2)
    progress.BackgroundColor3 = color
    progress.BackgroundTransparency = 0.25
    progress.BorderSizePixel = 0
    progress.ZIndex = 2
    progress.Parent = inner

    local closing = false
    local entry = {}

    local function dismiss()
        if closing then return end
        closing = true
        local idx = table.find(active, entry)
        if idx then table.remove(active, idx) end
        local tween = TweenService:Create(inner, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 40, 0, 0),
            BackgroundTransparency = 1,
        })
        tween:Play()
        tween.Completed:Once(function()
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
        BackgroundTransparency = 0.12,
    }):Play()

    TweenService:Create(progress, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 0, 2),
    }):Play()
    task.delay(duration, dismiss)

    return entry
end

