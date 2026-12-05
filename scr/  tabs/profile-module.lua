--@part tabs/profile-module
        -- Tab:create_profile_module({ title, description, section }) builds a module to save, load, delete, export and
        -- import profiles (see Library.SaveProfile / LoadProfile). Returns { Module, Refresh }.
        function TabManager:create_profile_module(settings)
            settings = settings or {}
            local flagBase = 'sxh_' .. (settings.flag or 'profiles')  -- "sxh_" flags are not part of a profile

            local ProfileModule = TabManager:create_module({
                title = settings.title or 'Profiles',
                description = settings.description or 'Save and load named configurations',
                flag = flagBase,
                section = settings.section or 'left',
                callback = function() end,
            })

            local manager = { Module = ProfileModule }
            local selected = Library.GetActiveProfile()
            local typedName = ''
            local typedCode = ''
            local dropdown = nil

            local status = ProfileModule:create_text({ text = '', CustomYSize = 18, customScale = 24 })
            local function showStatus()
                local active = Library.GetActiveProfile()
                status:Set({ text = 'Active profile: ' .. (active or 'none') .. (Library.GetProfileAutoSave() and '  (auto save on)' or '') })
            end

            -- The list starts on the active profile; its own saved value is not used
            local function listDefinition()
                local options = Library.GetProfiles()
                if #options == 0 then
                    options = { '(no profiles)' }
                end
                Library._config._flags[flagBase .. '_select'] = selected or options[1]
                return {
                    title = 'Profile',
                    flag = flagBase .. '_select',
                    options = options,
                    maximum_options = math.clamp(#options, 1, 6),
                    callback = function(option)
                        if table.find(Library.GetProfiles(), option) then
                            selected = option
                        end
                    end,
                }
            end

            dropdown = ProfileModule:create_dropdown(listDefinition())

            function manager.Refresh()
                local definition = listDefinition()
                definition.Order = true  -- the new list takes the place of the old one
                dropdown = dropdown:New(definition)
                showStatus()
            end

            ProfileModule:create_textbox({
                title = 'Profile name',
                placeholder = 'Type a name, then press Save',
                flag = flagBase .. '_name',
                callback = function(text)
                    typedName = text
                end,
            })

            ProfileModule:create_button({
                title = 'Save',
                callback = function()
                    local name = cleanName(typedName, 32) or Library.GetActiveProfile()
                    if Library.SaveProfile(name) then
                        selected = name
                        manager.Refresh()
                    end
                end,
            })

            ProfileModule:create_button({
                title = 'Load selected',
                callback = function()
                    if not selected then
                        Library.Notify.Info('Profile', 'Choose a profile first', 3)
                    elseif Library.LoadProfile(selected) then
                        showStatus()
                    end
                end,
            })

            ProfileModule:create_button({
                title = 'Delete selected',
                callback = function()
                    if selected and Library.DeleteProfile(selected) then
                        selected = nil
                        manager.Refresh()
                    end
                end,
            })

            ProfileModule:create_checkbox({
                title = 'Auto save the active profile',
                flag = flagBase .. '_autosave',
                callback = function(state)
                    if state ~= Library.GetProfileAutoSave() then
                        Library.SetProfileAutoSave(state)
                    end
                    showStatus()
                end,
            })

            ProfileModule:create_divider({ showtopic = true, title = 'Share' })

            ProfileModule:create_button({
                title = 'Copy profile code',
                callback = function()
                    Library.ExportProfile(selected)
                end,
            })

            local codeBox = ProfileModule:create_textbox({
                title = 'Profile code',
                placeholder = 'Paste a code, then press Import',
                flag = flagBase .. '_code',
                callback = function(text)
                    typedCode = text
                end,
            })

            ProfileModule:create_button({
                title = 'Import as the name above',
                callback = function()
                    local name = cleanName(typedName, 32) or 'Imported'
                    if Library.ImportProfile(name, typedCode) then
                        selected = name
                        typedCode = ''
                        codeBox:update_text('')  -- the saved config does not keep a long code
                        manager.Refresh()
                    end
                end,
            })

            showStatus()
            return manager
        end

