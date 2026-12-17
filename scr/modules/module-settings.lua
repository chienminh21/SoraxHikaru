--@part modules/module-settings
            -- Keybind chosen in the settings panel (the same value the middle click binding uses)
            local function setKeybind(keyCode)
                Connections:disconnect(settings.flag .. '_keybind')
                Connections:disconnect(settings.flag .. '_keybind_end')

                if keyCode then
                    Library._config._keybinds[settings.flag] = tostring(keyCode)
                    TextLabel.Text = keyCode.Name
                    ModuleManager:connect_keybind()
                    ModuleManager:scale_keybind()
                else
                    Library._config._keybinds[settings.flag] = nil
                    TextLabel.Text = 'None'
                    ModuleManager:scale_keybind(true)
                end
                Config:save(game.GameId, Library._config)
            end

            -- "Show Button": a small draggable card that toggles the module from anywhere on screen
            local floating = nil

            local function destroyFloating()
                if not floating then
                    return
                end
                for _, connection in ipairs(floating.connections) do
                    connection:Disconnect()
                end
                floating.frame:Destroy()
                floating = nil
            end

            local function paintFloating()
                if not floating then
                    return
                end
                local on = ModuleManager._state
                floating.button.Text = moduleRecord().ShowStatus and (on and 'ON' or 'OFF') or 'Toggle'
                floating.button.BackgroundColor3 = on and CurrentTheme.Accent or CurrentTheme.Card
                floating.button.TextColor3 = on and contrastText(CurrentTheme.Accent) or CurrentTheme.TextSecondary
            end
            ModuleManager._status_hook = paintFloating

            local function createFloating()
                local card = createFloatingCard({
                    flag = settings.flag,
                    title = settings.title or 'Module',
                    onClick = function()
                        ModuleManager:change_state(not ModuleManager._state)
                    end,
                })
                floating = { frame = card.frame, button = card.button, connections = card.connections }
                paintFloating()
            end

            function ModuleManager:sync_floating()
                local wanted = hasSetting and moduleRecord().ShowButton
                if wanted and not floating then
                    createFloating()
                elseif not wanted and floating then
                    destroyFloating()
                end
                paintFloating()
            end

            local function resetModuleSettings()
                local record = moduleRecord()
                record.ActivationMode = 'Toggle'
                record.StartupState = 'Off'
                record.ShowStatus = true
                record.ShowButton = false
                setKeybind(nil)
                ModuleManager:sync_floating()
                Config:save(game.GameId, Library._config)
            end

            local function openSettingsPanel()
                openModulePanel({
                    Title = settings.title or 'Module',
                    Subtitle = 'Settings',
                    Rows = function()
                        local record = moduleRecord()
                        return {
                            {
                                Type = 'Keybind', Name = 'Keybind',
                                Get = function()
                                    local key = Library._config._keybinds[settings.flag]
                                    return key and (string.gsub(tostring(key), 'Enum.KeyCode.', '')) or nil
                                end,
                                Set = setKeybind,
                            },
                            {
                                Type = 'Segmented', Name = 'Activation Mode', Options = { 'Toggle', 'Hold' },
                                Get = function() return record.ActivationMode end,
                                Set = function(value) record.ActivationMode = value; Config:save(game.GameId, Library._config) end,
                            },
                            {
                                Type = 'Segmented', Name = 'Startup State', Options = { 'On', 'Off' },
                                Get = function() return record.StartupState end,
                                Set = function(value) record.StartupState = value; Config:save(game.GameId, Library._config) end,
                            },
                            {
                                Type = 'Toggle', Name = 'Show Status',
                                Get = function() return record.ShowStatus end,
                                Set = function(value) record.ShowStatus = value; paintFloating(); Config:save(game.GameId, Library._config) end,
                            },
                            {
                                Type = 'Toggle', Name = 'Show Button',
                                Get = function() return record.ShowButton end,
                                Set = function(value) record.ShowButton = value; ModuleManager:sync_floating(); Config:save(game.GameId, Library._config) end,
                            },
                            { Type = 'Button', Name = 'Reset Settings', Action = resetModuleSettings },
                        }
                    end,
                })
            end

            local function openNotificationPanel()
                openModulePanel({
                    Title = settings.title or 'Module',
                    Subtitle = 'Notifications',
                    Rows = function()
                        local notify = moduleRecord().Notify
                        local function save() Config:save(game.GameId, Library._config) end
                        return {
                            { Type = 'Toggle', Name = 'Enabled', Get = function() return notify.Enabled end, Set = function(value) notify.Enabled = value; save() end },
                            { Type = 'Toggle', Name = 'On Enabled', Get = function() return notify.OnEnabled end, Set = function(value) notify.OnEnabled = value; save() end },
                            { Type = 'Toggle', Name = 'On Disabled', Get = function() return notify.OnDisabled end, Set = function(value) notify.OnDisabled = value; save() end },
                            { Type = 'Toggle', Name = 'Sound', Get = function() return notify.Sound end, Set = function(value) notify.Sound = value; save() end },
                            { Type = 'Slider', Name = 'Duration', Min = 1, Max = 10, Step = 0.5, Get = function() return notify.Duration end, Set = function(value) notify.Duration = value; save() end },
                            {
                                Type = 'Button', Name = 'Reset Notifications',
                                Action = function()
                                    notify.Enabled, notify.OnEnabled, notify.OnDisabled, notify.Sound, notify.Duration = true, true, true, false, 3
                                    save()
                                end,
                            },
                        }
                    end,
                })
            end

            -- Gear and bell sit left of the toggle in the bottom row of the module header
            local function makeHeaderButton(name, iconName, glyph, x, onClick)
                local button = mk('TextButton', {
                    Name = name,
                    Text = '',
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(x, 68),
                    Size = UDim2.fromOffset(18, 18),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                }, Header)
                local image = mk('ImageLabel', {
                    Name = name .. 'Icon',
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.3,
                    ZIndex = 4,
                }, button)
                local fallback = nil
                if not applyIcon(image, iconName, CurrentTheme.TextSecondary) then
                    image.Visible = false
                    fallback = mk('TextLabel', {
                        Name = name .. 'Glyph',
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        Text = glyph,
                        TextSize = 12,
                        TextColor3 = CurrentTheme.TextSecondary,
                        ZIndex = 4,
                    }, button)
                end

                button.MouseEnter:Connect(function()
                    TweenService:Create(image, TweenInfo.new(0.2), { ImageTransparency = 0 }):Play()
                end)
                button.MouseLeave:Connect(function()
                    TweenService:Create(image, TweenInfo.new(0.2), { ImageTransparency = 0.3 }):Play()
                end)
                button.MouseButton1Click:Connect(onClick)

                local function recolor()
                    image.ImageColor3 = CurrentTheme.TextSecondary
                    if fallback then
                        fallback.TextColor3 = CurrentTheme.TextSecondary
                    end
                end
                recolor()
                table.insert(Library._theme_hooks, recolor)
                table.insert(extraHooks, recolor)
            end

            local nextButtonX = 175
            if hasNotification then
                makeHeaderButton('NotificationButton', 'bell', '\240\159\148\148', nextButtonX, openNotificationPanel)
                nextButtonX -= 20
            end
            if hasSetting then
                makeHeaderButton('SettingsButton', 'settings', '\226\154\153', nextButtonX, openSettingsPanel)
            end

            -- Everything this module added outside its own frame
            function ModuleManager._cleanup_extras()
                Library._arraylist_set(settings.flag, nil, false)
                for _, entry in ipairs(ModuleManager._entries) do
                    local position = table.find(Library._controls, entry)
                    if position then
                        table.remove(Library._controls, position)
                    end
                end
                table.clear(ModuleManager._entries)
                destroyFloating()
                for _, hook in ipairs(extraHooks) do
                    local position = table.find(Library._theme_hooks, hook)
                    if position then
                        table.remove(Library._theme_hooks, position)
                    end
                end
                table.clear(extraHooks)
                closeModulePanel()
            end

            -- Startup state: a module with a settings button starts as its "Startup State" says;
            -- other modules keep the saved state as before
            local startsOn
            if hasSetting then
                startsOn = moduleRecord().StartupState == 'On'
            else
                startsOn = Library:flag_type(settings.flag, 'boolean')
            end

            if startsOn then
                ModuleManager._state = true
                settings.callback(ModuleManager._state)

                Toggle.BackgroundColor3 = CurrentTheme.Accent
                Circle.BackgroundColor3 = CurrentTheme.Accent
                Circle.Position = UDim2.fromScale(0.53, 0.5)
                paintModuleGlow(true, false)
                Library._arraylist_set(settings.flag, settings.title or settings.flag, true)
            end

            if hasSetting then
                ModuleManager:sync_floating()
            end

            -- Profiles: bring the module back to its saved keybind, settings and state
            local function applyKeybind()
                Connections:disconnect(settings.flag .. '_keybind')
                Connections:disconnect(settings.flag .. '_keybind_end')
                local bound = Library._config._keybinds[settings.flag]
                if bound then
                    TextLabel.Text = (string.gsub(tostring(bound), 'Enum.KeyCode.', ''))
                    ModuleManager:connect_keybind()
                    ModuleManager:scale_keybind()
                else
                    TextLabel.Text = 'None'
                    ModuleManager:scale_keybind(true)
                end
            end
            registerControl(settings.flag, applyKeybind, false)
            registerControl(settings.flag, function()
                if hasSetting then
                    ModuleManager:sync_floating()
                end
            end, false)
            registerControl(settings.flag, function()
                local target = Library._config._flags[settings.flag] == true
                if ModuleManager._state ~= target then
                    ModuleManager:change_state(target)
                end
            end, true)

            if Library._config._keybinds[settings.flag] then
                local keybind_string = string.gsub(tostring(Library._config._keybinds[settings.flag]), 'Enum.KeyCode.', '')
                TextLabel.Text = keybind_string

                ModuleManager:connect_keybind()
                ModuleManager:scale_keybind()
            end

            Connections[settings.flag..'_input_began'] = Header.InputBegan:Connect(function(input: InputObject)
                if Library._choosing_keybind then
                    return
                end

                if input.UserInputType ~= Enum.UserInputType.MouseButton3 then
                    return
                end
                
                Library._choosing_keybind = true
                
                Connections['keybind_choose_start'] = UserInputService.InputBegan:Connect(function(input: InputObject, process: boolean)
                    if process then
                        return
                    end
                    
                    if input == Enum.UserInputState or input == Enum.UserInputType then
                        return
                    end

                    if input.KeyCode == Enum.KeyCode.Unknown then
                        return
                    end

                    if input.KeyCode == Enum.KeyCode.Backspace then
                        ModuleManager:scale_keybind(true)

                        Library._config._keybinds[settings.flag] = nil
                        Config:save(game.GameId, Library._config)

                        TextLabel.Text = 'None'
                        
                        if Connections[settings.flag..'_keybind'] then
                            Connections[settings.flag..'_keybind']:Disconnect()
                            Connections[settings.flag..'_keybind'] = nil
                        end

                        Connections['keybind_choose_start']:Disconnect()
                        Connections['keybind_choose_start'] = nil

                        Library._choosing_keybind = false

                        return
                    end
                    
                    Connections['keybind_choose_start']:Disconnect()
                    Connections['keybind_choose_start'] = nil
                    
                    Library._config._keybinds[settings.flag] = tostring(input.KeyCode)
                    Config:save(game.GameId, Library._config)

                    if Connections[settings.flag..'_keybind'] then
                        Connections[settings.flag..'_keybind']:Disconnect()
                        Connections[settings.flag..'_keybind'] = nil
                    end

                    ModuleManager:connect_keybind()
                    ModuleManager:scale_keybind()
                    
                    Library._choosing_keybind = false

                    local keybind_string = string.gsub(tostring(Library._config._keybinds[settings.flag]), 'Enum.KeyCode.', '')
                    TextLabel.Text = keybind_string
                end)
            end)

            Header.MouseButton1Click:Connect(function()
                ModuleManager:change_state(not ModuleManager._state)
            end)

