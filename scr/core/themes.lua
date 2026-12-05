--@part core/themes
-- Theme Colors (Light and Dark are built in, add your own with GG.Themes or Library.AddTheme)
local Theme = {
    Light = {
        Background = Color3.fromRGB(245, 247, 250),
        BackgroundSecondary = Color3.fromRGB(255, 255, 255),
        ModuleBackground = Color3.fromRGB(255, 255, 255),
        TextPrimary = Color3.fromRGB(30, 30, 40),
        TextSecondary = Color3.fromRGB(90, 90, 110),
        Accent = Color3.fromRGB(99, 102, 241),
        AccentHover = Color3.fromRGB(129, 140, 248),
        Stroke = Color3.fromRGB(220, 225, 235),
        Divider = Color3.fromRGB(230, 233, 240),
        ToggleOff = Color3.fromRGB(200, 200, 210),
        Card = Color3.fromRGB(235, 238, 245),
    },
    Dark = {
        Background = Color3.fromRGB(12, 13, 15),
        BackgroundSecondary = Color3.fromRGB(22, 28, 38),
        ModuleBackground = Color3.fromRGB(22, 28, 38),
        TextPrimary = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(152, 181, 255),
        Accent = Color3.fromRGB(152, 181, 255),
        AccentHover = Color3.fromRGB(180, 200, 255),
        Stroke = Color3.fromRGB(52, 66, 89),
        Divider = Color3.fromRGB(52, 66, 89),
        ToggleOff = Color3.fromRGB(66, 80, 115),
        Card = Color3.fromRGB(32, 38, 51),
    }
}

local BUILT_IN_THEMES = { Light = true, Dark = true }

-- Every color a theme can set
local THEME_KEYS = {
    Background = true,
    BackgroundSecondary = true,
    ModuleBackground = true,
    TextPrimary = true,
    TextSecondary = true,
    Accent = true,
    AccentHover = true,
    Stroke = true,
    Divider = true,
    ToggleOff = true,
    Card = true,
}

-- Builds a full theme from a partial one: missing colors come from `Base` (default "Dark")
local function buildTheme(definition)
    local base = Theme[definition.Base] or Theme.Dark
    local result = {}

    for key, value in pairs(base) do
        result[key] = value
    end
    for key, value in pairs(definition) do
        if THEME_KEYS[key] and typeof(value) == "Color3" then
            result[key] = value
        end
    end
    if typeof(definition.Accent) == "Color3" and typeof(definition.AccentHover) ~= "Color3" then
        result.AccentHover = definition.Accent:Lerp(Color3.new(1, 1, 1), 0.2)
    end

    return result
end

-- Themes given before the library loads: getgenv().GG = { Themes = { Ocean = { Base = "Dark", Accent = ... } } }
if type(GG.Themes) == "table" then
    for name, definition in pairs(GG.Themes) do
        if type(definition) == "table" and not BUILT_IN_THEMES[name] then
            Theme[name] = buildTheme(definition)
        end
    end
end

-- Themes saved by the theme editor: <FolderName>/themes/<name>.json with { Colors = { Key = { r, g, b } } }
local THEME_FOLDER = FOLDER_NAME .. "/themes"

-- colors: { Key = { r, g, b } }. Unknown keys and bad values are ignored; missing colors come from the Dark theme.
local function themeFromColors(colors)
    local definition = {}
    for key, rgb in pairs(colors) do
        if THEME_KEYS[key] and type(rgb) == "table" and tonumber(rgb[1]) and tonumber(rgb[2]) and tonumber(rgb[3]) then
            definition[key] = Color3.fromRGB(math.clamp(tonumber(rgb[1]), 0, 255), math.clamp(tonumber(rgb[2]), 0, 255), math.clamp(tonumber(rgb[3]), 0, 255))
        end
    end
    return buildTheme(definition)
end

local function loadSavedThemes()
    if not (listfiles and isfolder and readfile and isfolder(THEME_FOLDER)) then
        return
    end

    for _, path in ipairs(listfiles(THEME_FOLDER)) do
        local name = string.match(path, "([^/\\]+)%.json$")
        if name and not BUILT_IN_THEMES[name] then
            local ok, data = pcall(function()
                return game:GetService("HttpService"):JSONDecode(readfile(path))
            end)
            if ok and type(data) == "table" and type(data.Colors) == "table" then
                Theme[name] = themeFromColors(data.Colors)
            end
        end
    end
end
loadSavedThemes()

-- The active colors (a copy, so switching themes never edits the theme tables)
local CurrentTheme = {}

-- Copies a theme into `target` and applies the GG color overrides
local function applyThemeColors(target, source)
    for k, v in pairs(source) do
        target[k] = v
    end
    if GG.TextColor then target.TextPrimary = GG.TextColor end
    if GG.TextSecondaryColor then target.TextSecondary = GG.TextSecondaryColor end
    if GG.AccentColor then
        target.Accent = GG.AccentColor
        target.AccentHover = GG.AccentColor:Lerp(Color3.new(1, 1, 1), 0.2)
    end
end

if not Theme[GG.Theme] then
    GG.Theme = "Dark"
end
applyThemeColors(CurrentTheme, Theme[GG.Theme])

-- Repaints everything that is already on screen with the colors in CurrentTheme
local function repaintTheme()
    -- Color picker popups are parented separately from the main interface.
    for index = #Library._color_popups, 1, -1 do
        local updatePopupTheme = Library._color_popups[index]
        if updatePopupTheme then
            local success = pcall(updatePopupTheme)
            if not success then
                table.remove(Library._color_popups, index)
            end
        end
    end

    local gui = Library._ui
    if gui then
        local container = gui:FindFirstChild("Container")
        if container then
            container.BackgroundColor3 = CurrentTheme.Background
            local stroke = container:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Color = CurrentTheme.Stroke end
        end

        for _, obj in ipairs(gui:GetDescendants()) do
            if not obj:IsA("GuiObject") then
                continue
            end

            local name = obj.Name

            if name == "Module" and obj:IsA("Frame") then
                obj.BackgroundColor3 = CurrentTheme.ModuleBackground
                local st = obj:FindFirstChildOfClass("UIStroke")
                if st then st.Color = CurrentTheme.Stroke end
            elseif name == "Paragraph" or name == "Text" then
                obj.BackgroundColor3 = CurrentTheme.Card
            elseif name == "ControlDivider" then
                -- the divider control follows the UI text color
                obj.BackgroundColor3 = CurrentTheme.TextPrimary
            elseif name == "Divider" and obj:IsA("Frame") then
                obj.BackgroundColor3 = CurrentTheme.Stroke
            elseif obj:IsA("Frame") and (name == "Drag" or name == "Fill" or name == "Box" or name == "Keybind" or name == "KeybindBox" or name == "Pin") then
                obj.BackgroundColor3 = CurrentTheme.Accent
            elseif obj:IsA("TextBox") and name == "Textbox" then
                obj.BackgroundColor3 = CurrentTheme.Accent
                obj.TextColor3 = CurrentTheme.TextPrimary
            elseif obj:IsA("TextLabel") or obj:IsA("TextBox") then
                if name == "ClientName" then
                    -- with the galactic effect the text stays white and the gradient does the coloring
                    if not GG.GalacticText then
                        obj.TextColor3 = CurrentTheme.Accent
                    end
                elseif name == "ModuleName" then
                    obj.TextColor3 = CurrentTheme.Accent
                elseif name == "Description" or name == "Value" or name == "CurrentOption" then
                    obj.TextColor3 = CurrentTheme.TextSecondary
                elseif name ~= "Option" and name ~= "KeybindLabel" then
                    -- general labels
                    if obj.TextTransparency < 0.5 then
                        obj.TextColor3 = CurrentTheme.TextPrimary
                    end
                end
            end
        end

        for _, data in ipairs(Library._all_modules or {}) do
            if data.frame then
                data.frame.BackgroundColor3 = CurrentTheme.ModuleBackground
            end
        end
    end

    -- Extra pieces (info card, key hint, watermark pill...) repaint themselves here
    for _, hook in ipairs(Library._theme_hooks or {}) do
        pcall(hook)
    end
end

-- Switch to any registered theme: "Dark", "Light" or a custom one
function Library_SetTheme(name)
    if not Theme[name] then
        name = "Dark"
    end
    GG.Theme = name
    applyThemeColors(CurrentTheme, Theme[name])
    repaintTheme()

    if Library.Notify then
        Library.Notify.Success("Theme", "Switched to " .. name, 2)
    end
    return true
end

