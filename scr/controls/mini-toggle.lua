--@part controls/mini-toggle
            -- ===================== Mini toggle =====================
            -- A small toggle row among the controls of a module: like a checkbox, drawn as a little switch.
            -- settings: { title, flag, default = false, callback = function(state) end }
            -- Middle click the row to give it a key (Backspace clears it). The state is saved by flag.
            -- Returns { Set(state), Get(), Toggle(), SetTitle(text) }.
            function ModuleManager:create_mini_toggle(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
                local MiniManager = { _state = false }
                local flag = settings.flag

                if self._size == 0 then self._size = 11 end
                self._size += 20

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Row = mk('TextButton', {
                    Name = 'MiniToggle',
                    Text = '',
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 207, 0, 15),
                    BorderSizePixel = 0,
                    LayoutOrder = LayoutOrderModule,
                }, Options)

                local Title = mk('TextLabel', {
                    Name = 'TitleLabel',
                    FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                    TextSize = SelectedLanguage == 'th' and 13 or 11,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextTransparency = 0.2,
                    Text = settings.title or 'Toggle',
                    Size = UDim2.new(1, -70, 0, 13),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }, Row)

                -- The switch (same look as the toggle of the module)
                local Track = mk('Frame', {
                    Name = 'MiniTrack',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(25, 12),
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                }, Row)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Track)
                local Knob = mk('Frame', {
                    Name = 'MiniKnob',
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    BackgroundColor3 = CurrentTheme.ToggleOff,
                    BackgroundTransparency = 0.2,
                    BorderSizePixel = 0,
                }, Track)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Knob)

                -- The key of this toggle, shown left of the switch when it has one
                local KeyChip = mk('TextLabel', {
                    Name = 'MiniKey',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -33, 0.5, 0),
                    Size = UDim2.fromOffset(31, 15),
                    BackgroundColor3 = CurrentTheme.Accent,
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                    FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                    TextSize = 10,
                    TextColor3 = Color3.fromRGB(209, 222, 255),
                    Text = '',
                    Visible = false,
                }, Row)
                mk('UICorner', { CornerRadius = UDim.new(0, 3) }, KeyChip)

                local function paint(animate)
                    local info = TweenInfo.new(animate and 0.5 or 0, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    local on = MiniManager._state
                    TweenService:Create(Track, info, { BackgroundColor3 = on and CurrentTheme.Accent or Color3.new(0, 0, 0) }):Play()
                    TweenService:Create(Knob, info, {
                        BackgroundColor3 = on and CurrentTheme.Accent or CurrentTheme.ToggleOff,
                        Position = on and UDim2.fromScale(0.53, 0.5) or UDim2.fromScale(0, 0.5),
                    }):Play()
                end

                local function showKey()
                    local bound = Library._config._keybinds[flag]
                    if bound then
                        local text = (string.gsub(tostring(bound), 'Enum.KeyCode.', ''))
                        KeyChip.Text = text
                        KeyChip.Size = UDim2.fromOffset(math.max(31, TextService:GetTextSize(text, 10, Enum.Font.GothamMedium, Vector2.new(200, 20)).X + 10), 15)
                        KeyChip.Visible = true
                    else
                        KeyChip.Visible = false
                    end
                end

                function MiniManager:Set(state)
                    state = state == true
                    if state == self._state then
                        return
                    end
                    self._state = state
                    paint(true)
                    Library._config._flags[flag] = state
                    Config:save(game.GameId, Library._config)
                    if settings.callback then
                        settings.callback(state)
                    end
                end

                function MiniManager:Get()
                    return self._state
                end

                function MiniManager:Toggle()
                    self:Set(not self._state)
                end

                function MiniManager:SetTitle(text)
                    Title.Text = tostring(text)
                end

                Row.MouseButton1Click:Connect(function()
                    MiniManager:Set(not MiniManager._state)
                end)

                -- Middle click: choose a key. Backspace removes it.
                Row.InputBegan:Connect(function(input)
                    if input.UserInputType ~= Enum.UserInputType.MouseButton3 or Library._choosing_keybind then
                        return
                    end

                    Library._choosing_keybind = true
                    KeyChip.Visible = true
                    KeyChip.Text = '...'

                    local connection
                    connection = UserInputService.InputBegan:Connect(function(keyInput, processed)
                        if processed or keyInput.UserInputType ~= Enum.UserInputType.Keyboard or keyInput.KeyCode == Enum.KeyCode.Unknown then
                            return
                        end
                        connection:Disconnect()
                        Library._choosing_keybind = false

                        if keyInput.KeyCode == Enum.KeyCode.Backspace then
                            Library._config._keybinds[flag] = nil
                        else
                            Library._config._keybinds[flag] = tostring(keyInput.KeyCode)
                        end
                        Config:save(game.GameId, Library._config)
                        showKey()
                    end)
                    table.insert(ModuleManager._connections, connection)
                end)

                trackedConnect(UserInputService.InputBegan, function(input, processed)
                    if processed then
                        return
                    end
                    local bound = Library._config._keybinds[flag]
                    if bound and tostring(input.KeyCode) == bound then
                        MiniManager:Set(not MiniManager._state)
                    end
                end)

                -- Follow theme changes
                local function repaint()
                    Title.TextColor3 = CurrentTheme.TextPrimary
                    KeyChip.BackgroundColor3 = CurrentTheme.Accent
                    paint(false)
                end
                table.insert(Library._theme_hooks, repaint)
                table.insert(extraHooks, repaint)

                -- Start like a checkbox: a saved value wins, otherwise `default`
                showKey()
                if Library:flag_type(flag, 'boolean') then
                    MiniManager._state = Library._config._flags[flag]
                    paint(false)
                    if settings.callback then
                        settings.callback(MiniManager._state)
                    end
                elseif settings.default == true then
                    MiniManager:Set(true)
                end

                registerControl(flag, function()
                    local saved = Library._config._flags[flag]
                    if type(saved) ~= 'boolean' then
                        saved = settings.default == true
                    end
                    MiniManager:Set(saved)
                end, false)

                return MiniManager
            end

