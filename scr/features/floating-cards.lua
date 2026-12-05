--@part features/floating-cards
-- Floating cards ---------------------------------------------------------
-- A small draggable card with a title and one big button (the idea of b/button.lua). Its position is saved in the
-- config file. Used by the "Show Button" setting of a module.
-- It lives in its own ScreenGui, so it stays visible while the window is collapsed.
local function getFloatingGui()
    if Library._floating_gui and Library._floating_gui.Parent then
        return Library._floating_gui
    end
    Library._floating_gui = mk('ScreenGui', {
        Name = GUI_NAME .. '_Floating',
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 450,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, getGuiParent())
    return Library._floating_gui
end

-- options: { flag, title, onClick }. Returns { frame, button, connections }.
-- To remove it: disconnect every connection and destroy the frame.
local function createFloatingCard(options)
    Library._config._library = Library._config._library or {}
    local positions = Library._config._library.positions
    if type(positions) ~= 'table' then
        positions = {}
        Library._config._library.positions = positions
    end

    Library._floating_count = (Library._floating_count or 0) + 1
    local index = Library._floating_count
    local camera = workspace.CurrentCamera
    local screen = camera and camera.ViewportSize or Vector2.new(1280, 720)

    local frame = mk('Frame', {
        Name = 'FloatingButton',
        Active = true,
        Size = UDim2.fromOffset(150, 85),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
    }, getFloatingGui())
    mk('UICorner', { CornerRadius = UDim.new(0, 10) }, frame)
    mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)

    local saved = positions[options.flag]
    if type(saved) == 'table' and saved.XS and saved.XO and saved.YS and saved.YO then
        -- keep a saved position on screen
        local x = math.clamp(saved.XS * screen.X + saved.XO, 0, math.max(screen.X - 150, 0))
        local y = math.clamp(saved.YS * screen.Y + saved.YO, 0, math.max(screen.Y - 85, 0))
        frame.Position = UDim2.fromOffset(x, y)
    else
        frame.Position = UDim2.new(0.5, -75 + (index - 1) * 12, 0.75, (index - 1) * 95)
    end

    mk('TextLabel', {
        Name = 'FloatingTitle',
        Position = UDim2.fromOffset(10, 8),
        Size = UDim2.new(1, -20, 0, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = CurrentTheme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = options.title or 'Toggle',
    }, frame)
    local button = mk('TextButton', {
        Name = 'FloatingToggle',
        AutoButtonColor = false,
        Position = UDim2.fromOffset(10, 32),
        Size = UDim2.new(1, -20, 0, 40),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        Text = '',
    }, frame)
    mk('UICorner', { CornerRadius = UDim.new(0, 8) }, button)

    local connections = {}
    table.insert(connections, button.MouseButton1Click:Connect(options.onClick))

    -- Drag by the card; the position is saved when the drag ends
    local dragStart, startPosition = nil, nil
    local function isPress(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end
    table.insert(connections, frame.InputBegan:Connect(function(input)
        if isPress(input) then
            dragStart = input.Position
            startPosition = frame.Position
        end
    end))
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if dragStart and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if dragStart and isPress(input) then
            dragStart = nil
            positions[options.flag] = {
                XS = frame.Position.X.Scale,
                XO = frame.Position.X.Offset,
                YS = frame.Position.Y.Scale,
                YO = frame.Position.Y.Offset,
            }
            Config:save(game.GameId, Library._config)
        end
    end))

    return { frame = frame, button = button, connections = connections }
end

