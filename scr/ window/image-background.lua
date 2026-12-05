--@part window/image-background
    ---------------------------------------------------------------
    -- Image background
    --   GG.ImageBackground = "rbxassetid://..." / image URL / ""   (empty = none)
    --   GG.ImageBackgroundStyle = Stretch | Fit | Crop | Tile | FadeLeft | FadeRight | FadeTop | FadeBottom
    --   GG.ImageBackgroundTransparency = 0..1
    ---------------------------------------------------------------
    local BgImage = nil
    local BgGradient = nil

    local BG_STYLES = {
        Stretch = { scale = Enum.ScaleType.Stretch },
        Fit = { scale = Enum.ScaleType.Fit },
        Crop = { scale = Enum.ScaleType.Crop },
        Tile = { scale = Enum.ScaleType.Tile },
        FadeLeft = { scale = Enum.ScaleType.Crop, rotation = 0 },
        FadeRight = { scale = Enum.ScaleType.Crop, rotation = 180 },
        FadeTop = { scale = Enum.ScaleType.Crop, rotation = 90 },
        FadeBottom = { scale = Enum.ScaleType.Crop, rotation = 270 },
    }

    function Library.SetImageBackground(image, style, transparency)
        GG.ImageBackground = image or ""
        if style then GG.ImageBackgroundStyle = style end
        if transparency ~= nil then GG.ImageBackgroundTransparency = transparency end

        local content = resolveImageContent(GG.ImageBackground)
        if not content then
            if BgImage then BgImage.Visible = false end
            return false
        end

        if not BgImage then
            -- ZIndex 0 keeps it behind everything inside the window
            BgImage = mk('ImageLabel', {
                Name = 'ImageBackground',
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 0,
            }, Container)
            BgGradient = mk('UIGradient', {
                Enabled = false,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0),
                }),
            }, BgImage)
        end

        local definition = BG_STYLES[GG.ImageBackgroundStyle] or BG_STYLES.Crop
        BgImage.Image = content
        BgImage.ScaleType = definition.scale
        BgImage.TileSize = UDim2.fromOffset(128, 128)
        BgImage.ImageTransparency = math.clamp(tonumber(GG.ImageBackgroundTransparency) or 0.7, 0, 1)
        BgGradient.Enabled = definition.rotation ~= nil
        BgGradient.Rotation = definition.rotation or 0
        BgImage.Visible = true
        return true
    end

    function self:SetImageBackground(image, style, transparency)
        return Library.SetImageBackground(image, style, transparency)
    end

    local initialBackground = (GG.ImageBackground ~= "" and GG.ImageBackground) or GG.BackgroundImage or ""
    Library.SetImageBackground(initialBackground)

