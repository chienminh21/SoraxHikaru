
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

    local CARD_WIDTH = 125
    local CARD_HEIGHT = 68

    local frame = mk('Frame', {
        Name = 'FloatingButton',
        Active = true,
        Size = UDim2.fromOffset(CARD_WIDTH, CARD_HEIGHT),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
    }, getFloatingGui())

    mk('UICorner', {
        CornerRadius = UDim.new(0, 8),
    }, frame)

    mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, frame)

    local saved = positions[options.flag]

    if type(saved) == 'table' and saved.XS and saved.XO and saved.YS and saved.YO then
        local x = math.clamp(
            saved.XS * screen.X + saved.XO,
            0,
            math.max(screen.X - CARD_WIDTH, 0)
        )

        local y = math.clamp(
            saved.YS * screen.Y + saved.YO,
            0,
            math.max(screen.Y - CARD_HEIGHT, 0)
        )

        frame.Position = UDim2.fromOffset(x, y)
    else
        frame.Position = UDim2.new(
            0.5,
            -CARD_WIDTH / 2 + (index - 1) * 10,
            0.75,
            (index - 1) * 75
        )
    end

    mk('TextLabel', {
        Name = 'FloatingTitle',
        Position = UDim2.fromOffset(8, 6),
        Size = UDim2.new(1, -16, 0, 14),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = CurrentTheme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = options.title or 'Toggle',
    }, frame)

    local button = mk('TextButton', {
        Name = 'FloatingToggle',
        AutoButtonColor = false,
        Position = UDim2.fromOffset(8, 25),
        Size = UDim2.new(1, -16, 0, 34),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        Text = '',
    }, frame)

    mk('UICorner', {
        CornerRadius = UDim.new(0, 6),
    }, button)

    local connections = {}

    table.insert(connections, button.MouseButton1Click:Connect(options.onClick))

    local dragStart
    local startPosition

    local function isPress(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
    end

    table.insert(connections, frame.InputBegan:Connect(function(input)
        if isPress(input) then
            dragStart = input.Position
            startPosition = frame.Position
        end
    end))

    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if dragStart and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            frame.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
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

    return {
        frame = frame,
        button = button,
        connections = connections,
    }
end
