--@part modules/module-core
            -- Optional gear (settings) and bell (notification) buttons: settings.setting / settings.notification.
            -- They are independent of each other and of the main toggle.
            local hasSetting = settings.setting == true or settings.Setting == true
            local hasNotification = settings.notification == true or settings.Notification == true
            local extraHooks = {}  -- theme hooks owned by this module

            -- Every control registers how to re-apply its saved value, so a profile can be loaded onto the window that
            -- is already built. Flags that start with "sxh_" belong to the library's own panels and are left out.
            ModuleManager._entries = {}
            local function registerControl(flag, apply, isModule)
                if type(flag) ~= 'string' or string.sub(flag, 1, 4) == 'sxh_' then
                    return
                end
                local entry = { apply = apply, module = isModule == true }
                table.insert(Library._controls, entry)
                table.insert(ModuleManager._entries, entry)
            end

            -- Saved values of this module (config -> _library -> module_settings -> flag)
            local function moduleRecord()
                Library._config._library = Library._config._library or {}
                local library = Library._config._library
                library.module_settings = library.module_settings or {}
                local record = library.module_settings[settings.flag]
                if type(record) ~= 'table' then
                    record = {}
                    library.module_settings[settings.flag] = record
                end
                if record.ActivationMode ~= 'Hold' then record.ActivationMode = 'Toggle' end
                if record.StartupState ~= 'On' then record.StartupState = 'Off' end
                if type(record.ShowStatus) ~= 'boolean' then record.ShowStatus = true end
                if type(record.ShowButton) ~= 'boolean' then record.ShowButton = false end
                if type(record.Notify) ~= 'table' then record.Notify = {} end
                local notify = record.Notify
                if type(notify.Enabled) ~= 'boolean' then notify.Enabled = true end
                if type(notify.OnEnabled) ~= 'boolean' then notify.OnEnabled = true end
                if type(notify.OnDisabled) ~= 'boolean' then notify.OnDisabled = true end
                if type(notify.Sound) ~= 'boolean' then notify.Sound = false end
                if type(notify.Duration) ~= 'number' then notify.Duration = 3 end
                return record
            end

            -- The notification options only decide whether a message is shown, never the state itself
            local function notifyStateChange(state)
                if Library._applying then
                    return  -- a profile is being loaded: no message for every module it switches
                end
                local notify = moduleRecord().Notify
                if not notify.Enabled then
                    return
                end
                if (state and not notify.OnEnabled) or (not state and not notify.OnDisabled) then
                    return
                end

                Library.Notify.Send({
                    title = settings.title or 'Module',
                    text = state and GG.Language.ModuleEnabled or GG.Language.ModuleDisabled,
                    duration = notify.Duration,
                    type = state and 'success' or 'info',
                })

                if notify.Sound and GG.NotificationSoundId then
                    local sound = Instance.new('Sound')
                    sound.SoundId = GG.NotificationSoundId
                    sound.Volume = 0.5
                    sound.Parent = game:GetService('SoundService')
                    sound.Ended:Once(function()
                        sound:Destroy()
                    end)
                    sound:Play()
                end
            end

            -- GG.ModuleGlow: the border of an enabled module takes the accent color
            local function paintModuleGlow(active, animate)
                if not GG.ModuleGlow then
                    return
                end
                Module:SetAttribute('Active', active)
                TweenService:Create(UIStroke, TweenInfo.new(animate and 0.4 or 0, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Color = active and CurrentTheme.Accent or CurrentTheme.Stroke,
                    Transparency = active and 0.15 or 0.5,
                }):Play()
            end

            function ModuleManager:change_state(state: boolean)
                self._state = state

                if self._state then
                    local h = get_options_height()
                    Options.Size = UDim2.fromOffset(241, h)

                    TweenService:Create(Module, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2.fromOffset(241, 93 + h)
                    }):Play()

                    TweenService:Create(Toggle, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Accent
                    }):Play()

                    TweenService:Create(Circle, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Accent,
                        Position = UDim2.fromScale(0.53, 0.5)
                    }):Play()

                    -- remeasure after layout updates
                    task.defer(function()
                        if self._state then
                            ModuleManager:refresh_size()
                            task.defer(function()
                                if self._state then
                                    ModuleManager:refresh_size()
                                end
                            end)
                        end
                    end)
                else
                    TweenService:Create(Module, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2.fromOffset(241, 93)
                    }):Play()

                    TweenService:Create(Toggle, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    }):Play()

                    TweenService:Create(Circle, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = Color3.fromRGB(66, 80, 115),
                        Position = UDim2.fromScale(0, 0.5)
                    }):Play()
                end

                Library._config._flags[settings.flag] = self._state
                Config:save(game.GameId, Library._config)

                paintModuleGlow(self._state, true)
                Library._arraylist_set(settings.flag, settings.title or settings.flag, self._state)

                if self._status_hook then
                    self._status_hook()
                end
                if hasNotification then
                    notifyStateChange(self._state)
                end

                settings.callback(self._state)
            end
            
            function ModuleManager:connect_keybind()
                if not Library._config._keybinds[settings.flag] then
                    return
                end

                local function holdMode()
                    return hasSetting and moduleRecord().ActivationMode == 'Hold'
                end

                Connections[settings.flag..'_keybind'] = UserInputService.InputBegan:Connect(function(input: InputObject, process: boolean)
                    if process then
                        return
                    end
                    
                    if tostring(input.KeyCode) ~= Library._config._keybinds[settings.flag] then
                        return
                    end
                    
                    if holdMode() then
                        if not self._state then
                            self:change_state(true)
                        end
                    else
                        self:change_state(not self._state)
                    end
                end)

                -- Hold mode: the module follows the key, so it turns off when the key is released
                if hasSetting then
                    Connections:disconnect(settings.flag..'_keybind_end')
                    Connections[settings.flag..'_keybind_end'] = UserInputService.InputEnded:Connect(function(input: InputObject)
                        if holdMode() and self._state and tostring(input.KeyCode) == Library._config._keybinds[settings.flag] then
                            self:change_state(false)
                        end
                    end)
                end
            end

            function ModuleManager:scale_keybind(empty: boolean)
                if Library._config._keybinds[settings.flag] and not empty then
                    local keybind_string = string.gsub(tostring(Library._config._keybinds[settings.flag]), 'Enum.KeyCode.', '')

                    local font_params = Instance.new('GetTextBoundsParams')
                    font_params.Text = keybind_string
                    font_params.Font = Font.new('rbxasset://fonts/families/Montserrat.json', Enum.FontWeight.Bold)
                    font_params.Size = 10
                    font_params.Width = 10000
            
                    local font_size = TextService:GetTextBoundsAsync(font_params)
                    
                    Keybind.Size = UDim2.fromOffset(font_size.X + 6, 15)
                    TextLabel.Size = UDim2.fromOffset(font_size.X, 13)
                else
                    Keybind.Size = UDim2.fromOffset(31, 15)
                    TextLabel.Size = UDim2.fromOffset(25, 13)
                end
            end

