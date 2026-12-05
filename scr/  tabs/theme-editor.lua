--@part tabs/theme-editor
        -- Tab:create_theme_editor({ title, section, themes_title, themes_section }) builds two modules: the colors of
        -- the UI (they change live while you drag) and the themes (pick, save, delete, export, import).
        -- Returns { Colors, Themes, Refresh }.
        function TabManager:create_theme_editor(settings)
            settings = settings or {}
            local flagBase = 'sxh_' .. (settings.flag or 'theme')  -- "sxh_" flags are not part of a profile

            local ColorsModule = TabManager:create_module({
                title = settings.title or 'Theme editor',
                description = 'Drag a color: the UI changes live',
                flag = flagBase .. '_colors',
                section = settings.section or 'left',
                callback = function() end,
            })
            local ThemesModule = TabManager:create_module({
                title = settings.themes_title or 'Themes',
                description = 'Pick, save and share themes',
                flag = flagBase .. '_themes',
                section = settings.themes_section or 'right',
                callback = function() end,
            })

            local manager = { Colors = ColorsModule, Themes = ThemesModule }

            -- The editor changes the colors on screen; a repaint walks the whole window, so the colors of a drag
            -- are collected and applied a few times a second
            local pending, scheduled = {}, false
            local function queueColor(key, color)
                pending[key] = color
                if scheduled then
                    return
                end
                scheduled = true
                task.delay(0.1, function()
                    scheduled = false
                    for pendingKey, pendingColor in pairs(pending) do
                        Library.SetThemeColor(pendingKey, pendingColor)
                    end
                    table.clear(pending)
                end)
            end

            local colorKeys = {
                { 'Background', 'Window background' },
                { 'BackgroundSecondary', 'Secondary background' },
                { 'ModuleBackground', 'Module background' },
                { 'Card', 'Card' },
                { 'TextPrimary', 'Text' },
                { 'TextSecondary', 'Secondary text' },
                { 'Accent', 'Accent' },
                { 'AccentHover', 'Accent hover' },
                { 'Stroke', 'Stroke' },
                { 'Divider', 'Divider' },
                { 'ToggleOff', 'Toggle off' },
            }

            local pickers = {}
            local colors = Library.GetThemeColors()
            for _, entry in ipairs(colorKeys) do
                local key = entry[1]
                Library._config._flags[flagBase .. '_' .. key] = nil  -- start from the colors on screen
                pickers[key] = ColorsModule:create_colorpicker({
                    title = entry[2],
                    flag = flagBase .. '_' .. key,
                    default = colors[key],
                    callback = function(color)
                        queueColor(key, color)
                    end,
                })
            end

            -- Show the colors of the theme on screen in the pickers (without changing anything)
            local function syncPickers()
                local current = Library.GetThemeColors()
                for key, picker in pairs(pickers) do
                    picker:SetSilent(current[key])
                end
            end

            -- Colors changed by hand (accent, text) are kept over a theme change; a theme of its own starts clean
            local function useTheme(name)
                GG.AccentColor, GG.TextColor, GG.TextSecondaryColor = nil, nil, nil
                Library.SetTheme(name)
                syncPickers()
            end

            local typedName = ''
            local typedCode = ''
            local themeDropdown = nil

            local function listDefinition()
                local names = Library.GetThemes()
                Library._config._flags[flagBase .. '_select'] = Library.GetTheme()  -- starts on the active theme
                return {
                    title = 'Theme',
                    flag = flagBase .. '_select',
                    options = names,
                    maximum_options = math.clamp(#names, 1, 6),
                    callback = function(option)
                        if option ~= Library.GetTheme() then
                            useTheme(option)
                        end
                    end,
                }
            end

            themeDropdown = ThemesModule:create_dropdown(listDefinition())

            function manager.Refresh()
                local definition = listDefinition()
                definition.Order = true  -- the new list takes the place of the old one
                themeDropdown = themeDropdown:New(definition)
                syncPickers()
            end

            ThemesModule:create_button({
                title = 'Reset colors',
                callback = function()
                    useTheme(Library.GetTheme())
                end,
            })

            ThemesModule:create_divider({ showtopic = true, title = 'Save' })

            ThemesModule:create_textbox({
                title = 'Theme name',
                placeholder = 'Type a name, then press Save',
                flag = flagBase .. '_name',
                callback = function(text)
                    typedName = text
                end,
            })

            ThemesModule:create_button({
                title = 'Save theme',
                callback = function()
                    local name = Library.SaveTheme(typedName)
                    if name then
                        GG.Theme = name
                        manager.Refresh()
                    end
                end,
            })

            ThemesModule:create_button({
                title = 'Delete this theme',
                callback = function()
                    if Library.DeleteTheme(Library.GetTheme()) then
                        manager.Refresh()
                    end
                end,
            })

            ThemesModule:create_divider({ showtopic = true, title = 'Share' })

            ThemesModule:create_button({
                title = 'Copy theme code',
                callback = function()
                    Library.ExportTheme()
                end,
            })

            local codeBox = ThemesModule:create_textbox({
                title = 'Theme code',
                placeholder = 'Paste a code, then press Import',
                flag = flagBase .. '_code',
                callback = function(text)
                    typedCode = text
                end,
            })

            ThemesModule:create_button({
                title = 'Import theme',
                callback = function()
                    local name = Library.ImportTheme(typedCode)
                    if name then
                        typedCode = ''
                        codeBox:update_text('')
                        manager.Refresh()
                        useTheme(name)
                    end
                end,
            })

            return manager
        end

