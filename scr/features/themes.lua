--@part features/themes
-- Themes -------------------------------------------------------------------
-- Library.SaveTheme("Mine") keeps the colors that are on screen as a theme (<FolderName>/themes/<name>.json).
-- Saved themes load at start-up and appear in Library.GetThemes().
local function colorsOf(colors)
    local rgb = {}
    for key in pairs(THEME_KEYS) do
        local color = colors[key]
        if typeof(color) == "Color3" then
            rgb[key] = {
                math.floor(color.R * 255 + 0.5),
                math.floor(color.G * 255 + 0.5),
                math.floor(color.B * 255 + 0.5),
            }
        end
    end
    return rgb
end

local function storeTheme(name, rgb)
    if not (writefile and makefolder and isfolder) then
        return false
    end
    local ok, result = pcall(function()
        if not isfolder(THEME_FOLDER) then
            makefolder(THEME_FOLDER)
        end
        writefile(THEME_FOLDER .. "/" .. name .. ".json", HttpService:JSONEncode({ Name = name, Colors = rgb }))
    end)
    if not ok then
        warn("[Sora x Hikaru] could not write the theme:", result)
        return false
    end
    Theme[name] = themeFromColors(rgb)
    return true
end

-- Returns the name it was saved under, or false
function Library.SaveTheme(name)
    name = cleanName(name, 24)
    if not name then
        Library.Notify.Error("Theme", "Type a name for the theme", 3)
        return false
    end
    if BUILT_IN_THEMES[name] then
        Library.Notify.Error("Theme", '"' .. name .. '" is a built-in theme, pick another name', 3)
        return false
    end
    if not storeTheme(name, colorsOf(CurrentTheme)) then
        Library.Notify.Error("Theme", "Could not write the theme file", 3)
        return false
    end
    Library.Notify.Success("Theme", 'Saved "' .. name .. '"', 3)
    return name
end

function Library.DeleteTheme(name)
    if type(name) ~= "string" or BUILT_IN_THEMES[name] or not Theme[name] then
        Library.Notify.Error("Theme", "Only your own themes can be deleted", 3)
        return false
    end

    local path = THEME_FOLDER .. "/" .. name .. ".json"
    if isfile and delfile and isfile(path) then
        delfile(path)
    end
    Theme[name] = nil
    if GG.Theme == name then
        GG.AccentColor, GG.TextColor, GG.TextSecondaryColor = nil, nil, nil
        Library_SetTheme("Dark")
    end
    Library.Notify.Warn("Theme", 'Deleted "' .. name .. '"', 3)
    return true
end

-- The colors on screen as a text code, copied to the clipboard
function Library.ExportTheme()
    local code = HttpService:JSONEncode({ Name = GG.Theme, Colors = colorsOf(CurrentTheme) })
    if setclipboard then
        setclipboard(code)
        Library.Notify.Success("Theme", "Theme code copied", 3)
    else
        Library.Notify.Info("Theme", "This executor cannot copy: the code is returned", 3)
    end
    return code
end

-- Adds a theme from a text code and saves it. Returns the name, or false.
function Library.ImportTheme(code)
    local ok, data = pcall(function()
        return HttpService:JSONDecode(code)
    end)
    if not ok or type(data) ~= "table" or type(data.Colors) ~= "table" then
        Library.Notify.Error("Theme", "That is not a valid theme code", 3)
        return false
    end

    local name = cleanName(data.Name, 24) or "Imported"
    if BUILT_IN_THEMES[name] then
        name = name .. " imported"
    end
    if not storeTheme(name, data.Colors) then
        Library.Notify.Error("Theme", "Could not write the theme file", 3)
        return false
    end
    Library.Notify.Success("Theme", 'Imported "' .. name .. '"', 3)
    return name
end

