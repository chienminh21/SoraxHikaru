--@part features/avatar-preview
-- Avatar preview: a box in a module that shows YOUR avatar with the effects of an ESP, so you see what the values you
-- set will look like: highlight (fill and outline), box, name and health bar. It is made with Module:create_preview.
--
-- Highlight instances do not render inside a ViewportFrame, so the highlight is drawn another way: a see-through copy of
-- the avatar (the fill) and eight copies pushed a little to every side behind it (the outline).
--
-- The preview can follow your controls by itself: Bind tells it which flags to read (see Module:create_preview).
local PREVIEW_FILL = Color3.fromRGB(255, 0, 0)
local PREVIEW_WHITE = Color3.fromRGB(255, 255, 255)
local PREVIEW_FOV = 35

-- A number bound to a flag: "flag" (the value is used as it is, 0 to 1) or { Flag = "flag", Max = 100 } (divided by Max)
local function readBoundNumber(spec, flags)
    local flag, max = spec, 1
    if type(spec) == "table" then
        flag, max = spec.Flag, tonumber(spec.Max) or 1
    end
    local value = flags[flag]
    if type(value) ~= "number" or max == 0 then
        return nil
    end
    return math.clamp(value / max, 0, 1)
end

-- A color picker flag is saved as { R, G, B, A }. Returns the color and its alpha (nil without an alpha bar)
local function readBoundColor(flag, flags)
    local value = flags[flag]
    if type(value) == "table" and type(value.R) == "number" and type(value.G) == "number" and type(value.B) == "number" then
        return Color3.new(value.R, value.G, value.B), type(value.A) == "number" and value.A or nil
    end
    return nil
end

-- What the preview shows for the bound flags. Whatever is not bound, or has no value yet, keeps its default.
-- A color with an alpha sets the transparency of the highlight too (unless a transparency flag is bound).
local function resolvePreviewState(bindings, flags)
    local state = {
        Highlight = { Enabled = false, FillColor = PREVIEW_FILL, FillTransparency = 0.5, OutlineColor = PREVIEW_WHITE, OutlineTransparency = 0 },
        Box = { Enabled = false, Color = PREVIEW_WHITE },
        Name = { Enabled = false, Color = PREVIEW_WHITE },
        Health = { Enabled = false, Value = 1 },
    }

    local function toggle(key, target)
        if bindings[key] then
            target.Enabled = flags[bindings[key]] == true
        end
    end

    local function paint(colorKey, transparencyKey, target, colorField, transparencyField)
        if bindings[colorKey] then
            local color, alpha = readBoundColor(bindings[colorKey], flags)
            if color then
                target[colorField] = color
                if alpha and transparencyField then
                    target[transparencyField] = 1 - alpha
                end
            end
        end
        if transparencyKey and bindings[transparencyKey] then
            local value = readBoundNumber(bindings[transparencyKey], flags)
            if value then
                target[transparencyField] = value
            end
        end
    end

    toggle("Highlight", state.Highlight)
    paint("HighlightFill", "HighlightFillTransparency", state.Highlight, "FillColor", "FillTransparency")
    paint("HighlightOutline", "HighlightOutlineTransparency", state.Highlight, "OutlineColor", "OutlineTransparency")

    toggle("Box", state.Box)
    paint("BoxColor", nil, state.Box, "Color", nil)

    toggle("Name", state.Name)
    paint("NameColor", nil, state.Name, "Color", nil)

    toggle("Health", state.Health)
    if bindings.HealthValue then
        local value = readBoundNumber(bindings.HealthValue, flags)
        if value then
            state.Health.Value = value
        end
    end

    return state
end

-- One string for a state: two states with the same string look the same
local function previewSignature(state)
    local function color(value)
        return string.format("%.3f,%.3f,%.3f", value.R, value.G, value.B)
    end
    local h, b, n, v = state.Highlight, state.Box, state.Name, state.Health
    return table.concat({
        tostring(h.Enabled), color(h.FillColor), string.format("%.3f", h.FillTransparency), color(h.OutlineColor), string.format("%.3f", h.OutlineTransparency),
        tostring(b.Enabled), color(b.Color), tostring(n.Enabled), color(n.Color), tostring(v.Enabled), string.format("%.3f", v.Value),
    }, "|")
end

-- A point in camera space (x right, y up, z negative in front of the camera) -> its place in the viewport as
-- fractions (0, 0 is the top left corner). nil when the point is behind the camera.
local function projectCameraSpace(x, y, z, fov, aspect)
    local depth = -z
    if depth <= 0.001 then
        return nil
    end
    local tangent = math.tan(math.rad(fov) / 2)
    return 0.5 + (x / depth) / (tangent * aspect) / 2, 0.5 - (y / depth) / tangent / 2
end

-- hooks: { isActive = function() -> bool, connect = function(signal, handler), onTheme = function(callback) }
local function createAvatarPreview(container, settings, hooks)
    local preview = {}
    local bindings = {}
    local state = resolvePreviewState({}, {})
    local lastSignature = nil

    local avatar, overlayCopy = nil, nil
    local outlineCopies = {}
    local fillParts, outlineParts = {}, {}
    local center, size, basePivot = Vector3.new(), Vector3.new(5, 6, 2), CFrame.new()
    local yaw = 0
    local spinning = settings.rotate ~= false
    local dragging, dragFrom = false, 0
    local loadToken = 0

    local viewport = mk("ViewportFrame", {
        Name = "PreviewViewport",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(170, 170, 170),
        LightColor = Color3.fromRGB(255, 255, 255),
        LightDirection = Vector3.new(-0.6, -1, -0.8),
        ZIndex = 2,
    }, container)
    local camera = mk("Camera", { FieldOfView = PREVIEW_FOV }, viewport)
    viewport.CurrentCamera = camera

    local overlay = mk("Frame", { Name = "PreviewOverlay", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5 }, container)
    local Box = mk("Frame", { Name = "PreviewBox", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 6 }, overlay)
    local BoxStroke = mk("UIStroke", { Color = PREVIEW_WHITE, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Box)
    local NameLabel = mk("TextLabel", {
        Name = "PreviewName",
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(120, 14),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = PREVIEW_WHITE,
        TextStrokeTransparency = 0.5,
        Text = Players.LocalPlayer and Players.LocalPlayer.DisplayName or "Player",
        Visible = false,
        ZIndex = 6,
    }, overlay)
    local HealthBack = mk("Frame", {
        Name = "PreviewHealth",
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.fromRGB(20, 20, 24),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 6,
    }, overlay)
    local HealthFill = mk("Frame", {
        Name = "PreviewHealthFill",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(70, 230, 110),
        BorderSizePixel = 0,
        ZIndex = 7,
    }, HealthBack)
    local Status = mk("TextLabel", {
        Name = "Description", -- recolored with the secondary text color on theme changes
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = CurrentTheme.TextSecondary,
        Text = "Loading your avatar...",
        ZIndex = 4,
    }, container)

    ---------------------------------------------------------------
    -- The avatar and its copies
    ---------------------------------------------------------------
    local function preparePart(part, flat)
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.CastShadow = not flat
    end

    -- A flat copy (fill or outline): one color, no textures, no scripts. Parts that are invisible stay out.
    local function makeFlatCopy(name, grow)
        local copy = avatar:Clone()
        copy.Name = name
        local visible = {}
        for _, object in ipairs(copy:GetDescendants()) do
            if object:IsA("BasePart") then
                if object.Transparency >= 0.99 then
                    object:Destroy()
                else
                    preparePart(object, true)
                    object.Material = Enum.Material.Neon
                    if grow ~= 1 then
                        object.Size = object.Size * grow
                    end
                    table.insert(visible, object)
                end
            elseif object:IsA("Humanoid") or object:IsA("BaseScript") or object:IsA("Decal") or object:IsA("Texture")
                or object:IsA("SurfaceAppearance") or object:IsA("Clothing") or object:IsA("ShirtGraphic") or object:IsA("BodyColors") then
                object:Destroy()
            end
        end
        return copy, visible
    end

    local function pivotFor(offset)
        local rotation = CFrame.new(center) * CFrame.Angles(0, yaw, 0) * CFrame.new(-center)
        return CFrame.new(offset) * rotation * basePivot
    end

    local outlineOffsets = {}
    local function applyYaw()
        if not avatar then
            return
        end
        avatar:PivotTo(pivotFor(Vector3.new()))
        if overlayCopy and overlayCopy.Parent then
            overlayCopy:PivotTo(pivotFor(Vector3.new()))
        end
        for index, copy in ipairs(outlineCopies) do
            if copy.Parent then
                copy:PivotTo(pivotFor(outlineOffsets[index]))
            end
        end
    end

    local function placeCamera()
        local distance = (size.Y / 2) / math.tan(math.rad(PREVIEW_FOV) / 2) * 1.3
        camera.CFrame = CFrame.lookAt(center + Vector3.new(0, 0, distance), center)
    end

    -- The 2D parts (box, name, health bar) are placed from the projection of the avatar at yaw 0
    local function layoutOverlay()
        if not avatar then
            return
        end
        local aspect = math.max(viewport.AbsoluteSize.X, 1) / math.max(viewport.AbsoluteSize.Y, 1)
        local halfHeight, halfWidth = size.Y * 0.53, size.Y * 0.2

        local function project(offsetX, offsetY)
            local local3 = camera.CFrame:PointToObjectSpace(center + Vector3.new(offsetX, offsetY, 0))
            return projectCameraSpace(local3.X, local3.Y, local3.Z, PREVIEW_FOV, aspect)
        end

        local left, top = project(-halfWidth, halfHeight)
        local right, bottom = project(halfWidth, -halfHeight)
        if not (left and top and right and bottom) then
            return
        end

        Box.Position = UDim2.fromScale(left, top)
        Box.Size = UDim2.fromScale(right - left, bottom - top)
        NameLabel.Position = UDim2.new((left + right) / 2, 0, top, -2)
        HealthBack.Position = UDim2.new(left, -4, top, 0)
        HealthBack.Size = UDim2.new(0, 3, bottom - top, 0)
    end

    ---------------------------------------------------------------
    -- Effects
    ---------------------------------------------------------------
    local function ensureOverlayCopy()
        if overlayCopy or not avatar then
            return
        end
        overlayCopy, fillParts = makeFlatCopy("PreviewFill", 1.03)
    end

    local function ensureOutlineCopies()
        if #outlineCopies > 0 or not avatar then
            return
        end
        local radius = size.Y * 0.03 * (settings.outlineThickness or 1)
        for index = 1, 8 do
            local angle = (index - 1) * math.pi / 4
            local copy, parts = makeFlatCopy("PreviewOutline", 1)
            outlineCopies[index] = copy
            outlineOffsets[index] = Vector3.new(math.cos(angle) * radius, math.sin(angle) * radius, -radius * 0.8)
            for _, part in ipairs(parts) do
                table.insert(outlineParts, part)
            end
        end
    end

    local function applyState()
        if not avatar then
            return
        end
        local h = state.Highlight

        if h.Enabled and h.FillTransparency < 0.99 then
            ensureOverlayCopy()
            for _, part in ipairs(fillParts) do
                part.Color = h.FillColor
                part.Transparency = h.FillTransparency
            end
            overlayCopy.Parent = viewport
        elseif overlayCopy then
            overlayCopy.Parent = nil
        end

        if h.Enabled and h.OutlineTransparency < 0.99 then
            ensureOutlineCopies()
            for _, part in ipairs(outlineParts) do
                part.Color = h.OutlineColor
                part.Transparency = h.OutlineTransparency
            end
            for _, copy in ipairs(outlineCopies) do
                copy.Parent = viewport
            end
        else
            for _, copy in ipairs(outlineCopies) do
                copy.Parent = nil
            end
        end
        applyYaw()

        Box.Visible = state.Box.Enabled
        BoxStroke.Color = state.Box.Color
        NameLabel.Visible = state.Name.Enabled
        NameLabel.TextColor3 = state.Name.Color
        HealthBack.Visible = state.Health.Enabled
        HealthFill.Size = UDim2.fromScale(1, state.Health.Value)
        HealthFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 110), state.Health.Value)
    end

    local function poll()
        if next(bindings) == nil then
            return
        end
        local newState = resolvePreviewState(bindings, Library._config._flags)
        local signature = previewSignature(newState)
        if signature ~= lastSignature then
            lastSignature = signature
            state = newState
            applyState()
        end
    end

    ---------------------------------------------------------------
    -- Loading the avatar (it is fetched, so it runs in its own thread)
    ---------------------------------------------------------------
    local function loadAvatar()
        loadToken += 1
        local token = loadToken
        Status.Visible = true
        Status.Text = "Loading your avatar..."

        task.spawn(function()
            local model
            local player = Players.LocalPlayer

            -- 1) the avatar of your account, in a neutral pose
            local ok, result = pcall(function()
                return Players:CreateHumanoidModelFromUserId(player.UserId)
            end)
            if ok and typeof(result) == "Instance" then
                model = result
            end

            -- 2) a copy of the character you are playing
            if not model and player.Character then
                player.Character.Archivable = true
                local copied, copy = pcall(function()
                    return player.Character:Clone()
                end)
                if copied and copy then
                    model = copy
                end
            end

            if token ~= loadToken then
                if model then
                    model:Destroy()
                end
                return
            end
            if not model then
                Status.Text = "Your avatar could not be loaded"
                return
            end

            -- replace the old one (Refresh)
            if avatar then
                avatar:Destroy()
            end
            if overlayCopy then
                overlayCopy:Destroy()
            end
            for _, copy in ipairs(outlineCopies) do
                copy:Destroy()
            end
            avatar, overlayCopy = nil, nil
            table.clear(outlineCopies)
            table.clear(fillParts)
            table.clear(outlineParts)

            model.Name = "PreviewAvatar"
            for _, object in ipairs(model:GetDescendants()) do
                if object:IsA("BaseScript") or object:IsA("Sound") then
                    object:Destroy()
                elseif object:IsA("BasePart") then
                    preparePart(object, false)
                end
            end
            local humanoid = model:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
            end

            model:PivotTo(CFrame.new())
            local boundsCFrame, boundsSize = model:GetBoundingBox()
            center, size, basePivot = boundsCFrame.Position, boundsSize, model:GetPivot()
            model.Parent = viewport
            avatar = model

            Status.Visible = false
            placeCamera()
            layoutOverlay()
            lastSignature = nil
            if next(bindings) == nil then
                applyState()
            else
                poll()
            end
            applyYaw()
        end)
    end

    ---------------------------------------------------------------
    -- Turning and following the controls
    ---------------------------------------------------------------
    viewport.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragFrom = input.Position.X
        end
    end)
    hooks.connect(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            yaw += (input.Position.X - dragFrom) * 0.012
            dragFrom = input.Position.X
        end
    end)
    hooks.connect(UserInputService.InputEnded, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)

    local pollTimer = 0
    hooks.connect(RunService.RenderStepped, function(delta)
        if not avatar or not hooks.isActive() then
            return
        end
        if spinning and not dragging then
            yaw += delta * 0.6
        end
        applyYaw()

        pollTimer += delta
        if pollTimer >= 0.1 then
            pollTimer = 0
            poll()
        end
    end)

    viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if avatar then
            layoutOverlay()
        end
    end)

    hooks.onTheme(function()
        Status.TextColor3 = CurrentTheme.TextSecondary
    end)

    ---------------------------------------------------------------
    -- API
    ---------------------------------------------------------------
    local function merge(target, options)
        for key, value in pairs(options or {}) do
            if target[key] ~= nil then
                target[key] = value
            end
        end
        lastSignature = nil
        applyState()
    end

    -- The preview follows these flags by itself. Keys (all optional):
    --   Highlight, Box, Name, Health            boolean flags (a checkbox, a module toggle, a mini toggle)
    --   HighlightFill, HighlightOutline         color picker flags (an alpha bar sets the transparency too)
    --   HighlightFillTransparency, HighlightOutlineTransparency, HealthValue
    --                                           number flags: "flag" (0 to 1) or { Flag = "flag", Max = 100 }
    --   BoxColor, NameColor                     color picker flags
    function preview:Bind(map)
        bindings = {}
        for key, flag in pairs(map or {}) do
            bindings[key] = flag
        end
        lastSignature = nil
        poll()
    end

    function preview:Unbind()
        bindings = {}
    end

    function preview:SetHighlight(options) merge(state.Highlight, options) end
    function preview:SetBox(options) merge(state.Box, options) end
    function preview:SetName(options) merge(state.Name, options) end
    function preview:SetHealth(options) merge(state.Health, options) end

    function preview:SetRotation(enabled)
        spinning = enabled == true
    end

    function preview:Refresh()
        loadAvatar()
    end

    function preview:GetModel()
        return avatar
    end

    loadAvatar()
    return preview
end

