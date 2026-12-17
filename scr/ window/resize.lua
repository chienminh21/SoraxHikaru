--@part window/resize
     local function applyWindowScale()
        UIScale.Scale = self._ui_scale * (Library._user_scale or 1)
    end
    self._apply_window_scale = applyWindowScale

    if GG.ResizableWindow then
        local function clampUserScale(value)
            local camera = workspace.CurrentCamera
            local screen = camera and camera.ViewportSize or Vector2.new(1280, 720)
            local fits = math.min((screen.X - 16) / 698, (screen.Y - 16) / 479) / math.max(self._ui_scale, 0.01)
            local maximum = math.min(tonumber(GG.WindowMaxScale) or 1.6, fits)
            local minimum = math.min(tonumber(GG.WindowMinScale) or 0.6, maximum)
            return math.clamp(value, minimum, maximum)
        end

        local savedScale = Library._config._library.window_scale
        Library._user_scale = clampUserScale(type(savedScale) == 'number' and savedScale or 1)
        applyWindowScale()

        local ResizeHandle = mk('TextButton', {
            Name = 'ResizeHandle',
            Text = '',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(1, 1),
            Size = UDim2.fromOffset(16, 16),
            BackgroundTransparency = 1,
            ZIndex = 60,
        }, Handler)
        local ResizeGrip = mk('TextLabel', {
            Name = 'ResizeGrip',
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(1, 1),
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            TextColor3 = CurrentTheme.TextSecondary,
            TextTransparency = 0.4,
            Text = '\226\151\162',
            ZIndex = 61,
        }, ResizeHandle)
        Library._resize_handle = ResizeHandle

        -- The new size follows the pointer: the scale grows with the distance between the pointer and the window center
        local resizing = false
        local startDistance, startScale, center = 1, 1, Vector2.new()

        local function distanceFromCenter(position)
            return (Vector2.new(position.X, position.Y) - center).Magnitude
        end

        ResizeHandle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                resizing = true
                Library._resizing = true
                center = Container.AbsolutePosition + Container.AbsoluteSize / 2
                startDistance = math.max(distanceFromCenter(input.Position), 1)
                startScale = Library._user_scale
            end
        end)

        Connections['resize_move'] = UserInputService.InputChanged:Connect(function(input)
            if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                Library._user_scale = clampUserScale(startScale * distanceFromCenter(input.Position) / startDistance)
                applyWindowScale()
            end
        end)

        Connections['resize_end'] = UserInputService.InputEnded:Connect(function(input)
            if resizing and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                resizing = false
                Library._resizing = false
                Library._config._library.window_scale = Library._user_scale
                Config:save(game.GameId, Library._config)
            end
        end)

        table.insert(Library._theme_hooks, function()
            ResizeGrip.TextColor3 = CurrentTheme.TextSecondary
        end)

        -- 1 is the normal size. Returns the scale that was applied.
        function Library.SetWindowScale(value)
            Library._user_scale = clampUserScale(tonumber(value) or 1)
            applyWindowScale()
            Library._config._library.window_scale = Library._user_scale
            Config:save(game.GameId, Library._config)
            return Library._user_scale
        end

        function Library.GetWindowScale()
            return Library._user_scale
        end
    end

