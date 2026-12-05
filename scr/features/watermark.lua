--@part features/watermark
-- Watermark: an icon in a screen corner. Options: GG.WatermarkIcon / Size / Position / Offset /
-- Transparency / Color / Text, or Library.SetWatermarkOptions({ ... }) at any time.
local WATERMARK_CORNERS = {
    TopLeft = { anchor = Vector2.new(0, 0), x = 1, y = 1 },
    TopRight = { anchor = Vector2.new(1, 0), x = -1, y = 1 },
    BottomLeft = { anchor = Vector2.new(0, 1), x = 1, y = -1 },
    BottomRight = { anchor = Vector2.new(1, 1), x = -1, y = -1 },
}

local function getGuiParent()
    local ok, ui = pcall(function() return gethui and gethui() end)
    return (ok and ui) or CoreGui
end

function Library.DestroyWatermark()
    if Library._wm_connection then
        Library._wm_connection:Disconnect()
        Library._wm_connection = nil
    end
    if getgenv().SxH_Watermark then
        pcall(function() getgenv().SxH_Watermark:Destroy() end)
        getgenv().SxH_Watermark = nil
    end
end

function Library.CreateWatermark()
    Library.DestroyWatermark()

    local size = math.clamp(tonumber(GG.WatermarkSize) or 40, 12, 256)
    local corner = WATERMARK_CORNERS[GG.WatermarkPosition] or WATERMARK_CORNERS.TopLeft
    local offset = typeof(GG.WatermarkOffset) == "Vector2" and GG.WatermarkOffset or Vector2.new(12, 12)
    local tint = typeof(GG.WatermarkColor) == "Color3" and GG.WatermarkColor or nil

    local gui = mk("ScreenGui", {
        Name = "SxH_Watermark",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 50,
    }, getGuiParent())

    local holder = mk("Frame", {
        Name = "Holder",
        AnchorPoint = corner.anchor,
        Position = UDim2.new(corner.anchor.X, offset.X * corner.x, corner.anchor.Y, offset.Y * corner.y),
        Size = UDim2.fromOffset(0, size),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
    }, gui)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = corner.x == 1 and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, holder)

    local icon = mk("ImageLabel", {
        Name = "WatermarkIcon",
        Size = UDim2.fromOffset(size, size),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        ImageTransparency = math.clamp(tonumber(GG.WatermarkTransparency) or 0, 0, 1),
        LayoutOrder = 1,
    }, holder)
    if not applyIcon(icon, GG.WatermarkIcon, tint) then
        icon.Visible = false
    end

    local text = tostring(GG.WatermarkText or "")
    if text ~= "" then
        local label = mk("TextLabel", {
            Name = "WatermarkText",
            Size = UDim2.fromOffset(0, size),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = tint or CurrentTheme.TextPrimary,
            TextStrokeTransparency = 0.6,
            Text = text,
            LayoutOrder = 2,
        }, holder)

        -- "{fps}" in the text is replaced by the current frame rate
        if string.find(text, "{fps}", 1, true) then
            label.Text = (string.gsub(text, "{fps}", "--"))
            local frames, last = 0, os.clock()
            Library._wm_connection = RunService.RenderStepped:Connect(function()
                frames += 1
                local now = os.clock()
                if now - last >= 1 then
                    label.Text = (string.gsub(text, "{fps}", tostring(frames)))
                    frames, last = 0, now
                end
            end)
        end
    end

    getgenv().SxH_Watermark = gui
    return gui
end

-- Change watermark options at runtime: { Icon, Size, Position, Offset, Transparency, Color, Text }
function Library.SetWatermarkOptions(options)
    local keys = {
        Icon = "WatermarkIcon",
        Size = "WatermarkSize",
        Position = "WatermarkPosition",
        Offset = "WatermarkOffset",
        Transparency = "WatermarkTransparency",
        Color = "WatermarkColor",
        Text = "WatermarkText",
    }
    for key, ggKey in pairs(keys) do
        if options and options[key] ~= nil then
            GG[ggKey] = options[key]
        end
    end

    if Library._watermark_on then
        Library.CreateWatermark()
    end
    if Library._refresh_pill_icon then
        Library._refresh_pill_icon()
    end
end

function Library.SetWatermarkIcon(icon)
    Library.SetWatermarkOptions({ Icon = icon })
end

-- Turn the watermark on / off (also updates the "Show watermark" pill and saves the choice)
function Library.SetWatermark(state, silent)
    Library._watermark_on = state and true or false

    if Library._watermark_on then
        Library.CreateWatermark()
    else
        Library.DestroyWatermark()
    end

    if Library._paint_watermark_pill then
        Library._paint_watermark_pill(Library._watermark_on)
    end

    if not silent then
        Library._config._library.watermark = Library._watermark_on
        Config:save(game.GameId, Library._config)
    end
end


