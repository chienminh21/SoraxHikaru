--@part controls/color-picker
     function ModuleManager:create_colorpicker(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1

                if self._size == 0 then self._size = 11 end
                self._size += 26

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                -- Start from the saved color (stored as {R,G,B}), otherwise the default
                local current = settings.default or Color3.fromRGB(99, 102, 241)
                if Library:flag_type(settings.flag, "table") then
                    local saved = Library._config._flags[settings.flag]
                    if saved and saved.R then
                        current = Color3.new(saved.R, saved.G, saved.B)
                    end
                end

                local hue, saturation, value = current:ToHSV()

                -- Alpha bar: alpha = true on this picker, or GG.ColorPickerAlpha = true for all of them (alpha = false opts out).
                -- The callback then receives the alpha as its second argument.
                local useAlpha = settings.alpha == true or (settings.alpha == nil and GG.ColorPickerAlpha == true)
                local alpha = 1
                if useAlpha and Library:flag_type(settings.flag, "table") then
                    local savedAlpha = Library._config._flags[settings.flag].A
                    if type(savedAlpha) == "number" then
                        alpha = math.clamp(savedAlpha, 0, 1)
                    end
                end
                local ColorManager = {}

                local Row = mk("Frame", {
                    Name = "ColorPickerRow",
                    Size = UDim2.new(0, 207, 0, 22),
                    BackgroundTransparency = 1,
                    LayoutOrder = LayoutOrderModule,
                }, Options)
                mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Row)

                local Header = mk("TextButton", {
                    Name = "ColorHeader",
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 22),
                    LayoutOrder = 1,
                }, Row)

                local Title = mk("TextLabel", {
                    Name = "ColorTitle",
                    Size = UDim2.new(1, -86, 1, 0),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamSemibold,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = settings.title or "Color",
                }, Header)

                local Chevron = mk("TextLabel", {
                    Name = "Value",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -64, 0.5, 0),
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamBold,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    Text = "v",
                }, Header)

                local Swatch = mk("Frame", {
                    Name = "Swatch",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(56, 18),
                    BackgroundColor3 = current,
                    BackgroundTransparency = useAlpha and (1 - alpha) or 0,
                    BorderSizePixel = 0,
                }, Header)
                mk("UICorner", { CornerRadius = UDim.new(0, 5) }, Swatch)
                local SwatchStroke = mk("UIStroke", {
                    Color = CurrentTheme.Stroke,
                    Transparency = 0.3,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }, Swatch)

                local Body = mk("Frame", {
                    Name = "ColorBody",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = false,
                    LayoutOrder = 2,
                }, Row)
                mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Body)

                -- Saturation / value area
                local Area = mk("Frame", {
                    Name = "ColorArea",
                    Size = UDim2.new(1, 0, 0, 110),
                    BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                }, Body)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, Area)

                local WhiteLayer = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, WhiteLayer)
                mk("UIGradient", {
                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
                }, WhiteLayer)

                local BlackLayer = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, BlackLayer)
                mk("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
                }, BlackLayer)

                local AreaKnob = mk("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 6) }, AreaKnob)
                mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5 }, AreaKnob)

                -- Hue bar
                local HueBar = mk("Frame", {
                    Name = "ColorHue",
                    Size = UDim2.new(1, 0, 0, 14),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                }, Body)
                mk("UICorner", { CornerRadius = UDim.new(0, 7) }, HueBar)
                mk("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(1 / 6, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(2 / 6, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(3 / 6, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(4 / 6, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(5 / 6, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
                    }),
                }, HueBar)

                local HueKnob = mk("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(6, 20),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                }, HueBar)
                mk("UICorner", { CornerRadius = UDim.new(0, 3) }, HueKnob)
                mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }, HueKnob)

                -- Alpha bar: see through on the left, opaque on the right
                local AlphaBar, AlphaFill, AlphaKnob
                if useAlpha then
                    AlphaBar = mk("Frame", {
                        Name = "ColorAlpha",
                        Size = UDim2.new(1, 0, 0, 14),
                        BackgroundColor3 = Color3.fromRGB(38, 38, 44),
                        BorderSizePixel = 0,
                        LayoutOrder = 3,
                    }, Body)
                    mk("UICorner", { CornerRadius = UDim.new(0, 7) }, AlphaBar)

                    AlphaFill = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = current, BorderSizePixel = 0 }, AlphaBar)
                    mk("UICorner", { CornerRadius = UDim.new(0, 7) }, AlphaFill)
                    mk("UIGradient", {
                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
                    }, AlphaFill)

                    AlphaKnob = mk("Frame", {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromOffset(6, 20),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 3,
                    }, AlphaBar)
                    mk("UICorner", { CornerRadius = UDim.new(0, 3) }, AlphaKnob)
                    mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }, AlphaKnob)
                end

                local function render()
                    Area.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                    AreaKnob.Position = UDim2.fromScale(saturation, 1 - value)
                    HueKnob.Position = UDim2.fromScale(hue, 0.5)
                    if useAlpha then
                        AlphaKnob.Position = UDim2.fromScale(alpha, 0.5)
                        AlphaFill.BackgroundColor3 = Color3.fromHSV(hue, saturation, value)
                    end
                end
                render()

                -- Remember the color, show it on the swatch and tell the script. The file is written when the drag ends.
                local function apply(color, saveNow)
                    current = color
                    Swatch.BackgroundColor3 = color
                    Swatch.BackgroundTransparency = useAlpha and (1 - alpha) or 0
                    Library._config._flags[settings.flag] = { R = color.R, G = color.G, B = color.B, A = useAlpha and alpha or nil }
                    if saveNow then
                        Config:save(game.GameId, Library._config)
                    end
                    if settings.callback then
                        settings.callback(color, alpha)
                    end
                end

                local dragMode = nil
                local function isPress(input)
                    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
                end

                local function update(position)
                    if dragMode == "area" then
                        saturation = math.clamp((position.X - Area.AbsolutePosition.X) / math.max(Area.AbsoluteSize.X, 1), 0, 1)
                        value = 1 - math.clamp((position.Y - Area.AbsolutePosition.Y) / math.max(Area.AbsoluteSize.Y, 1), 0, 1)
                    elseif dragMode == "hue" then
                        hue = math.clamp((position.X - HueBar.AbsolutePosition.X) / math.max(HueBar.AbsoluteSize.X, 1), 0, 1)
                    elseif dragMode == "alpha" then
                        alpha = math.clamp((position.X - AlphaBar.AbsolutePosition.X) / math.max(AlphaBar.AbsoluteSize.X, 1), 0, 1)
                    else
                        return
                    end
                    render()
                    apply(Color3.fromHSV(hue, saturation, value), false)
                end

                Area.InputBegan:Connect(function(input)
                    if isPress(input) then
                        dragMode = "area"
                        update(input.Position)
                    end
                end)
                HueBar.InputBegan:Connect(function(input)
                    if isPress(input) then
                        dragMode = "hue"
                        update(input.Position)
                    end
                end)
                if AlphaBar then
                    AlphaBar.InputBegan:Connect(function(input)
                        if isPress(input) then
                            dragMode = "alpha"
                            update(input.Position)
                        end
                    end)
                end
                trackedConnect(UserInputService.InputChanged, function(input)
                    if dragMode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        update(input.Position)
                    end
                end)
                trackedConnect(UserInputService.InputEnded, function(input)
                    if dragMode and isPress(input) then
                        dragMode = nil
                        Config:save(game.GameId, Library._config)
                    end
                end)

                -- The row has fixed heights (header 22, picker 140 more: gap 8 + area 110 + gap 8 + hue bar 14), and the
                -- module is told about them, so the frame always has room for the whole picker
                local pickerExtra = useAlpha and 162 or 140  -- the alpha bar adds a gap (8) and a bar (14)
                local isOpen = false
                local function setOpen(open)
                    if open == isOpen then
                        return
                    end
                    isOpen = open
                    Body.Visible = open
                    Chevron.Text = open and "^" or "v"
                    Row.Size = UDim2.new(0, 207, 0, open and 22 + pickerExtra or 22)
                    ModuleManager._size += open and pickerExtra or -pickerExtra
                    ModuleManager:refresh_size()
                end
                local function closeSelf()
                    setOpen(false)
                end

                Header.MouseButton1Click:Connect(function()
                    local opening = not isOpen
                    if opening and Library._close_picker and Library._close_picker ~= closeSelf then
                        Library._close_picker()
                    end
                    setOpen(opening)
                    Library._close_picker = opening and closeSelf or nil
                    if opening then
                        ModuleManager:reveal(Body, 0.1)
                    end
                end)

                -- Keep the row in sync with theme changes (called by Library_SetTheme)
                table.insert(Library._color_popups, function()
                    Title.TextColor3 = CurrentTheme.TextPrimary
                    Chevron.TextColor3 = CurrentTheme.TextSecondary
                    SwatchStroke.Color = CurrentTheme.Stroke
                end)

                function ColorManager:Set(color, newAlpha)
                    hue, saturation, value = color:ToHSV()
                    if useAlpha and type(newAlpha) == "number" then
                        alpha = math.clamp(newAlpha, 0, 1)
                    end
                    render()
                    apply(color, true)
                end

                function ColorManager:Get()
                    return current
                end

                -- 1 is opaque. Always 1 when the picker has no alpha bar.
                function ColorManager:GetAlpha()
                    return alpha
                end

                -- Show a color without saving it or calling the callback (the theme editor uses it to follow the theme)
                function ColorManager:SetSilent(color, newAlpha)
                    current = color
                    hue, saturation, value = color:ToHSV()
                    if useAlpha and type(newAlpha) == "number" then
                        alpha = math.clamp(newAlpha, 0, 1)
                    end
                    render()
                    Swatch.BackgroundColor3 = color
                    Swatch.BackgroundTransparency = useAlpha and (1 - alpha) or 0
                end

                registerControl(settings.flag, function()
                    local saved = Library._config._flags[settings.flag]
                    local color = settings.default or Color3.fromRGB(99, 102, 241)
                    local savedAlpha = 1
                    if type(saved) == 'table' and saved.R then
                        color = Color3.new(saved.R, saved.G, saved.B)
                        savedAlpha = type(saved.A) == 'number' and saved.A or 1
                    end
                    ColorManager:Set(color, savedAlpha)
                end, false)

                return ColorManager
            end

