--@part core/library
Library = {
    _config = Config:load(game.GameId),

    _choosing_keybind = false,
    _device = nil,

    _ui_open = true,
    _ui_scale = 1,
    _ui_loaded = false,
    _ui = nil,

    _dragging = false,
    _drag_start = nil,
    _container_position = nil,

    _all_modules = {},  -- for Search
    _controls = {},     -- how each control re-applies its saved value (used when a profile is loaded)
    _color_popups = {},
    _theme_hooks = {},  -- extra pieces that repaint themselves when the theme changes
}
Library.__index = Library
Library.SetTheme = Library_SetTheme

-- Plugin support: internals used by PluginSystem
Library._connections = Connections
function Library.SaveSilent()
    Config:save(game.GameId, Library._config)
end

-- Theme API ---------------------------------------------------------
-- Library.AddTheme("Ocean", { Base = "Dark", Accent = Color3.fromRGB(0, 170, 255) })
-- Library.SetTheme("Ocean")
function Library.AddTheme(name, definition)
    if type(name) ~= "string" or name == "" then
        error("theme name must be a non-empty string", 2)
    end
    if type(definition) ~= "table" then
        error("a theme must be a table of colors", 2)
    end
    if BUILT_IN_THEMES[name] then
        error('"' .. name .. '" is a built-in theme, pick another name', 2)
    end
    Theme[name] = buildTheme(definition)
    return name
end

function Library.GetThemes()
    local names = {}
    for name in pairs(Theme) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function Library.GetTheme()
    return GG.Theme
end

function Library.GetThemeColors()
    return table.clone(CurrentTheme)
end

-- Change one color of the active theme and repaint. Text and accent colors also stay after SetTheme.
-- Keys: Background, BackgroundSecondary, ModuleBackground, TextPrimary, TextSecondary, Accent,
-- AccentHover, Stroke, Divider, ToggleOff, Card
function Library.SetThemeColor(key, color)
    if not THEME_KEYS[key] then
        error('unknown theme color "' .. tostring(key) .. '"', 2)
    end
    if typeof(color) ~= "Color3" then
        error("the color must be a Color3", 2)
    end

    CurrentTheme[key] = color
    if key == "Accent" then
        CurrentTheme.AccentHover = color:Lerp(Color3.new(1, 1, 1), 0.2)
        GG.AccentColor = color
    elseif key == "TextPrimary" then
        GG.TextColor = color
    elseif key == "TextSecondary" then
        GG.TextSecondaryColor = color
    end

    repaintTheme()
end

-- Icon helpers (also usable from your own scripts)
Library.ApplyIcon = applyIcon                       -- Library.ApplyIcon(imageLabel, "trash-2", optionalTintColor)
Library.GetImage = resolveImageContent              -- turns an asset id / number / URL into an image string
Library.GetLucideIcon = function(name, size) return lucideAsset(name, size or 48) end

-- Make sure the config always has the sub tables the library expects
Library._config._flags = Library._config._flags or {}
Library._config._keybinds = Library._config._keybinds or {}
Library._config._library = Library._config._library or {}

-- Config Manager 
function Library.SaveConfig()
    Config:save(game.GameId, Library._config)
    if Library.Notify then
        Library.Notify.Success("Config", "Save config", 3)
    end
end

function Library.LoadConfig()
    Library._config = Config:load(game.GameId)
    if Library.Notify then
        Library.Notify.Info("Config", " load config (Reopen UI to fully apply)", 4)
    end
    return Library._config
end

function Library.ResetConfig()
    Library._config = {
        _flags = {},
        _keybinds = {},
        _library = {}
    }
    Config:save(game.GameId, Library._config)
    if Library.Notify then
        Library.Notify.Warn("Config", " reset config ", 3)
    end
end

function Library.ExportConfig()
    local ok, encoded = pcall(function()
        return HttpService:JSONEncode(Library._config)
    end)
    if ok and encoded then
        if setclipboard then
            pcall(setclipboard, encoded)
            if Library.Notify then
                Library.Notify.Success("Config", "did copy config in clipboard", 3)
            end
        else
            if Library.Notify then
                Library.Notify.Info("Config", "Export OK (no copy in setclipboard)", 3)
            end
        end
        return encoded
    end
    if Library.Notify then
        Library.Notify.Error("Config", "Export wrong", 3)
    end
    return nil
end

function Library.ImportConfig(jsonString)
    if not jsonString or jsonString == "" then
        if Library.Notify then
            Library.Notify.Error("Config", "nothing config ", 3)
        end
        return false
    end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(jsonString)
    end)
    if ok and typeof(data) == "table" then
        Library._config = data
        Config:save(game.GameId, Library._config)
        if Library.Notify then
            Library.Notify.Success("Config", "Import thành công (mở lại UI để áp dụng)", 4)
        end
        return true
    end
    if Library.Notify then
        Library.Notify.Error("Config", "Import wrong - JSON wrong", 3)
    end
    return false
end

function Library.GetKeybinds()
    local list = {}
    for flag, key in pairs(Library._config._keybinds or {}) do
        table.insert(list, {
            flag = flag,
            key = tostring(key):gsub("Enum.KeyCode.", "")
        })
    end
    return list
end

function Library.ClearKeybind(flag)
    if Library._config._keybinds then
        Library._config._keybinds[flag] = nil
        Config:save(game.GameId, Library._config)
    end
end

function Library.ClearAllKeybinds()
    Library._config._keybinds = {}
    Config:save(game.GameId, Library._config)
    if Library.Notify then
        Library.Notify.Warn("Keybinds", "del keybind", 3)
    end
end

