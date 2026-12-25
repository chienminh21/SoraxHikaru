getgenv().GG = getgenv().GG or {}

-- Defaults 
GG.SelectedLanguage = GG.SelectedLanguage or "en"
GG.Theme = GG.Theme or "Dark"
GG.UIName = GG.UIName or "Sora x Hikaru"
GG.FolderName = GG.FolderName or "SoraHikaru"
GG.GuiName = GG.GuiName or "SoraHikaru"
GG.Transparency = GG.Transparency or 0.15
GG.Watermark = GG.Watermark ~= false
GG.ToggleKey = GG.ToggleKey or Enum.KeyCode.Insert  -- phím mở/đóng UI: một KeyCode, tên của nó ("RightShift") hoặc danh sách ({ Enum.KeyCode.Insert, Enum.KeyCode.RightShift })
GG.ToggleKeyRebind = GG.ToggleKeyRebind ~= false     -- true (mặc định): bấm vào tên phím ở thanh bên rồi bấm phím khác để đổi. false: khóa phím
GG.Animations = GG.Animations ~= false              -- bật/tắt tween
GG.TextColor = GG.TextColor or nil
GG.TextSecondaryColor = GG.TextSecondaryColor or nil
GG.AccentColor = GG.AccentColor or nil
GG.GalacticText = GG.GalacticText ~= false
GG.GalacticColor1 = GG.GalacticColor1 or Color3.fromRGB(99, 102, 241)
GG.GalacticColor2 = GG.GalacticColor2 or Color3.fromRGB(236, 72, 153)
GG.GalacticSpeed = GG.GalacticSpeed or 1.5
GG.Search = GG.Search ~= false                      -- circle search button in the top-right corner
GG.SearchKey = GG.SearchKey or Enum.KeyCode.F       -- Ctrl + this key opens the search
GG.Themes = GG.Themes or nil                       -- custom themes: { Ocean = { Base = "Dark", Accent = Color3... } }
GG.Version = GG.Version or "v2.0"                   -- shown in the sidebar info card
GG.InfoText = GG.InfoText or "Have a good day! ♡"   -- the line under the title of the info card
GG.InfoLink = GG.InfoLink or nil                    -- a link (a Discord invite...): shown in that line instead of InfoText
GG.InfoCopyLink = GG.InfoCopyLink == true           -- true: clicking the info card copies the link (or the text). Off unless true
GG.NotificationSoundId = GG.NotificationSoundId or nil  -- "rbxassetid://..." played by the notification "Sound" option of a module
GG.NotifyMode = GG.NotifyMode or nil                -- "new" (default), "old" or "dynamic"; nil = use the saved choice
GG.DynamicIslandUrls = GG.DynamicIslandUrls or nil   -- { Dark = "...Lib/d.lua", Light = "...Lib/n.lua" }: where the Dynamic Island modules load from; nil = the SoraxHikaru repository
GG.DynamicIslandModules = GG.DynamicIslandModules or nil  -- or the modules themselves: { Dark = table | function, Light = table | function }
GG.ImageBackground = GG.ImageBackground or ""       -- image behind the window: "rbxassetid://..." / image URL / "" (none)
GG.ImageBackgroundStyle = GG.ImageBackgroundStyle or "Crop"  -- Stretch | Fit | Crop | Tile | FadeLeft | FadeRight | FadeTop | FadeBottom
GG.ImageBackgroundTransparency = GG.ImageBackgroundTransparency or 0.7
GG.LucideUrl = GG.LucideUrl or nil                  -- optional custom URL for the Lucide icon library loader
GG.WatermarkIcon = GG.WatermarkIcon or "rbxassetid://76051962811019"  -- watermark image: asset id / image URL / Lucide name
GG.WatermarkSize = GG.WatermarkSize or 40           -- icon size in pixels
GG.WatermarkPosition = GG.WatermarkPosition or "TopLeft"  -- TopLeft | TopRight | BottomLeft | BottomRight
GG.WatermarkOffset = GG.WatermarkOffset or Vector2.new(12, 12)  -- distance from the screen corner
GG.WatermarkTransparency = GG.WatermarkTransparency or 0  -- 0 = solid, 1 = invisible
GG.WatermarkColor = GG.WatermarkColor or nil        -- optional tint (Color3)
GG.WatermarkText = GG.WatermarkText or ""           -- optional text next to the icon, "{fps}" shows the FPS ("" = none)

-- Visual features: all of them are OFF unless you set them to true (only the value true turns them on)
GG.TabHighlight = GG.TabHighlight == true               -- a box that slides to the selected tab
GG.ModuleGlow = GG.ModuleGlow == true                   -- the border of an enabled module takes the accent color
GG.SliderBubble = GG.SliderBubble == true               -- a bubble with the value above the knob while a slider is dragged
GG.ColorPickerAlpha = GG.ColorPickerAlpha == true       -- an alpha bar in every color picker (or alpha = true on one picker)
GG.NotificationHistory = GG.NotificationHistory == true -- a bell button with the list of past notifications
GG.ArrayList = GG.ArrayList == true                     -- list of the enabled modules on the screen
GG.ArrayListPosition = GG.ArrayListPosition or "TopRight"  -- TopLeft | TopRight | BottomLeft | BottomRight
GG.CommandPalette = GG.CommandPalette == true           -- Ctrl + K opens a palette to jump to any feature or run a command
GG.CommandPaletteKey = GG.CommandPaletteKey or Enum.KeyCode.K
GG.ResizableWindow = GG.ResizableWindow == true         -- a handle in the bottom right corner to resize the window
GG.WindowMinScale = GG.WindowMinScale or 0.6
GG.WindowMaxScale = GG.WindowMaxScale or 1.6

local UI_NAME = GG.UIName
local FOLDER_NAME = GG.FolderName
local GUI_NAME = GG.GuiName
local VERSION = GG.Version

GG.Language = GG.Language or {
    CheckboxEnabled = "Enabled",
    CheckboxDisabled = "Disabled",
    SliderValue = "Value",
    DropdownSelect = "Select",
    DropdownNone = "None",
    DropdownSelected = "Selected",
    ButtonClick = "Click",
    TextboxEnter = "Enter",
    ModuleEnabled = "Enabled",
    ModuleDisabled = "Disabled",
    TabGeneral = "General",
    TabSettings = "Settings",
    Loading = "Loading...",
    Error = "Error",
    Success = "Success"
}

local SelectedLanguage = GG.SelectedLanguage or "en"

-- Assigned in the library section below; the theme functions need it
local Library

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
                if st then st.Color = obj:GetAttribute("Active") and CurrentTheme.Accent or CurrentTheme.Stroke end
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

function convertStringToTable(inputString)
    local result = {}
    for value in string.gmatch(inputString, "([^,]+)") do
        local trimmedValue = value:match("^%s*(.-)%s*$")
        table.insert(result, trimmedValue)
    end

    return result
end

function convertTableToString(inputTable)
    return table.concat(inputTable, ", ")
end

local UserInputService = cloneref(game:GetService('UserInputService'))
local ContentProvider = cloneref(game:GetService('ContentProvider'))
local TweenService = cloneref(game:GetService('TweenService'))
local HttpService = cloneref(game:GetService('HttpService'))
local TextService = cloneref(game:GetService('TextService'))
local RunService = cloneref(game:GetService('RunService'))
local Lighting = cloneref(game:GetService('Lighting'))
local Players = cloneref(game:GetService('Players'))
local CoreGui = cloneref(game:GetService('CoreGui'))
local Debris = cloneref(game:GetService('Debris'))

local mouse = Players.LocalPlayer:GetMouse()
local old_SoraHikaru = CoreGui:FindFirstChild(GUI_NAME)

if old_SoraHikaru then
    Debris:AddItem(old_SoraHikaru, 0)
end

if not isfolder(FOLDER_NAME) then
    makefolder(FOLDER_NAME)
end

-- Small helper: create an Instance, set its properties, then parent it
local function mk(class, props, parent)
    local object = Instance.new(class)
    if props then
        for key, value in pairs(props) do
            object[key] = value
        end
    end
    if parent then
        object.Parent = parent
    end
    return object
end

---------------------------------------------------------------------
-- Icons and images
--   * Lucide icons by name ("trash-2", "alert-circle", "coin"...) -> https://lucide.dev
--   * "rbxassetid://123", a bare asset number, or an image URL (https://...)
--   * a table: { Image = "rbxassetid://...", ImageRectSize = Vector2, ImageRectOffset = Vector2 }
---------------------------------------------------------------------
local LucideLib = nil
local lucideTried = false
local lucideNames = nil
local lucideCache = {}
local imageCache = {}

-- Old Lucide names that were renamed (the bundled Lucide version may only know one of them)
local ICON_ALIASES = {
    coin = "coins",
    money = "banknote",
    cash = "banknote",
    ["alert-circle"] = "circle-alert",
    ["alert-triangle"] = "triangle-alert",
    ["alert-octagon"] = "octagon-alert",
    ["check-circle"] = "circle-check",
    ["check-circle-2"] = "circle-check-big",
    ["x-circle"] = "circle-x",
    ["help-circle"] = "circle-help",
    ["more-horizontal"] = "ellipsis",
    ["more-vertical"] = "ellipsis-vertical",
    ["loader-2"] = "loader-circle",
    home = "house",
}
local REVERSE_ALIASES = {}
for old, new in pairs(ICON_ALIASES) do
    REVERSE_ALIASES[new] = old
end

-- Load the Lucide library once (only when an icon name is used)
local function getLucide()
    if LucideLib then
        return LucideLib
    end
    if lucideTried then
        return nil
    end
    lucideTried = true

    local urls = {}
    if type(GG.LucideUrl) == "string" and GG.LucideUrl ~= "" then
        table.insert(urls, GG.LucideUrl)
    end
    table.insert(urls, "https://github.com/latte-soft/lucide-roblox/releases/latest/download/lucide-roblox.luau")
    table.insert(urls, "https://github.com/latte-soft/lucide-roblox/releases/download/0.1.3/lucide-roblox.luau")

    for _, url in ipairs(urls) do
        local ok, lib = pcall(function()
            return loadstring(game:HttpGet(url))()
        end)
        if ok and type(lib) == "table" and lib.GetAsset then
            LucideLib = lib
            break
        end
    end

    if LucideLib then
        lucideNames = {}
        for _, iconName in ipairs(LucideLib.IconNames or {}) do
            lucideNames[iconName] = true
        end
    else
        warn("[Sora x Hikaru] Could not load the Lucide icon library, icons given by name will not show")
    end

    return LucideLib
end

-- Returns { Url, ImageRectSize, ImageRectOffset } for a Lucide icon name, or nil
local function lucideAsset(name, size)
    local lib = getLucide()
    if not lib then
        return nil
    end

    name = string.lower(tostring(name))
    name = (string.gsub(name, "^lucide[:%-]", ""))

    local key = name .. "@" .. tostring(size)
    if lucideCache[key] ~= nil then
        return lucideCache[key] or nil
    end

    local candidates = { name }
    if ICON_ALIASES[name] then table.insert(candidates, ICON_ALIASES[name]) end
    if REVERSE_ALIASES[name] then table.insert(candidates, REVERSE_ALIASES[name]) end

    for _, candidate in ipairs(candidates) do
        if not lucideNames or lucideNames[candidate] then
            local ok, asset = pcall(lib.GetAsset, candidate, size)
            if ok and asset then
                lucideCache[key] = asset
                return asset
            end
        end
    end

    lucideCache[key] = false
    return nil
end

local function hashString(text)
    local hash = 5381
    for index = 1, #text do
        hash = (hash * 33 + string.byte(text, index)) % 4294967296
    end
    return string.format("%08x", hash)
end

-- Turns an asset id / number / URL into something an ImageLabel can show (nil if not possible)
local function resolveImageContent(source)
    if source == nil or source == "" then
        return nil
    end
    if type(source) == "number" then
        return "rbxassetid://" .. tostring(source)
    end
    if type(source) ~= "string" then
        return nil
    end

    if string.match(source, "^rbxassetid://") or string.match(source, "^rbxasset://") or string.match(source, "^rbxthumb://") then
        return source
    end
    if string.match(source, "^%d+$") then
        return "rbxassetid://" .. source
    end

    -- Image from the internet: download once, then load it from the workspace folder
    if string.match(source, "^https?://") then
        if imageCache[source] then
            return imageCache[source]
        end
        if not (writefile and getcustomasset and isfile) then
            return nil
        end

        local ok, content = pcall(function()
            pcall(function()
                if not isfolder(FOLDER_NAME .. "/images") then
                    makefolder(FOLDER_NAME .. "/images")
                end
            end)
            local path = FOLDER_NAME .. "/images/" .. hashString(source) .. ".png"
            if not isfile(path) then
                writefile(path, game:HttpGet(source))
            end
            return getcustomasset(path)
        end)

        if ok and content then
            imageCache[source] = content
            return content
        end
    end

    return nil
end

-- Put an icon on an ImageLabel. `tint` recolors it (Lucide icons are white, so tinting works well).
-- Returns true when something was applied.
local function applyIcon(label, icon, tint)
    if not label or icon == nil or icon == "" then
        return false
    end

    label.ImageRectOffset = Vector2.new(0, 0)
    label.ImageRectSize = Vector2.new(0, 0)

    if type(icon) == "table" then
        local content = resolveImageContent(icon.Image or icon.Url or icon[1])
        if not content then
            return false
        end
        label.Image = content
        if icon.ImageRectSize then label.ImageRectSize = icon.ImageRectSize end
        if icon.ImageRectOffset then label.ImageRectOffset = icon.ImageRectOffset end
        if tint then label.ImageColor3 = tint end
        return true
    end

    local content = resolveImageContent(icon)
    if content then
        label.Image = content
        if tint then label.ImageColor3 = tint end
        return true
    end

    if type(icon) == "string" then
        local asset = lucideAsset(icon, 48)
        if asset then
            label.Image = asset.Url
            label.ImageRectSize = asset.ImageRectSize
            label.ImageRectOffset = asset.ImageRectOffset
            if tint then label.ImageColor3 = tint end
            return true
        end
    end

    return false
end

-- Value bubble (GG.SliderBubble): a small bubble with the value that follows the knob of a slider while it is dragged.
-- Returns nil when the feature is off, so callers only write `if bubble then ... end`.
local function createValueBubble(track)
    if not GG.SliderBubble then
        return nil
    end

    local frame = mk('Frame', {
        Name = 'ValueBubble',
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromOffset(0, -4),
        Size = UDim2.fromOffset(40, 16),
        BackgroundColor3 = CurrentTheme.Card,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 20,
    }, track)
    mk('UICorner', { CornerRadius = UDim.new(0, 5) }, frame)
    local outline = mk('UIStroke', { Color = CurrentTheme.Accent, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)
    local label = mk('TextLabel', {
        Name = 'BubbleText',
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
        TextSize = 10,
        TextColor3 = CurrentTheme.TextPrimary,
        TextTransparency = 1,
        ZIndex = 21,
    }, frame)

    local bubble = {}

    -- x: pixels from the left of the track
    function bubble.Move(x, text)
        frame.Position = UDim2.fromOffset(math.clamp(x, 20, track.Size.X.Offset - 20), -4)
        label.Text = tostring(text)
    end

    function bubble.Show(visible)
        if visible then
            -- colors are read now, so a theme change between two drags is honored
            frame.BackgroundColor3 = CurrentTheme.Card
            outline.Color = CurrentTheme.Accent
            label.TextColor3 = CurrentTheme.TextPrimary
        end
        local info = TweenInfo.new(0.15)
        TweenService:Create(frame, info, { BackgroundTransparency = visible and 0.05 or 1 }):Play()
        TweenService:Create(outline, info, { Transparency = visible and 0.4 or 1 }):Play()
        TweenService:Create(label, info, { TextTransparency = visible and 0 or 1 }):Play()
    end

    return bubble
end

local Connections = setmetatable({
    disconnect = function(self, connection)
        if not self[connection] then
            return
        end
    
        self[connection]:Disconnect()
        self[connection] = nil
    end,
    disconnect_all = function(self)
        for _, value in self do
            if typeof(value) == 'function' then
                continue
            end
    
            value:Disconnect()
        end
    end
}, Connections)


local Util = setmetatable({
    map = function(self: any, value: number, in_minimum: number, in_maximum: number, out_minimum: number, out_maximum: number)
        return (value - in_minimum) * (out_maximum - out_minimum) / (in_maximum - in_minimum) + out_minimum
    end,
    viewport_point_to_world = function(self: any, location: any, distance: number)
        local unit_ray = workspace.CurrentCamera:ScreenPointToRay(location.X, location.Y)

        return unit_ray.Origin + unit_ray.Direction * distance
    end,
    get_offset = function(self: any)
        local viewport_size_Y = workspace.CurrentCamera.ViewportSize.Y

        return self:map(viewport_size_Y, 0, 2560, 8, 56)
    end
}, Util)


local AcrylicBlur = {}
AcrylicBlur.__index = AcrylicBlur


function AcrylicBlur.new(object: GuiObject)
    local self = setmetatable({
        _object = object,
        _folder = nil,
        _frame = nil,
        _root = nil
    }, AcrylicBlur)

    self:setup()

    return self
end


function AcrylicBlur:create_folder()
    local old_folder = workspace.CurrentCamera:FindFirstChild('AcrylicBlur')

    if old_folder then
        Debris:AddItem(old_folder, 0)
    end

    local folder = Instance.new('Folder')
    folder.Name = 'AcrylicBlur'
    folder.Parent = workspace.CurrentCamera

    self._folder = folder
end


function AcrylicBlur:create_depth_of_fields()
    local depth_of_fields = Lighting:FindFirstChild('AcrylicBlur') or Instance.new('DepthOfFieldEffect')
    depth_of_fields.FarIntensity = 0
    depth_of_fields.FocusDistance = 0.05
    depth_of_fields.InFocusRadius = 0.1
    depth_of_fields.NearIntensity = 1
    depth_of_fields.Name = 'AcrylicBlur'
    depth_of_fields.Parent = Lighting

    for _, object in Lighting:GetChildren() do
        if not object:IsA('DepthOfFieldEffect') then
            continue
        end

        if object == depth_of_fields then
            continue
        end

        Connections[object] = object:GetPropertyChangedSignal('FarIntensity'):Connect(function()
            object.FarIntensity = 0
        end)

        object.FarIntensity = 0
    end
end


function AcrylicBlur:create_frame()
    local frame = Instance.new('Frame')
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundTransparency = 1
    frame.Parent = self._object

    self._frame = frame
end


function AcrylicBlur:create_root()
    local part = Instance.new('Part')
    part.Name = 'Root'
    part.Color = Color3.new(0, 0, 0)
    part.Material = Enum.Material.Glass
    part.Size = Vector3.new(1, 1, 0)  -- Use a thin part
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.Locked = true
    part.CastShadow = false
    part.Transparency = 0.98
    part.Parent = self._folder

    -- Create a SpecialMesh to simulate the acrylic blur effect
    local specialMesh = Instance.new('SpecialMesh')
    specialMesh.MeshType = Enum.MeshType.Brick  -- Use Brick mesh or another type suitable for the effect
    specialMesh.Offset = Vector3.new(0, 0, -0.000001)  -- Small offset to prevent z-fighting
    specialMesh.Parent = part

    self._root = part  -- Store the part as root
end


function AcrylicBlur:setup()
    self:create_depth_of_fields()
    self:create_folder()
    self:create_root()
    
    self:create_frame()
    self:render(0.001)

    self:check_quality_level()
end


function AcrylicBlur:render(distance: number)
    local positions = {
        top_left = Vector2.new(),
        top_right = Vector2.new(),
        bottom_right = Vector2.new(),
    }

    local function update_positions(size: any, position: any)
        positions.top_left = position
        positions.top_right = position + Vector2.new(size.X, 0)
        positions.bottom_right = position + size
    end

    local function update()
        local top_left = positions.top_left
        local top_right = positions.top_right
        local bottom_right = positions.bottom_right

        local top_left3D = Util:viewport_point_to_world(top_left, distance)
        local top_right3D = Util:viewport_point_to_world(top_right, distance)
        local bottom_right3D = Util:viewport_point_to_world(bottom_right, distance)

        local width = (top_right3D - top_left3D).Magnitude
        local height = (top_right3D - bottom_right3D).Magnitude

        if not self._root then
            return
        end

        self._root.CFrame = CFrame.fromMatrix((top_left3D + bottom_right3D) / 2, workspace.CurrentCamera.CFrame.XVector, workspace.CurrentCamera.CFrame.YVector, workspace.CurrentCamera.CFrame.ZVector)
        self._root.Mesh.Scale = Vector3.new(width, height, 0)
    end

    local function on_change()
        local offset = Util:get_offset()
        local size = self._frame.AbsoluteSize - Vector2.new(offset, offset)
        local position = self._frame.AbsolutePosition + Vector2.new(offset / 2, offset / 2)

        update_positions(size, position)
        task.spawn(update)
    end

    Connections['cframe_update'] = workspace.CurrentCamera:GetPropertyChangedSignal('CFrame'):Connect(update)
    Connections['viewport_size_update'] = workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(update)
    Connections['field_of_view_update'] = workspace.CurrentCamera:GetPropertyChangedSignal('FieldOfView'):Connect(update)

    Connections['frame_absolute_position'] = self._frame:GetPropertyChangedSignal('AbsolutePosition'):Connect(on_change)
    Connections['frame_absolute_size'] = self._frame:GetPropertyChangedSignal('AbsoluteSize'):Connect(on_change)
    
    task.spawn(update)
end


function AcrylicBlur:check_quality_level()
    local game_settings = UserSettings().GameSettings
    local quality_level = game_settings.SavedQualityLevel.Value

    if quality_level < 8 then
        self:change_visiblity(false)
    end

    Connections['quality_level'] = game_settings:GetPropertyChangedSignal('SavedQualityLevel'):Connect(function()
        local game_settings = UserSettings().GameSettings
        local quality_level = game_settings.SavedQualityLevel.Value

        self:change_visiblity(quality_level >= 8)
    end)
end


function AcrylicBlur:change_visiblity(state: boolean)
    self._root.Transparency = state and 0.98 or 1
end


local Config = setmetatable({
    save = function(self: any, file_name: any, config: any)
        local success_save, result = pcall(function()
            local flags = HttpService:JSONEncode(config)
            writefile(FOLDER_NAME..'/'..file_name..'.json', flags)
        end)
    
        if not success_save then
            warn('failed to save config', result)
        elseif Library and Library._profile_hook then
            Library._profile_hook()
        end
    end,
    load = function(self: any, file_name: any, config: any)
        local success_load, result = pcall(function()
            if not isfile(FOLDER_NAME..'/'..file_name..'.json') then
                self:save(file_name, config)
        
                return
            end
        
            local flags = readfile(FOLDER_NAME..'/'..file_name..'.json')
        
            if not flags then
                self:save(file_name, config)
        
                return
            end

            return HttpService:JSONDecode(flags)
        end)
    
        if not success_load then
            warn('failed to load config', result)
        end
    
        if type(result) ~= 'table' then
            result = {
                _flags = {},
                _keybinds = {},
                _library = {}
            }
        end
    
        return result
    end
}, Config)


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

-- Profiles ---------------------------------------------------------------
-- A profile is the state of your features under a name: every control value, the keybinds and the settings of each
-- module, saved in <FolderName>/profiles/<name>.json. UI preferences (theme, notification style, window and button
-- positions) are not part of a profile, and neither are flags that start with "sxh_" (the library's own panels).
local PROFILE_FOLDER = FOLDER_NAME .. "/profiles"

local function deepCopy(value)
    if type(value) ~= "table" then
        return value
    end
    local copy = {}
    for key, inner in pairs(value) do
        copy[key] = deepCopy(inner)
    end
    return copy
end

-- Letters, digits, spaces, "_" and "-" only; nil when nothing is left
local function cleanName(name, limit)
    if type(name) ~= "string" then
        return nil
    end
    name = string.gsub(name, "[^%w _%-]", "")
    name = string.sub(string.match(name, "^%s*(.-)%s*$"), 1, limit)
    if name == "" then
        return nil
    end
    return name
end

local function profilePath(name)
    return PROFILE_FOLDER .. "/" .. name .. ".json"
end

local function profileSnapshot()
    local flags = {}
    for flag, value in pairs(Library._config._flags) do
        if string.sub(tostring(flag), 1, 4) ~= "sxh_" then
            flags[flag] = deepCopy(value)
        end
    end
    return {
        Version = 1,
        Flags = flags,
        Keybinds = deepCopy(Library._config._keybinds),
        ModuleSettings = deepCopy(Library._config._library.module_settings or {}),
    }
end

local function writeProfile(name, data)
    if not (writefile and makefolder and isfolder) then
        return false
    end
    local ok, result = pcall(function()
        if not isfolder(PROFILE_FOLDER) then
            makefolder(PROFILE_FOLDER)
        end
        writefile(profilePath(name), HttpService:JSONEncode(data or profileSnapshot()))
    end)
    if not ok then
        warn("[Sora x Hikaru] could not write the profile:", result)
    end
    return ok
end

local function decodeProfile(text)
    local ok, data = pcall(function()
        return HttpService:JSONDecode(text)
    end)
    if ok and type(data) == "table" and type(data.Flags) == "table" then
        return data
    end
    return nil
end

-- Keeps the same table (scripts may hold a reference to Library._config._flags)
local function replaceContents(target, source, keepInternal)
    for key in pairs(target) do
        if not (keepInternal and string.sub(tostring(key), 1, 4) == "sxh_") then
            target[key] = nil
        end
    end
    for key, value in pairs(source) do
        target[key] = value
    end
end

-- With auto save on, every saved change also goes to the active profile
Library._active_profile = Library._config._library.profile
Library._profile_hook = function()
    local name = Library._active_profile
    if name and not Library._applying and Library._config._library.profile_autosave then
        writeProfile(name)
    end
end

function Library.GetProfiles()
    local names = {}
    if listfiles and isfolder and isfolder(PROFILE_FOLDER) then
        for _, path in ipairs(listfiles(PROFILE_FOLDER)) do
            local name = string.match(path, "([^/\\]+)%.json$")
            if name then
                table.insert(names, name)
            end
        end
    end
    table.sort(names, function(a, b)
        return string.lower(a) < string.lower(b)
    end)
    return names
end

function Library.GetActiveProfile()
    return Library._active_profile
end

function Library.GetProfileAutoSave()
    return Library._config._library.profile_autosave == true
end

function Library.SetProfileAutoSave(state)
    Library._config._library.profile_autosave = state == true
    Config:save(game.GameId, Library._config)
end

-- Library.SaveProfile("Legit") saves the current values under that name and makes it the active profile.
-- Without a name the active profile is saved again. Returns true when it was saved.
function Library.SaveProfile(name)
    name = cleanName(name, 32) or Library._active_profile
    if not name then
        Library.Notify.Error("Profile", "Type a name for the profile", 3)
        return false
    end
    if not writeProfile(name) then
        Library.Notify.Error("Profile", "Could not write the profile file", 3)
        return false
    end

    Library._active_profile = name
    Library._config._library.profile = name
    Config:save(game.GameId, Library._config)
    Library.Notify.Success("Profile", 'Saved "' .. name .. '"', 3)
    return true
end

-- Re-applies every saved value to the controls that exist: the controls first, then the module toggles.
-- Notifications of modules are not shown for the switches this causes.
function Library.ApplyConfig()
    Library._applying = true
    for _, modulePass in ipairs({ false, true }) do
        for _, entry in ipairs(table.clone(Library._controls)) do
            if entry.module == modulePass then
                local ok, result = pcall(entry.apply)
                if not ok then
                    warn("[Sora x Hikaru] could not apply a saved value:", result)
                end
            end
        end
    end
    Library._applying = false
end

-- Library.LoadProfile("Legit") puts the saved values into the window that is already built. Returns true when loaded.
function Library.LoadProfile(name)
    name = cleanName(name, 32)
    if not name or not (isfile and isfile(profilePath(name))) then
        Library.Notify.Error("Profile", "There is no profile with that name", 3)
        return false
    end

    local data = decodeProfile(readfile(profilePath(name)))
    if not data then
        Library.Notify.Error("Profile", '"' .. name .. '" is not a valid profile file', 3)
        return false
    end

    replaceContents(Library._config._flags, data.Flags, true)
    replaceContents(Library._config._keybinds, type(data.Keybinds) == "table" and data.Keybinds or {}, false)
    Library._config._library.module_settings = type(data.ModuleSettings) == "table" and data.ModuleSettings or {}
    Library._active_profile = name
    Library._config._library.profile = name

    Library.ApplyConfig()
    Config:save(game.GameId, Library._config)
    Library.Notify.Success("Profile", 'Loaded "' .. name .. '"', 3)
    return true
end

function Library.DeleteProfile(name)
    name = cleanName(name, 32)
    if not name or not (isfile and delfile and isfile(profilePath(name))) then
        Library.Notify.Error("Profile", "There is no profile with that name", 3)
        return false
    end

    delfile(profilePath(name))
    if Library._active_profile == name then
        Library._active_profile = nil
        Library._config._library.profile = nil
        Config:save(game.GameId, Library._config)
    end
    Library.Notify.Warn("Profile", 'Deleted "' .. name .. '"', 3)
    return true
end

-- The profile as a text code, copied to the clipboard: the saved file of `name`, or the current values without a name
function Library.ExportProfile(name)
    local code
    name = cleanName(name, 32)
    if name and isfile and isfile(profilePath(name)) then
        code = readfile(profilePath(name))
    else
        code = HttpService:JSONEncode(profileSnapshot())
    end

    if setclipboard then
        setclipboard(code)
        Library.Notify.Success("Profile", "Profile code copied", 3)
    else
        Library.Notify.Info("Profile", "This executor cannot copy: the code is returned", 3)
    end
    return code
end

-- Saves a profile code under `name` (it is not applied: use LoadProfile). Returns true when it was imported.
function Library.ImportProfile(name, code)
    name = cleanName(name, 32)
    local data = type(code) == "string" and decodeProfile(code) or nil
    if not name then
        Library.Notify.Error("Profile", "Type a name for the imported profile", 3)
        return false
    end
    if not data then
        Library.Notify.Error("Profile", "That is not a valid profile code", 3)
        return false
    end
    if not writeProfile(name, data) then
        Library.Notify.Error("Profile", "Could not write the profile file", 3)
        return false
    end
    Library.Notify.Success("Profile", 'Imported "' .. name .. '"', 3)
    return true
end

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

-- Watermark: an icon in a screen corner. Options: GG.WatermarkIcon / Size / Position / Offset /
-- Transparency / Color / Text, or Library.SetWatermarkOptions({ ... }) at any time.
local WATERMARK_CORNERS = {
    TopLeft = { anchor = Vector2.new(0, 0), x = 1, y = 1 },
    TopRight = { anchor = Vector2.new(1, 0), x = -1, y = 1 },
    BottomLeft = { anchor = Vector2.new(0, 1), x = 1, y = -1 },
    BottomRight = { anchor = Vector2.new(1, 1), x = -1, y = -1 },
}

local function getGuiParent()
    local ok, ui = pcall(function() return gethui and gethui() end)
    return (ok and ui) or CoreGui
end

function Library.DestroyWatermark()
    if Library._wm_connection then
        Library._wm_connection:Disconnect()
        Library._wm_connection = nil
    end
    if getgenv().SxH_Watermark then
        pcall(function() getgenv().SxH_Watermark:Destroy() end)
        getgenv().SxH_Watermark = nil
    end
end

function Library.CreateWatermark()
    Library.DestroyWatermark()

    local size = math.clamp(tonumber(GG.WatermarkSize) or 40, 12, 256)
    local corner = WATERMARK_CORNERS[GG.WatermarkPosition] or WATERMARK_CORNERS.TopLeft
    local offset = typeof(GG.WatermarkOffset) == "Vector2" and GG.WatermarkOffset or Vector2.new(12, 12)
    local tint = typeof(GG.WatermarkColor) == "Color3" and GG.WatermarkColor or nil

    local gui = mk("ScreenGui", {
        Name = "SxH_Watermark",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 50,
    }, getGuiParent())

    local holder = mk("Frame", {
        Name = "Holder",
        AnchorPoint = corner.anchor,
        Position = UDim2.new(corner.anchor.X, offset.X * corner.x, corner.anchor.Y, offset.Y * corner.y),
        Size = UDim2.fromOffset(0, size),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
    }, gui)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = corner.x == 1 and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, holder)

    local icon = mk("ImageLabel", {
        Name = "WatermarkIcon",
        Size = UDim2.fromOffset(size, size),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        ImageTransparency = math.clamp(tonumber(GG.WatermarkTransparency) or 0, 0, 1),
        LayoutOrder = 1,
    }, holder)
    if not applyIcon(icon, GG.WatermarkIcon, tint) then
        icon.Visible = false
    end

    local text = tostring(GG.WatermarkText or "")
    if text ~= "" then
        local label = mk("TextLabel", {
            Name = "WatermarkText",
            Size = UDim2.fromOffset(0, size),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = tint or CurrentTheme.TextPrimary,
            TextStrokeTransparency = 0.6,
            Text = text,
            LayoutOrder = 2,
        }, holder)

        -- "{fps}" in the text is replaced by the current frame rate
        if string.find(text, "{fps}", 1, true) then
            label.Text = (string.gsub(text, "{fps}", "--"))
            local frames, last = 0, os.clock()
            Library._wm_connection = RunService.RenderStepped:Connect(function()
                frames += 1
                local now = os.clock()
                if now - last >= 1 then
                    label.Text = (string.gsub(text, "{fps}", tostring(frames)))
                    frames, last = 0, now
                end
            end)
        end
    end

    getgenv().SxH_Watermark = gui
    return gui
end

-- Change watermark options at runtime: { Icon, Size, Position, Offset, Transparency, Color, Text }
function Library.SetWatermarkOptions(options)
    local keys = {
        Icon = "WatermarkIcon",
        Size = "WatermarkSize",
        Position = "WatermarkPosition",
        Offset = "WatermarkOffset",
        Transparency = "WatermarkTransparency",
        Color = "WatermarkColor",
        Text = "WatermarkText",
    }
    for key, ggKey in pairs(keys) do
        if options and options[key] ~= nil then
            GG[ggKey] = options[key]
        end
    end

    if Library._watermark_on then
        Library.CreateWatermark()
    end
    if Library._refresh_pill_icon then
        Library._refresh_pill_icon()
    end
end

function Library.SetWatermarkIcon(icon)
    Library.SetWatermarkOptions({ Icon = icon })
end

-- Turn the watermark on / off (also updates the "Show watermark" pill and saves the choice)
function Library.SetWatermark(state, silent)
    Library._watermark_on = state and true or false

    if Library._watermark_on then
        Library.CreateWatermark()
    else
        Library.DestroyWatermark()
    end

    if Library._paint_watermark_pill then
        Library._paint_watermark_pill(Library._watermark_on)
    end

    if not silent then
        Library._config._library.watermark = Library._watermark_on
        Config:save(game.GameId, Library._config)
    end
end


function Library.new()
    local self = setmetatable({
        _loaded = false,
        _tab = 0,
    }, Library)
    
    self:create_ui()

    return self
end

-- Dark text on light accents, white text on dark accents
local function contrastText(color)
    local brightness = color.R * 0.299 + color.G * 0.587 + color.B * 0.114
    return brightness > 0.6 and Color3.fromRGB(12, 13, 15) or Color3.fromRGB(255, 255, 255)
end

-- Floating cards ---------------------------------------------------------
-- A small draggable card with a title and one big button (the idea of b/button.lua). Its position is saved in the
-- config file. Used by the "Show Button" setting of a module.
-- It lives in its own ScreenGui, so it stays visible while the window is collapsed.
local function getFloatingGui()
    if Library._floating_gui and Library._floating_gui.Parent then
        return Library._floating_gui
    end
    Library._floating_gui = mk('ScreenGui', {
        Name = GUI_NAME .. '_Floating',
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 450,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, getGuiParent())
    return Library._floating_gui
end

-- options: { flag, title, onClick }. Returns { frame, button, connections }.
-- To remove it: disconnect every connection and destroy the frame.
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

    local frame = mk('Frame', {
        Name = 'FloatingButton',
        Active = true,
        Size = UDim2.fromOffset(150, 85),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
    }, getFloatingGui())
    mk('UICorner', { CornerRadius = UDim.new(0, 10) }, frame)
    mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)

    local saved = positions[options.flag]
    if type(saved) == 'table' and saved.XS and saved.XO and saved.YS and saved.YO then
        -- keep a saved position on screen
        local x = math.clamp(saved.XS * screen.X + saved.XO, 0, math.max(screen.X - 150, 0))
        local y = math.clamp(saved.YS * screen.Y + saved.YO, 0, math.max(screen.Y - 85, 0))
        frame.Position = UDim2.fromOffset(x, y)
    else
        frame.Position = UDim2.new(0.5, -75 + (index - 1) * 12, 0.75, (index - 1) * 95)
    end

    mk('TextLabel', {
        Name = 'FloatingTitle',
        Position = UDim2.fromOffset(10, 8),
        Size = UDim2.new(1, -20, 0, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = CurrentTheme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = options.title or 'Toggle',
    }, frame)
    local button = mk('TextButton', {
        Name = 'FloatingToggle',
        AutoButtonColor = false,
        Position = UDim2.fromOffset(10, 32),
        Size = UDim2.new(1, -20, 0, 40),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        Text = '',
    }, frame)
    mk('UICorner', { CornerRadius = UDim.new(0, 8) }, button)

    local connections = {}
    table.insert(connections, button.MouseButton1Click:Connect(options.onClick))

    -- Drag by the card; the position is saved when the drag ends
    local dragStart, startPosition = nil, nil
    local function isPress(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end
    table.insert(connections, frame.InputBegan:Connect(function(input)
        if isPress(input) then
            dragStart = input.Position
            startPosition = frame.Position
        end
    end))
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if dragStart and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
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

    return { frame = frame, button = button, connections = connections }
end

-- Array list (GG.ArrayList = true): the enabled modules, listed in a corner of the screen, longest name first.
-- It lives in its own ScreenGui. Without the config nothing is created and the functions below do nothing.
--   Library.SetArrayList(true / false)   show or hide it (the choice is saved)
--   Library.SetArrayListPosition("TopRight" | "TopLeft" | "BottomLeft" | "BottomRight")   (saved)
local ARRAY_CORNERS = {
    TopLeft = { anchor = Vector2.new(0, 0), x = 1, y = 1 },
    TopRight = { anchor = Vector2.new(1, 0), x = -1, y = 1 },
    BottomLeft = { anchor = Vector2.new(0, 1), x = 1, y = -1 },
    BottomRight = { anchor = Vector2.new(1, 1), x = -1, y = -1 },
}

local arrayGui = nil
local arrayHolder = nil
local arrayLayout = nil
local arrayEntries = {}  -- [key] = { item, label, bar }
local arrayThemeHook = nil

local function arrayPosition()
    local saved = Library._config._library.arraylist_position
    if ARRAY_CORNERS[saved] then
        return saved
    end
    return ARRAY_CORNERS[GG.ArrayListPosition] and GG.ArrayListPosition or "TopRight"
end

local function arrayVisible()
    return Library._config._library.arraylist_visible ~= false
end

-- Titles can contain rich text tags
local function plainTitle(text)
    return (string.gsub(tostring(text), "<[^>]+>", ""))
end

local function placeArrayEntry(entry, corner)
    local onRight = corner.x == -1
    entry.label.TextXAlignment = onRight and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
    entry.bar.AnchorPoint = Vector2.new(onRight and 1 or 0, 0)
    entry.bar.Position = UDim2.fromScale(onRight and 1 or 0, 0)
end

local function placeArrayList()
    local corner = ARRAY_CORNERS[arrayPosition()]
    arrayHolder.AnchorPoint = corner.anchor
    arrayHolder.Position = UDim2.new(corner.anchor.X, 10 * corner.x, corner.anchor.Y, 10 * corner.y)
    arrayLayout.HorizontalAlignment = corner.x == -1 and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left
    for _, entry in pairs(arrayEntries) do
        placeArrayEntry(entry, corner)
    end
end

local function buildArrayList()
    if arrayGui and arrayGui.Parent then
        return
    end

    arrayGui = mk("ScreenGui", {
        Name = GUI_NAME .. "_ArrayList",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 40,
        Enabled = arrayVisible(),
    }, getGuiParent())
    arrayHolder = mk("Frame", {
        Name = "Holder",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(240, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, arrayGui)
    arrayLayout = mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, arrayHolder)
    placeArrayList()

    arrayThemeHook = function()
        for _, entry in pairs(arrayEntries) do
            entry.item.BackgroundColor3 = CurrentTheme.Card
            entry.label.TextColor3 = CurrentTheme.TextPrimary
            entry.bar.BackgroundColor3 = CurrentTheme.Accent
        end
    end
    table.insert(Library._theme_hooks, arrayThemeHook)
end

-- Called by the modules when they switch on or off (and when they are removed)
function Library._arraylist_set(key, title, active)
    if not GG.ArrayList then
        return
    end

    if active then
        if arrayEntries[key] then
            return
        end
        buildArrayList()

        local text = plainTitle(title)
        local width = math.floor(TextService:GetTextSize(text, 12, Enum.Font.GothamSemibold, Vector2.new(400, 20)).X) + 18
        local item = mk("Frame", {
            Name = "ArrayItem",
            Size = UDim2.fromOffset(width, 20),
            BackgroundColor3 = CurrentTheme.Card,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = -width, -- the longest name first
        }, arrayHolder)
        mk("UICorner", { CornerRadius = UDim.new(0, 4) }, item)
        local bar = mk("Frame", {
            Name = "ArrayBar",
            Size = UDim2.new(0, 2, 1, 0),
            BackgroundColor3 = CurrentTheme.Accent,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, item)
        local label = mk("TextLabel", {
            Name = "ArrayLabel",
            Position = UDim2.fromOffset(8, 0),
            Size = UDim2.new(1, -16, 1, 0),
            BackgroundTransparency = 1,
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
            TextSize = 12,
            TextColor3 = CurrentTheme.TextPrimary,
            TextTransparency = 1,
            Text = text,
        }, item)

        local entry = { item = item, label = label, bar = bar }
        arrayEntries[key] = entry
        placeArrayEntry(entry, ARRAY_CORNERS[arrayPosition()])

        local info = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        TweenService:Create(item, info, { BackgroundTransparency = 0.35 }):Play()
        TweenService:Create(bar, info, { BackgroundTransparency = 0 }):Play()
        TweenService:Create(label, info, { TextTransparency = 0 }):Play()
    else
        local entry = arrayEntries[key]
        if not entry then
            return
        end
        arrayEntries[key] = nil

        local info = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        TweenService:Create(entry.item, info, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(entry.bar, info, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(entry.label, info, { TextTransparency = 1 }):Play()
        task.delay(0.25, function()
            entry.item:Destroy()
        end)
    end
end

function Library.SetArrayList(state)
    if not GG.ArrayList then
        warn("[Sora x Hikaru] set GG.ArrayList = true to use the array list")
        return false
    end
    Library._config._library.arraylist_visible = state and true or false
    Config:save(game.GameId, Library._config)
    buildArrayList()
    arrayGui.Enabled = state and true or false
    return true
end

function Library.GetArrayList()
    return GG.ArrayList == true and arrayVisible()
end

function Library.SetArrayListPosition(position)
    if not GG.ArrayList then
        warn("[Sora x Hikaru] set GG.ArrayList = true to use the array list")
        return false
    end
    if not ARRAY_CORNERS[position] then
        warn("[Sora x Hikaru] unknown array list position: " .. tostring(position))
        return false
    end
    Library._config._library.arraylist_position = position
    Config:save(game.GameId, Library._config)
    buildArrayList()
    placeArrayList()
    return true
end

-- Window destroyed: remove the list
function Library.DestroyArrayList()
    if arrayThemeHook then
        local position = table.find(Library._theme_hooks, arrayThemeHook)
        if position then
            table.remove(Library._theme_hooks, position)
        end
        arrayThemeHook = nil
    end
    if arrayGui then
        arrayGui:Destroy()
        arrayGui, arrayHolder, arrayLayout = nil, nil, nil
    end
    table.clear(arrayEntries)
end

-- Commands (GG.CommandPalette = true): things the command palette (Ctrl + K) can run besides jumping to a feature.
--   Library.AddCommand({ Name = "Reload profile", Description = "Loads the active profile", Keywords = "load", Callback = function() end })
--   Library.RemoveCommand("Reload profile")
-- The palette also offers built-in commands (go to a tab, change theme, notification style, load a profile...).
local extraCommands = {}

function Library.AddCommand(definition)
    if type(definition) ~= "table" or type(definition.Name) ~= "string" or definition.Name == "" or type(definition.Callback) ~= "function" then
        warn("[Sora x Hikaru] AddCommand needs a table with a Name and a Callback function")
        return false
    end
    for index, command in ipairs(extraCommands) do
        if command.Name == definition.Name then
            table.remove(extraCommands, index)
            break
        end
    end
    table.insert(extraCommands, {
        Name = definition.Name,
        Description = definition.Description or "",
        Keywords = definition.Keywords or "",
        Callback = definition.Callback,
    })
    return true
end

function Library.RemoveCommand(name)
    for index, command in ipairs(extraCommands) do
        if command.Name == name then
            table.remove(extraCommands, index)
            return true
        end
    end
    return false
end

function Library._get_extra_commands()
    return table.clone(extraCommands)
end

-- Every word of the query must appear in the name, description or keywords. Names that equal or start with the
-- query come first, then names that contain it; ties keep their order. Returns a new list, best first.
function Library._rank_commands(list, query)
    local terms = {}
    for term in string.gmatch(string.lower(query or ""), "%S+") do
        table.insert(terms, term)
    end

    local scored = {}
    for order, command in ipairs(list) do
        local name = string.lower(command.Name)
        local haystack = name .. " " .. string.lower(command.Description or "") .. " " .. string.lower(command.Keywords or "")

        local matches = true
        for _, term in ipairs(terms) do
            if not string.find(haystack, term, 1, true) then
                matches = false
                break
            end
        end

        if matches then
            local score = 1
            local first = terms[1]
            if first then
                if name == string.lower(query) then
                    score = 5
                elseif string.sub(name, 1, #first) == first then
                    score = 4
                elseif string.find(name, first, 1, true) then
                    score = 2
                end
            end
            table.insert(scored, { command = command, score = score, order = order })
        end
    end

    table.sort(scored, function(left, right)
        if left.score ~= right.score then
            return left.score > right.score
        end
        return left.order < right.order
    end)

    local result = {}
    for index, item in ipairs(scored) do
        result[index] = item.command
    end
    return result
end

-- The palette is replaced when the window is built with GG.CommandPalette = true
function Library.OpenCommandPalette()
    warn("[Sora x Hikaru] set GG.CommandPalette = true to use the command palette")
end

function Library.CloseCommandPalette() end

-- The key that opens and closes the window, and the line of the info card.
-- GG.ToggleKey: a KeyCode, its name ("RightShift") or a list of them ({ Enum.KeyCode.Insert, Enum.KeyCode.RightShift }, any
-- of them works). With GG.ToggleKeyRebind (on unless you set it to false) you click the key in the sidebar and press another
-- one; the choice is saved. Library.SetToggleKey does the same from code.

-- A KeyCode, its name, or a list of them -> a list of KeyCodes. nil when there is no key in it.
local function normalizeToggleKeys(value)
    local keys = {}
    local function add(item)
        local key = item
        if type(item) == "string" then
            local ok, found = pcall(function()
                return Enum.KeyCode[item]
            end)
            key = ok and found or nil
        end
        if typeof(key) == "EnumItem" and key.EnumType == Enum.KeyCode and key ~= Enum.KeyCode.Unknown and not table.find(keys, key) then
            table.insert(keys, key)
        end
    end

    if type(value) == "table" and typeof(value) ~= "EnumItem" then
        for _, item in ipairs(value) do
            add(item)
        end
    else
        add(value)
    end
    return #keys > 0 and keys or nil
end

-- What the key shown in the sidebar says: the first key, and how many more work
local function toggleKeysLabel(keys)
    local label = keys[1].Name
    if #keys > 1 then
        label = label .. " +" .. (#keys - 1)
    end
    return label
end

-- "https://discord.gg/abc/" -> "discord.gg/abc" (what the info card shows for a link)
local function linkDisplayText(link)
    local text = string.gsub(tostring(link), "^https?://", "")
    text = string.gsub(text, "/$", "")
    return text
end

-- The saved choice wins when rebinding is allowed; otherwise (or without a saved one) GG.ToggleKey
local function loadToggleKeys()
    if GG.ToggleKeyRebind then
        local saved = normalizeToggleKeys(Library._config._library.toggle_key)
        if saved then
            return saved
        end
    end
    return normalizeToggleKeys(GG.ToggleKey) or { Enum.KeyCode.Insert }
end
Library._toggle_keys = loadToggleKeys()

function Library.GetToggleKey()
    return Library._toggle_keys[1]
end

function Library.GetToggleKeys()
    return table.clone(Library._toggle_keys)
end

function Library.IsToggleKey(keyCode)
    return table.find(Library._toggle_keys, keyCode) ~= nil
end

-- Library.SetToggleKey(Enum.KeyCode.RightShift), Library.SetToggleKey("RightShift") or a list of them.
-- Saves the choice. Returns false when there is no key in the value.
function Library.SetToggleKey(value)
    local keys = normalizeToggleKeys(value)
    if not keys then
        warn("[Sora x Hikaru] SetToggleKey needs a KeyCode, its name or a list of them")
        return false
    end
    Library._toggle_keys = keys

    local names = {}
    for index, key in ipairs(keys) do
        names[index] = key.Name
    end
    Library._config._library.toggle_key = #names == 1 and names[1] or names
    Config:save(game.GameId, Library._config)

    if Library._on_toggle_key then
        Library._on_toggle_key() -- the window shows the new key
    end
    return true
end

-- ESP drawing for the preview: a stand-in for the Drawing library (Square, Line, Text, Circle) that draws with Frames and
-- labels, and a stand-in for Highlight. It lets the preview run YOUR ESP: write the ESP once as
-- { Create(env), Update(object, target, settings), Remove(object) } and run it in the game with the real Drawing and in
-- the preview with this one (see Preview:SetESP). What you see in the preview is then what your code draws.
--
-- Supported: Drawing.new("Square" | "Line" | "Text" | "Circle") with Visible, Color, Transparency, ZIndex, Remove() and
--   Square: Position, Size, Thickness, Filled      Line: From, To, Thickness
--   Text: Text, Size, Center, Outline, OutlineColor, Position, Font, TextBounds (read only)
--   Circle: Position, Radius, Thickness, Filled
-- Triangle, Quad and Image are accepted and ignored. Drawing.Fonts is there too. Positions are in the units of the
-- preview (the same as target.Position).

-- A line as a thin rotated frame: where its middle is, how long it is, and its angle in degrees
local function lineGeometry(x1, y1, x2, y2)
    local dx, dy = x2 - x1, y2 - y1
    return (x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy), math.deg(math.atan2(dy, dx))
end

-- A rectangle given as fractions of the preview (left, top, right, bottom) -> the numbers an ESP needs, in the units of
-- the preview (width x height). Everything is plain numbers: { x, y } pairs for the points.
local function targetFromRect(left, top, right, bottom, width, height)
    local x, y = left * width, top * height
    local boxWidth, boxHeight = (right - left) * width, (bottom - top) * height
    return {
        Position = { x, y },
        Size = { boxWidth, boxHeight },
        Center = { x + boxWidth / 2, y + boxHeight / 2 },
        Top = { x + boxWidth / 2, y },
        Bottom = { x + boxWidth / 2, y + boxHeight },
        Origin = { width / 2, height }, -- where a tracer starts: the bottom center of the preview
    }
end

local DRAWING_FONTS = { [0] = Enum.Font.Gotham, [1] = Enum.Font.SourceSansBold, [2] = Enum.Font.Code, [3] = Enum.Font.RobotoMono }

-- layer: a Frame that fills the preview. Returns { Drawing, Flush, Destroy }.
-- Changes are collected and drawn once per Flush (the preview flushes after every Update).
local function createDrawingLayer(layer)
    local dirty = {}
    local all = {}
    local warned = {}

    local function newObject(class, defaults, instances, render)
        local state = table.clone(defaults)
        local alive = true
        local object = {}
        local function draw()
            render(state)
        end
        local function mark()
            dirty[object] = draw
        end

        setmetatable(object, {
            __index = function(_, key)
                if key == "Remove" or key == "Destroy" then
                    return function()
                        if alive then
                            alive = false
                            dirty[object] = nil
                            instances.Frame:Destroy()
                        end
                    end
                elseif key == "TextBounds" and class == "Text" then
                    return TextService:GetTextSize(tostring(state.Text), state.Size, DRAWING_FONTS[state.Font] or Enum.Font.Gotham, Vector2.new(1000, 200))
                elseif key == "ClassName" then
                    return class
                end
                return state[key]
            end,
            __newindex = function(_, key, value)
                state[key] = value
                if alive then
                    mark()
                end
            end,
        })
        all[object] = true
        mark()
        return object
    end

    local COMMON = { Visible = false, Color = Color3.new(1, 1, 1), Transparency = 1, ZIndex = 0 }
    local function defaults(extra)
        local result = table.clone(COMMON)
        for key, value in pairs(extra) do
            result[key] = value
        end
        return result
    end

    local factories = {}

    factories.Square = function()
        local frame = mk("Frame", { Name = "DrawingSquare", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false }, layer)
        local stroke = mk("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)
        return newObject("Square", defaults({ Position = Vector2.new(), Size = Vector2.new(), Thickness = 1, Filled = false }), { Frame = frame }, function(state)
            frame.Visible = state.Visible
            frame.ZIndex = 10 + state.ZIndex
            frame.Position = UDim2.fromOffset(state.Position.X, state.Position.Y)
            frame.Size = UDim2.fromOffset(state.Size.X, state.Size.Y)
            if state.Filled then
                frame.BackgroundColor3 = state.Color
                frame.BackgroundTransparency = 1 - state.Transparency
                stroke.Enabled = false
            else
                frame.BackgroundTransparency = 1
                stroke.Enabled = true
                stroke.Color = state.Color
                stroke.Thickness = state.Thickness
                stroke.Transparency = 1 - state.Transparency
            end
        end)
    end

    factories.Line = function()
        local frame = mk("Frame", {
            Name = "DrawingLine",
            AnchorPoint = Vector2.new(0.5, 0.5),
            BorderSizePixel = 0,
            Visible = false,
        }, layer)
        return newObject("Line", defaults({ From = Vector2.new(), To = Vector2.new(), Thickness = 1 }), { Frame = frame }, function(state)
            local middleX, middleY, length, angle = lineGeometry(state.From.X, state.From.Y, state.To.X, state.To.Y)
            frame.Visible = state.Visible
            frame.ZIndex = 10 + state.ZIndex
            frame.Position = UDim2.fromOffset(middleX, middleY)
            frame.Size = UDim2.fromOffset(length, state.Thickness)
            frame.Rotation = angle
            frame.BackgroundColor3 = state.Color
            frame.BackgroundTransparency = 1 - state.Transparency
        end)
    end

    factories.Text = function()
        local label = mk("TextLabel", {
            Name = "DrawingText",
            Size = UDim2.fromOffset(400, 20),
            BackgroundTransparency = 1,
            Visible = false,
        }, layer)
        return newObject("Text", defaults({ Text = "", Size = 13, Center = false, Outline = false, OutlineColor = Color3.new(0, 0, 0), Position = Vector2.new(), Font = 0 }), { Frame = label }, function(state)
            label.Visible = state.Visible
            label.ZIndex = 10 + state.ZIndex
            label.Text = tostring(state.Text)
            label.TextSize = state.Size
            label.Font = DRAWING_FONTS[state.Font] or Enum.Font.Gotham
            label.TextColor3 = state.Color
            label.TextTransparency = 1 - state.Transparency
            label.TextStrokeColor3 = state.OutlineColor
            label.TextStrokeTransparency = state.Outline and 0 or 1
            label.Size = UDim2.fromOffset(400, state.Size + 6)
            -- like Drawing: Position is the top left of the text, or the middle of its top when Center is on
            label.AnchorPoint = Vector2.new(state.Center and 0.5 or 0, 0)
            label.TextXAlignment = state.Center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
            label.Position = UDim2.fromOffset(state.Position.X, state.Position.Y)
        end)
    end

    factories.Circle = function()
        local frame = mk("Frame", {
            Name = "DrawingCircle",
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
        }, layer)
        mk("UICorner", { CornerRadius = UDim.new(1, 0) }, frame)
        local stroke = mk("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)
        return newObject("Circle", defaults({ Position = Vector2.new(), Radius = 0, Thickness = 1, Filled = false, NumSides = 0 }), { Frame = frame }, function(state)
            frame.Visible = state.Visible
            frame.ZIndex = 10 + state.ZIndex
            frame.Position = UDim2.fromOffset(state.Position.X, state.Position.Y)
            frame.Size = UDim2.fromOffset(state.Radius * 2, state.Radius * 2)
            if state.Filled then
                frame.BackgroundColor3 = state.Color
                frame.BackgroundTransparency = 1 - state.Transparency
                stroke.Enabled = false
            else
                frame.BackgroundTransparency = 1
                stroke.Enabled = true
                stroke.Color = state.Color
                stroke.Thickness = state.Thickness
                stroke.Transparency = 1 - state.Transparency
            end
        end)
    end

    local Drawing = { Fonts = { UI = 0, System = 1, Plex = 2, Monospace = 3 } }

    function Drawing.new(class)
        local factory = factories[class]
        if not factory then
            -- Triangle, Quad, Image: the script keeps working, nothing is drawn
            if not warned[class] then
                warned[class] = true
                warn("[Sora x Hikaru] the preview cannot draw a " .. tostring(class) .. ", it is ignored")
            end
            local inert = {}
            return setmetatable(inert, {
                __index = function(_, key)
                    if key == "Remove" or key == "Destroy" then
                        return function() end
                    end
                    return rawget(inert, "_" .. tostring(key))
                end,
                __newindex = function(_, key, value)
                    rawset(inert, "_" .. tostring(key), value)
                end,
            })
        end
        return factory()
    end

    local layerObject = { Drawing = Drawing }

    -- draws what changed since the last Flush
    function layerObject.Flush()
        local pending = dirty
        dirty = {}
        for _, draw in pairs(pending) do
            draw()
        end
    end

    function layerObject.Destroy()
        for _, child in ipairs(layer:GetChildren()) do
            child:Destroy()
        end
        table.clear(dirty)
        table.clear(all)
    end

    return layerObject
end

-- A stand-in for Instance.new("Highlight"): setting its properties changes the highlight of the preview.
-- apply(changes) receives the table of the properties that are set.
local function createHighlightShim(apply)
    local state = {
        Enabled = true,
        FillColor = Color3.fromRGB(255, 0, 0), FillTransparency = 0.5,
        OutlineColor = Color3.fromRGB(255, 255, 255), OutlineTransparency = 0,
    }
    local alive = true
    local shim = {}
    setmetatable(shim, {
        __index = function(_, key)
            if key == "Destroy" or key == "Remove" then
                return function()
                    alive = false
                    state.Enabled = false
                    apply(state)
                end
            end
            return state[key]
        end,
        __newindex = function(_, key, value)
            state[key] = value
            if alive and (key == "Enabled" or key == "FillColor" or key == "FillTransparency" or key == "OutlineColor" or key == "OutlineTransparency") then
                apply(state)
            end
        end,
    })
    return shim
end

-- Avatar preview: a box in a module that shows YOUR avatar with the effects of an ESP, so you see what the values you
-- set will look like: highlight (fill and outline), box, name and health bar. It is made with Module:create_preview.
--
-- Highlight instances do not render inside a ViewportFrame, so the highlight is drawn another way: a see-through copy of
-- the avatar (the fill) and eight copies pushed a little to every side behind it (the outline).
--
-- The preview can follow your controls by itself: Bind tells it which flags to read (see Module:create_preview).
local PREVIEW_FILL = Color3.fromRGB(255, 0, 0)
local PREVIEW_WHITE = Color3.fromRGB(255, 255, 255)
local PREVIEW_FOV = 35

-- true when the object and every object above it are visible (a hidden tab or a closed window makes it false)
local function isGuiShown(object)
    while object do
        if object:IsA("ScreenGui") then
            return object.Enabled
        elseif object:IsA("GuiObject") and not object.Visible then
            return false
        end
        object = object.Parent
    end
    return false
end

-- "Full" or "Corner" (any capitalization); nil for anything else
local function normalizeBoxStyle(value)
    local text = string.lower(tostring(value))
    if text == "full" then
        return "Full"
    elseif text == "corner" or text == "corners" then
        return "Corner"
    end
    return nil
end

-- "R6", "r6" or 6 -> "R6"; "R15", "r15" or 15 -> "R15"; anything else -> nil ("Auto" is handled by the caller)
local function normalizeRig(value)
    local text = string.upper(tostring(value))
    if text == "R6" or text == "6" then
        return "R6"
    elseif text == "R15" or text == "15" then
        return "R15"
    end
    return nil
end

-- A number bound to a flag: "flag" (the value is used as it is, 0 to 1) or { Flag = "flag", Max = 100 } (divided by Max)
local function readBoundNumber(spec, flags)
    local flag, max = spec, 1
    if type(spec) == "table" then
        flag, max = spec.Flag, tonumber(spec.Max) or 1
    end
    local value = flags[flag]
    if type(value) ~= "number" or max == 0 then
        return nil
    end
    return math.clamp(value / max, 0, 1)
end

-- A color picker flag is saved as { R, G, B, A }. Returns the color and its alpha (nil without an alpha bar)
local function readBoundColor(flag, flags)
    local value = flags[flag]
    if type(value) == "table" and type(value.R) == "number" and type(value.G) == "number" and type(value.B) == "number" then
        return Color3.new(value.R, value.G, value.B), type(value.A) == "number" and value.A or nil
    end
    return nil
end

-- What the preview shows for the bound flags. Whatever is not bound, or has no value yet, keeps its default.
-- A color with an alpha sets the transparency of the highlight too (unless a transparency flag is bound).
local function resolvePreviewState(bindings, flags)
    local state = {
        Highlight = { Enabled = false, FillColor = PREVIEW_FILL, FillTransparency = 0.5, OutlineColor = PREVIEW_WHITE, OutlineTransparency = 0 },
        Box = { Enabled = false, Color = PREVIEW_WHITE, Style = "Full", FillColor = nil, FillTransparency = 1 },
        Name = { Enabled = false, Color = PREVIEW_WHITE, Text = nil },
        Health = { Enabled = false, Value = 1, ShowValue = true },
    }

    local function toggle(key, target)
        if bindings[key] then
            target.Enabled = flags[bindings[key]] == true
        end
    end

    local function paint(colorKey, transparencyKey, target, colorField, transparencyField)
        if bindings[colorKey] then
            local color, alpha = readBoundColor(bindings[colorKey], flags)
            if color then
                target[colorField] = color
                if alpha and transparencyField then
                    target[transparencyField] = 1 - alpha
                end
            end
        end
        if transparencyKey and bindings[transparencyKey] then
            local value = readBoundNumber(bindings[transparencyKey], flags)
            if value then
                target[transparencyField] = value
            end
        end
    end

    toggle("Highlight", state.Highlight)
    paint("HighlightFill", "HighlightFillTransparency", state.Highlight, "FillColor", "FillTransparency")
    paint("HighlightOutline", "HighlightOutlineTransparency", state.Highlight, "OutlineColor", "OutlineTransparency")

    toggle("Box", state.Box)
    paint("BoxColor", nil, state.Box, "Color", nil)
    if bindings.BoxStyle then
        local style = normalizeBoxStyle(flags[bindings.BoxStyle])
        if style then
            state.Box.Style = style
        end
    end
    paint("BoxFill", "BoxFillTransparency", state.Box, "FillColor", "FillTransparency")
    -- a fill color without an alpha bar and without a transparency flag is shown a little see through
    if bindings.BoxFill and not bindings.BoxFillTransparency and state.Box.FillColor then
        local saved = flags[bindings.BoxFill]
        if type(saved) == "table" and saved.A == nil then
            state.Box.FillTransparency = 0.8
        end
    end

    toggle("Name", state.Name)
    paint("NameColor", nil, state.Name, "Color", nil)

    toggle("Health", state.Health)
    if bindings.HealthText then
        state.Health.ShowValue = flags[bindings.HealthText] == true
    end
    if bindings.HealthValue then
        local value = readBoundNumber(bindings.HealthValue, flags)
        if value then
            state.Health.Value = value
        end
    end

    return state
end

-- One string for a state: two states with the same string look the same
local function previewSignature(state)
    local function color(value)
        return string.format("%.3f,%.3f,%.3f", value.R, value.G, value.B)
    end
    local h, b, n, v = state.Highlight, state.Box, state.Name, state.Health
    return table.concat({
        tostring(h.Enabled), color(h.FillColor), string.format("%.3f", h.FillTransparency), color(h.OutlineColor), string.format("%.3f", h.OutlineTransparency),
        tostring(b.Enabled), color(b.Color), b.Style, color(b.FillColor or b.Color), string.format("%.3f", b.FillTransparency),
        tostring(n.Enabled), color(n.Color), tostring(n.Text or ""),
        tostring(v.Enabled), string.format("%.3f", v.Value), tostring(v.ShowValue),
    }, "|")
end

-- A point in camera space (x right, y up, z negative in front of the camera) -> its place in the viewport as
-- fractions (0, 0 is the top left corner). nil when the point is behind the camera.
local function projectCameraSpace(x, y, z, fov, aspect)
    local depth = -z
    if depth <= 0.001 then
        return nil
    end
    local tangent = math.tan(math.rad(fov) / 2)
    return 0.5 + (x / depth) / (tangent * aspect) / 2, 0.5 - (y / depth) / tangent / 2
end

-- The rig and the skin -------------------------------------------------------------------------
-- The preview does not wait for the engine to dress a character (inside a ViewportFrame nothing is simulated, so the
-- accessories are never welded and end up far from the body). It builds a plain rig itself and puts your skin on it:
--   rig:  R6 is built here part by part; R15 is a plain rig from the engine
--   skin: the body colors, the clothes (shirt, pants, T-shirt), the face and the accessories of the character you play
--         (or, when there is none, the colors and clothes of your account's avatar)
-- Accessories are placed with their attachments, the way the game does it.
local R6_PARTS = {
    { Name = "HumanoidRootPart", Size = Vector3.new(2, 2, 1), Position = Vector3.new(0, 3, 0) },
    { Name = "Torso", Size = Vector3.new(2, 2, 1), Position = Vector3.new(0, 3, 0) },
    { Name = "Head", Size = Vector3.new(2, 1, 1), Position = Vector3.new(0, 4.5, 0) },
    { Name = "Left Arm", Size = Vector3.new(1, 2, 1), Position = Vector3.new(-1.5, 3, 0) },
    { Name = "Right Arm", Size = Vector3.new(1, 2, 1), Position = Vector3.new(1.5, 3, 0) },
    { Name = "Left Leg", Size = Vector3.new(1, 2, 1), Position = Vector3.new(-0.5, 1, 0) },
    { Name = "Right Leg", Size = Vector3.new(1, 2, 1), Position = Vector3.new(0.5, 1, 0) },
}

local R6_ATTACHMENTS = {
    Head = {
        HatAttachment = Vector3.new(0, 0.6, 0), HairAttachment = Vector3.new(0, 0.6, 0),
        FaceFrontAttachment = Vector3.new(0, 0, -0.6), FaceCenterAttachment = Vector3.new(0, 0, 0),
    },
    Torso = {
        NeckAttachment = Vector3.new(0, 1, 0), BodyFrontAttachment = Vector3.new(0, 0, -0.5), BodyBackAttachment = Vector3.new(0, 0, 0.5),
        LeftCollarAttachment = Vector3.new(-1, 1, 0), RightCollarAttachment = Vector3.new(1, 1, 0),
        WaistFrontAttachment = Vector3.new(0, -1, -0.5), WaistBackAttachment = Vector3.new(0, -1, 0.5), WaistCenterAttachment = Vector3.new(0, -1, 0),
    },
    ["Left Arm"] = { LeftShoulderAttachment = Vector3.new(0, 1, 0) },
    ["Right Arm"] = { RightShoulderAttachment = Vector3.new(0, 1, 0) },
    ["Left Leg"] = { LeftFootAttachment = Vector3.new(0, -1, 0) },
    ["Right Leg"] = { RightFootAttachment = Vector3.new(0, -1, 0) },
}

-- Which body parts take which color of a BodyColors (R6 names first, then R15)
local BODY_COLOR_PARTS = {
    HeadColor3 = { "Head" },
    TorsoColor3 = { "Torso", "UpperTorso", "LowerTorso" },
    LeftArmColor3 = { "Left Arm", "LeftUpperArm", "LeftLowerArm", "LeftHand" },
    RightArmColor3 = { "Right Arm", "RightUpperArm", "RightLowerArm", "RightHand" },
    LeftLegColor3 = { "Left Leg", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
    RightLegColor3 = { "Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot" },
}

local PLAIN_SKIN_COLOR = Color3.fromRGB(245, 205, 48)

-- A rig with the shape of an R6 character, nothing on it. It has a Humanoid (the clothes need one to show).
local function buildFakeR6()
    local model = Instance.new("Model")
    model.Name = "FakeR6"

    for _, definition in ipairs(R6_PARTS) do
        local part = Instance.new("Part")
        part.Name = definition.Name
        part.Size = definition.Size
        part.CFrame = CFrame.new(definition.Position)
        part.Color = PLAIN_SKIN_COLOR
        part.Material = Enum.Material.Plastic
        part.TopSurface = Enum.SurfaceType.Smooth
        part.BottomSurface = Enum.SurfaceType.Smooth
        part.Anchored = true
        if definition.Name == "HumanoidRootPart" then
            part.Transparency = 1
        end

        for attachmentName, position in pairs(R6_ATTACHMENTS[definition.Name] or {}) do
            local attachment = Instance.new("Attachment")
            attachment.Name = attachmentName
            attachment.Position = position
            attachment.Parent = part
        end
        part.Parent = model
    end

    -- the classic rounded head and the default face
    local head = model.Head
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Head
    mesh.Scale = Vector3.new(1.25, 1.25, 1.25)
    mesh.Parent = head
    local face = Instance.new("Decal")
    face.Name = "face"
    face.Face = Enum.NormalId.Front
    face.Texture = "rbxasset://textures/face.png"
    face.Parent = head

    local humanoid = Instance.new("Humanoid")
    humanoid.RigType = Enum.HumanoidRigType.R6
    humanoid.Parent = model
    model.PrimaryPart = model.Torso
    return model
end

-- A plain rig from the engine: an empty description gives the rig and its attachments, without accessories
local function buildEngineRig(rig)
    local ok, model = pcall(function()
        return Players:CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), rig == "R6" and Enum.HumanoidRigType.R6 or Enum.HumanoidRigType.R15)
    end)
    if ok and typeof(model) == "Instance" then
        return model
    end
    return nil
end

-- What to put on a rig: { colors = { HeadColor3 = Color3, ... }, clothing = { Shirt, Pants, ShirtGraphic }, face = Decal?, accessories = { Accessory } }
local function emptySkin()
    return { colors = {}, clothing = {}, accessories = {}, face = nil }
end

-- Takes the skin from a character that exists in the game. Layered clothing is left out (it needs the engine to deform it).
local function skinFromCharacter(character)
    local skin = emptySkin()
    local bodyColors = character:FindFirstChildOfClass("BodyColors")
    if bodyColors then
        for property in pairs(BODY_COLOR_PARTS) do
            skin.colors[property] = bodyColors[property]
        end
    end
    for _, child in ipairs(character:GetChildren()) do
        if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
            table.insert(skin.clothing, child)
        elseif child:IsA("Accessory") and not child:FindFirstChildWhichIsA("WrapLayer", true) then
            table.insert(skin.accessories, child)
        end
    end
    local head = character:FindFirstChild("Head")
    skin.face = head and head:FindFirstChildOfClass("Decal") or nil
    return skin
end

-- When there is no character yet: the colors and the clothes of the avatar of your account
local function skinFromDescription(description)
    local skin = emptySkin()
    skin.colors = {
        HeadColor3 = description.HeadColor, TorsoColor3 = description.TorsoColor,
        LeftArmColor3 = description.LeftArmColor, RightArmColor3 = description.RightArmColor,
        LeftLegColor3 = description.LeftLegColor, RightLegColor3 = description.RightLegColor,
    }
    local function clothing(className, property, id)
        if type(id) == "number" and id > 0 then
            local item = Instance.new(className)
            item[property] = "rbxassetid://" .. id
            table.insert(skin.clothing, item)
        end
    end
    clothing("Shirt", "ShirtTemplate", description.Shirt)
    clothing("Pants", "PantsTemplate", description.Pants)
    clothing("ShirtGraphic", "Graphic", description.GraphicTShirt)
    return skin
end

-- Puts an accessory where the game would weld it: its handle attachment on the body attachment with the same name.
-- Returns false when no attachment matches (the accessory is then put on the head).
local function placeAccessory(model, accessory)
    local handle = accessory:FindFirstChild("Handle")
    if not (handle and handle:IsA("BasePart")) then
        return false
    end
    handle.Anchored = true

    for _, handleAttachment in ipairs(handle:GetChildren()) do
        if handleAttachment:IsA("Attachment") then
            for _, part in ipairs(model:GetChildren()) do
                local bodyAttachment = part:IsA("BasePart") and part:FindFirstChild(handleAttachment.Name)
                if bodyAttachment and bodyAttachment:IsA("Attachment") then
                    handle.CFrame = part.CFrame * bodyAttachment.CFrame * handleAttachment.CFrame:Inverse()
                    return true
                end
            end
        end
    end

    local head = model:FindFirstChild("Head")
    if head then
        handle.CFrame = head.CFrame * CFrame.new(0, head.Size.Y / 2, 0)
    end
    return false
end

-- For a model the engine dressed: its accessories were never welded, so they are placed here
local function placeAccessories(model)
    for _, child in ipairs(model:GetChildren()) do
        if child:IsA("Accessory") then
            placeAccessory(model, child)
        end
    end
end

local function dressRig(model, skin)
    for property, partNames in pairs(BODY_COLOR_PARTS) do
        local color = skin.colors[property]
        if color then
            for _, name in ipairs(partNames) do
                local part = model:FindFirstChild(name)
                if part and part:IsA("BasePart") then
                    part.Color = color
                end
            end
        end
    end

    for _, item in ipairs(skin.clothing) do
        local copy = item:Clone()
        if copy then
            copy.Parent = model
        end
    end

    local head = model:FindFirstChild("Head")
    if head and skin.face then
        local old = head:FindFirstChildOfClass("Decal")
        if old then
            old:Destroy()
        end
        local face = skin.face:Clone()
        if face then
            face.Parent = head
        end
    end

    for _, accessory in ipairs(skin.accessories) do
        local copy = accessory:Clone()
        if copy then
            -- the welds point at the parts of the original character: nothing is simulated here, and the attachments place it
            for _, descendant in ipairs(copy:GetDescendants()) do
                if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
                    descendant:Destroy()
                end
            end
            copy.Parent = model
            placeAccessory(model, copy)
        end
    end
end

-- Where the body is and how big it is, from the body parts only: a hat or a pair of wings must not decide where the
-- camera stands. Returns the center and the size.
local function bodyBounds(model)
    local minimum, maximum
    for _, part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            local half = part.Size / 2
            for x = -1, 1, 2 do
                for y = -1, 1, 2 do
                    for z = -1, 1, 2 do
                        local corner = (part.CFrame * CFrame.new(half.X * x, half.Y * y, half.Z * z)).Position
                        minimum = minimum and minimum:Min(corner) or corner
                        maximum = maximum and maximum:Max(corner) or corner
                    end
                end
            end
        end
    end
    if not minimum then
        local boundsCFrame, boundsSize = model:GetBoundingBox()
        return boundsCFrame.Position, boundsSize
    end
    return (minimum + maximum) / 2, maximum - minimum
end

-- settings.rig: "R6", "R15" or "Auto" (default): the rig of the character you play, R15 when there is none.
-- settings.flag: when given, the rig you pick with the R6 / R15 buttons is saved under this flag.
-- The rectangle (as fractions of the viewport) that holds a box of size sx, sy, sz, centered on cx, cy, cz and turned by yaw
-- around the vertical axis through its center. toCamera(x, y, z) gives the point in camera space. nil when a corner is behind
-- the camera. The box of the ESP is this rectangle, so it follows the avatar when it turns.
local function projectBounds(cx, cy, cz, sx, sy, sz, yaw, toCamera, fov, aspect)
    local cosine, sine = math.cos(yaw), math.sin(yaw)
    local left, top, right, bottom = math.huge, math.huge, -math.huge, -math.huge
    for ix = -1, 1, 2 do
        for iy = -1, 1, 2 do
            for iz = -1, 1, 2 do
                local dx, dy, dz = ix * sx / 2, iy * sy / 2, iz * sz / 2
                local x, y, z = toCamera(cx + dx * cosine + dz * sine, cy + dy, cz - dx * sine + dz * cosine)
                local fractionX, fractionY = projectCameraSpace(x, y, z, fov, aspect)
                if not fractionX then
                    return nil
                end
                left, right = math.min(left, fractionX), math.max(right, fractionX)
                top, bottom = math.min(top, fractionY), math.max(bottom, fractionY)
            end
        end
    end
    return left, top, right, bottom
end

-- hooks: { isActive = function() -> bool, connect = function(signal, handler), onTheme = function(callback) }
local function createAvatarPreview(container, settings, hooks)
    local preview = {}
    local bindings = {}
    local state = resolvePreviewState({}, {})
    local lastSignature = nil

    local avatar, overlayCopy = nil, nil
    local outlineCopies = {}
    local fillParts, outlineParts = {}, {}
    local center, size, basePivot = Vector3.new(), Vector3.new(5, 6, 2), CFrame.new()
    local yaw = 0
    local spinning = settings.rotate ~= false
    local dragging, dragFrom = false, 0
    local loadToken = 0
    local custom = nil -- your own ESP, see preview:SetESP: { definition, object, settings, layer, highlight, lastError }

    -- R6 or R15: the one asked for ("Auto" = the rig of your character), and the one on screen
    local rigWanted = "Auto"
    local rigShown = nil
    local cachedDescription = nil
    do
        local saved = settings.flag and Library._config._flags[settings.flag]
        if saved == "Auto" or normalizeRig(saved) then
            rigWanted = saved == "Auto" and "Auto" or normalizeRig(saved)
        elseif settings.rig == "Auto" or normalizeRig(settings.rig) then
            rigWanted = settings.rig == "Auto" and "Auto" or normalizeRig(settings.rig)
        end
    end

    local viewport = mk("ViewportFrame", {
        Name = "PreviewViewport",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(170, 170, 170),
        LightColor = Color3.fromRGB(255, 255, 255),
        LightDirection = Vector3.new(-0.5, -1, 0.9),
        ZIndex = 2,
    }, container)
    local camera = mk("Camera", { FieldOfView = PREVIEW_FOV }, viewport)
    viewport.CurrentCamera = camera

    local overlay = mk("Frame", { Name = "PreviewOverlay", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5 }, container)
    -- Box: the frame is the colored line of the "Full" style. Its children are the black edges (inside and outside the line),
    -- the fill and, for the "Corner" style, eight short pieces.
    local BLACK = Color3.new(0, 0, 0)
    local Box = mk("Frame", { Name = "PreviewBox", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 6 }, overlay)
    local BoxStroke = mk("UIStroke", { Color = PREVIEW_WHITE, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Box)
    local BoxFill = mk("Frame", {
        Name = "PreviewBoxFill",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = PREVIEW_WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 5,
    }, Box)
    local fullEdges = {}
    for _, grow in ipairs({ 3, -3 }) do
        local edge = mk("Frame", {
            Name = "PreviewBoxEdge",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, grow, 1, grow),
            BackgroundTransparency = 1,
            ZIndex = 5,
        }, Box)
        mk("UIStroke", { Color = BLACK, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, edge)
        table.insert(fullEdges, edge)
    end
    local cornerPieces = {}
    for _, corner in ipairs({ { 0, 0 }, { 1, 0 }, { 0, 1 }, { 1, 1 } }) do
        for _, horizontal in ipairs({ true, false }) do
            local piece = mk("Frame", {
                Name = "PreviewCorner",
                AnchorPoint = Vector2.new(corner[1], corner[2]),
                Position = UDim2.fromScale(corner[1], corner[2]),
                Size = horizontal and UDim2.new(0.28, 0, 0, 2) or UDim2.new(0, 2, 0.2, 0),
                BackgroundColor3 = PREVIEW_WHITE,
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 7,
            }, Box)
            mk("UIStroke", { Color = BLACK, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, piece)
            table.insert(cornerPieces, piece)
        end
    end

    local defaultName = Players.LocalPlayer and Players.LocalPlayer.DisplayName or "Player"
    local NameLabel = mk("TextLabel", {
        Name = "PreviewName",
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(160, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = PREVIEW_WHITE,
        TextStrokeColor3 = BLACK,
        TextStrokeTransparency = 0,
        Text = defaultName,
        Visible = false,
        ZIndex = 8,
    }, overlay)

    -- Health bar: a dark bar with a black edge, filled from the bottom, with the value next to the top of the fill
    local HealthBack = mk("Frame", {
        Name = "PreviewHealth",
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.fromRGB(14, 14, 16),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 6,
    }, overlay)
    mk("UIStroke", { Color = BLACK, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, HealthBack)
    local HealthFill = mk("Frame", {
        Name = "PreviewHealthFill",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(70, 230, 110),
        BorderSizePixel = 0,
        ZIndex = 7,
    }, HealthBack)
    mk("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }, HealthFill)
    local HealthText = mk("TextLabel", {
        Name = "PreviewHealthText",
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.fromOffset(26, 10),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = PREVIEW_WHITE,
        TextStrokeColor3 = BLACK,
        TextStrokeTransparency = 0,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "100",
        Visible = false,
        ZIndex = 8,
    }, overlay)
    local RigLabel = mk("TextLabel", {
        Name = "PreviewRigLabel",
        Position = UDim2.fromOffset(8, 6),
        Size = UDim2.fromOffset(110, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = CurrentTheme.TextSecondary,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "",
        ZIndex = 9,
    }, container)
    local rigChips = {}
    for index, rig in ipairs(settings.rigButtons == false and {} or { "R6", "R15" }) do
        rigChips[rig] = mk("TextButton", {
            Name = "PreviewRig" .. rig,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8 - (2 - index) * 36, 0, 6),
            Size = UDim2.fromOffset(32, 16),
            BorderSizePixel = 0,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            Text = rig,
            ZIndex = 9,
        }, container)
        mk("UICorner", { CornerRadius = UDim.new(0, 4) }, rigChips[rig])
    end

    -- The button of the rig on screen is lit, so you always see which one it is
    local function paintRig()
        local shown = rigShown or (rigWanted ~= "Auto" and rigWanted or nil)
        for rig, chip in pairs(rigChips) do
            local active = rig == shown
            chip.BackgroundColor3 = active and CurrentTheme.Accent or CurrentTheme.Card
            chip.TextColor3 = active and contrastText(CurrentTheme.Accent) or CurrentTheme.TextSecondary
        end
        RigLabel.TextColor3 = CurrentTheme.TextSecondary
        RigLabel.Text = rigShown and (rigShown .. " avatar" .. (rigWanted == "Auto" and " (auto)" or "")) or ""
    end
    paintRig()

    -- where the drawings of your own ESP go (above the box, the name and the health bar of the preview)
    local ESPLayer = mk("Frame", { Name = "PreviewESPLayer", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10 }, container)

    local Status = mk("TextLabel", {
        Name = "Description", -- recolored with the secondary text color on theme changes
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = CurrentTheme.TextSecondary,
        Text = "Loading your avatar...",
        ZIndex = 4,
    }, container)

    ---------------------------------------------------------------
    -- The avatar and its copies
    ---------------------------------------------------------------
    local function preparePart(part, flat)
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.CastShadow = not flat
    end

    -- A flat copy (fill or outline): one color, no textures, no scripts. Parts that are invisible stay out.
    local function makeFlatCopy(name, grow)
        local copy = avatar:Clone()
        copy.Name = name
        local visible = {}
        for _, object in ipairs(copy:GetDescendants()) do
            if object:IsA("BasePart") then
                if object.Transparency >= 0.99 then
                    object:Destroy()
                else
                    preparePart(object, true)
                    object.Material = Enum.Material.Neon
                    if grow ~= 1 then
                        object.Size = object.Size * grow
                    end
                    table.insert(visible, object)
                end
            elseif object:IsA("Humanoid") or object:IsA("BaseScript") or object:IsA("Decal") or object:IsA("Texture")
                or object:IsA("SurfaceAppearance") or object:IsA("Clothing") or object:IsA("ShirtGraphic") or object:IsA("BodyColors") then
                object:Destroy()
            end
        end
        return copy, visible
    end

    local function pivotFor(offset)
        local rotation = CFrame.new(center) * CFrame.Angles(0, yaw, 0) * CFrame.new(-center)
        return CFrame.new(offset) * rotation * basePivot
    end

    local outlineOffsets = {}
    local function applyYaw()
        if not avatar then
            return
        end
        avatar:PivotTo(pivotFor(Vector3.new()))
        if overlayCopy and overlayCopy.Parent then
            overlayCopy:PivotTo(pivotFor(Vector3.new()))
        end
        for index, copy in ipairs(outlineCopies) do
            if copy.Parent then
                copy:PivotTo(pivotFor(outlineOffsets[index]))
            end
        end
    end

    -- The whole avatar fits, tall or wide box: the distance is the larger of what its height and its width need.
    -- The camera is in front of the character (it looks towards -Z), so you see the face.
    local function placeCamera()
        local aspect = math.max(viewport.AbsoluteSize.X, 1) / math.max(viewport.AbsoluteSize.Y, 1)
        local tangent = math.tan(math.rad(PREVIEW_FOV) / 2)
        local byHeight = (size.Y / 2) / tangent * 1.3
        local byWidth = (math.max(size.X, size.Z) / 2) / (tangent * aspect) * 1.25
        local distance = math.max(byHeight, byWidth)
        camera.CFrame = CFrame.lookAt(center - Vector3.new(0, 0, distance), center)
    end

    -- The box, the name and the health bar follow the rectangle that holds the avatar on the screen. It is worked out from
    -- the box of the body turned by the same yaw as the avatar, so it gets narrower when the avatar turns sideways.
    local OVERLAY_PADDING = 4 -- pixels between the avatar and the box
    local function layoutOverlay()
        if not avatar then
            return
        end
        local aspect = math.max(viewport.AbsoluteSize.X, 1) / math.max(viewport.AbsoluteSize.Y, 1)

        local function toCamera(x, y, z)
            local point = camera.CFrame:PointToObjectSpace(Vector3.new(x, y, z))
            return point.X, point.Y, point.Z
        end

        local left, top, right, bottom = projectBounds(center.X, center.Y, center.Z, size.X, size.Y, math.max(size.Z, 1.3), yaw, toCamera, PREVIEW_FOV, aspect)
        if not left then
            return
        end
        local pad = OVERLAY_PADDING

        Box.Position = UDim2.new(left, -pad, top, -pad)
        Box.Size = UDim2.new(right - left, pad * 2, bottom - top, pad * 2)
        NameLabel.Position = UDim2.new((left + right) / 2, 0, top, -pad - 5)
        HealthBack.Position = UDim2.new(left, -pad - 8, top, -pad)
        HealthBack.Size = UDim2.new(0, 5, bottom - top, pad * 2)
        HealthText.Position = UDim2.new(left, -pad - 12, top + (bottom - top) * (1 - state.Health.Value), 0)
    end

    ---------------------------------------------------------------
    -- Effects
    ---------------------------------------------------------------
    local function ensureOverlayCopy()
        if overlayCopy or not avatar then
            return
        end
        overlayCopy, fillParts = makeFlatCopy("PreviewFill", 1.03)
    end

    local function ensureOutlineCopies()
        if #outlineCopies > 0 or not avatar then
            return
        end
        local radius = size.Y * 0.03 * (settings.outlineThickness or 1)
        for index = 1, 8 do
            local angle = (index - 1) * math.pi / 4
            local copy, parts = makeFlatCopy("PreviewOutline", 1)
            outlineCopies[index] = copy
            outlineOffsets[index] = Vector3.new(math.cos(angle) * radius, math.sin(angle) * radius, radius * 0.8)
            for _, part in ipairs(parts) do
                table.insert(outlineParts, part)
            end
        end
    end

    local function applyState()
        if not avatar then
            return
        end
        local h = state.Highlight

        if h.Enabled and h.FillTransparency < 0.99 then
            ensureOverlayCopy()
            for _, part in ipairs(fillParts) do
                part.Color = h.FillColor
                part.Transparency = h.FillTransparency
            end
            overlayCopy.Parent = viewport
        elseif overlayCopy then
            overlayCopy.Parent = nil
        end

        if h.Enabled and h.OutlineTransparency < 0.99 then
            ensureOutlineCopies()
            for _, part in ipairs(outlineParts) do
                part.Color = h.OutlineColor
                part.Transparency = h.OutlineTransparency
            end
            for _, copy in ipairs(outlineCopies) do
                copy.Parent = viewport
            end
        else
            for _, copy in ipairs(outlineCopies) do
                copy.Parent = nil
            end
        end
        applyYaw()

        local box = state.Box
        local full = box.Style ~= "Corner"
        Box.Visible = box.Enabled and not custom
        BoxStroke.Enabled = full
        BoxStroke.Color = box.Color
        for _, edge in ipairs(fullEdges) do
            edge.Visible = full
        end
        for _, piece in ipairs(cornerPieces) do
            piece.Visible = not full
            piece.BackgroundColor3 = box.Color
        end
        BoxFill.BackgroundColor3 = box.FillColor or box.Color
        BoxFill.BackgroundTransparency = box.FillTransparency

        NameLabel.Visible = state.Name.Enabled and not custom
        NameLabel.TextColor3 = state.Name.Color
        NameLabel.Text = state.Name.Text or defaultName

        local health = state.Health
        HealthBack.Visible = health.Enabled and not custom
        HealthFill.Size = UDim2.fromScale(1, health.Value)
        HealthFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 110), health.Value)
        HealthText.Visible = health.Enabled and health.ShowValue and not custom
        HealthText.Text = tostring(math.floor(health.Value * 100 + 0.5))

        layoutOverlay()
    end

    ---------------------------------------------------------------
    -- Your own ESP (preview:SetESP)
    ---------------------------------------------------------------
    local function uiScaleAbove()
        local node = container
        while node do
            local found = node:FindFirstChildOfClass("UIScale")
            if found then
                return found.Scale
            end
            node = node.Parent
        end
        return 1
    end

    -- What the real ESP knows about a player, for the avatar of the preview. Positions are in the units of the preview.
    local function buildTarget()
        local aspect = math.max(viewport.AbsoluteSize.X, 1) / math.max(viewport.AbsoluteSize.Y, 1)
        local function toCamera(x, y, z)
            local point = camera.CFrame:PointToObjectSpace(Vector3.new(x, y, z))
            return point.X, point.Y, point.Z
        end
        local left, top, right, bottom = projectBounds(center.X, center.Y, center.Z, size.X, size.Y, math.max(size.Z, 1.3), yaw, toCamera, PREVIEW_FOV, aspect)
        if not left then
            return nil
        end

        local scale = math.max(uiScaleAbove(), 0.01)
        local width, height = overlay.AbsoluteSize.X / scale, overlay.AbsoluteSize.Y / scale
        local numbers = targetFromRect(left, top, right, bottom, width, height)
        local function vector(pair)
            return Vector2.new(pair[1], pair[2])
        end
        local function screenPoint(part)
            if not part then
                return nil
            end
            local point = camera.CFrame:PointToObjectSpace(part.Position)
            local fractionX, fractionY = projectCameraSpace(point.X, point.Y, point.Z, PREVIEW_FOV, aspect)
            return fractionX and Vector2.new(fractionX * width, fractionY * height) or nil
        end

        return {
            Name = Players.LocalPlayer and Players.LocalPlayer.Name or "Player",
            DisplayName = defaultName,
            Health = state.Health.Value * 100,
            MaxHealth = 100,
            Distance = settings.distance or 25,
            Position = vector(numbers.Position), -- the rectangle that holds the avatar (top left and size)
            Size = vector(numbers.Size),
            Center = vector(numbers.Center),
            Top = vector(numbers.Top),
            Bottom = vector(numbers.Bottom),
            Origin = vector(numbers.Origin),     -- where a tracer starts
            Head = screenPoint(avatar:FindFirstChild("Head")),
            Root = screenPoint(avatar:FindFirstChild("HumanoidRootPart") or avatar:FindFirstChild("Torso") or avatar:FindFirstChild("UpperTorso")),
            OnScreen = true,
            Character = avatar,
            Rig = rigShown,
            IsPreview = true,
        }
    end

    -- A mistake in your ESP is reported once, not on every frame
    local function runCustom()
        if not custom or not avatar then
            return
        end
        local target = buildTarget()
        if not target then
            return
        end

        local current = custom.settings
        if type(current) == "function" then
            local read, result = pcall(current)
            current = read and result or {}
        end

        local ok, err = pcall(custom.definition.Update, custom.object, target, current)
        if not ok and custom.lastError ~= tostring(err) then
            custom.lastError = tostring(err)
            warn("[Sora x Hikaru] your ESP failed in the preview: " .. custom.lastError)
        end
        custom.layer.Flush()
    end

    local function poll()
        if next(bindings) == nil then
            return
        end
        local newState = resolvePreviewState(bindings, Library._config._flags)
        if custom then
            newState.Highlight = state.Highlight -- the highlight belongs to your ESP then, not to the flags
        end
        local signature = previewSignature(newState)
        if signature ~= lastSignature then
            lastSignature = signature
            state = newState
            applyState()
        end
    end

    ---------------------------------------------------------------
    -- Loading the avatar (it is fetched, so it runs in its own thread)
    ---------------------------------------------------------------
    local function detectRig(model)
        local humanoid = model:FindFirstChildOfClass("Humanoid")
        if humanoid then
            return humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "R15"
        end
        return model:FindFirstChild("Torso") and "R6" or "R15"
    end

    -- "Auto" follows the character you play (R15 when there is none)
    local function rigToBuild()
        if rigWanted ~= "Auto" then
            return rigWanted
        end
        local character = Players.LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            return humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "R15"
        end
        return "R15"
    end

    local function loadAvatar()
        loadToken += 1
        local token = loadToken
        Status.Visible = true
        Status.Text = "Loading your avatar..."
        paintRig()

        task.spawn(function()
            local model
            local player = Players.LocalPlayer
            local rig = rigToBuild()

            -- the skin: the character you play, or else your account's avatar
            local skin
            local character = player.Character
            if character and character:FindFirstChildOfClass("Humanoid") then
                skin = skinFromCharacter(character)
            else
                local fetched, description = pcall(function()
                    if not cachedDescription then
                        cachedDescription = Players:GetHumanoidDescriptionFromUserId(player.UserId)
                    end
                    return cachedDescription
                end)
                if fetched and description then
                    skin = skinFromDescription(description)
                end
            end

            -- 1) a plain rig of the right type, with your skin on it
            local built = rig == "R6" and buildFakeR6() or buildEngineRig(rig)
            if built then
                dressRig(built, skin or emptySkin())
                model = built
            end

            -- 2) if that fails: the engine dresses the avatar of your account (its accessories are placed here)
            if not model then
                local ok, fromDescription = pcall(function()
                    if not cachedDescription then
                        cachedDescription = Players:GetHumanoidDescriptionFromUserId(player.UserId)
                    end
                    return Players:CreateHumanoidModelFromDescription(cachedDescription, rig == "R6" and Enum.HumanoidRigType.R6 or Enum.HumanoidRigType.R15)
                end)
                if ok and typeof(fromDescription) == "Instance" then
                    placeAccessories(fromDescription)
                    model = fromDescription
                end
            end

            -- 3) the avatar of your account, as it is saved
            if not model then
                local fetched, result = pcall(function()
                    return Players:CreateHumanoidModelFromUserId(player.UserId)
                end)
                if fetched and typeof(result) == "Instance" then
                    placeAccessories(result)
                    model = result
                end
            end

            -- 4) a copy of the character you are playing
            if not model and player.Character then
                player.Character.Archivable = true
                local copied, copy = pcall(function()
                    return player.Character:Clone()
                end)
                if copied and copy then
                    placeAccessories(copy)
                    model = copy
                end
            end

            if token ~= loadToken then
                if model then
                    model:Destroy()
                end
                return
            end
            if not model then
                Status.Text = "Your avatar could not be loaded"
                return
            end

            -- replace the old one (Refresh, or another rig)
            if avatar then
                avatar:Destroy()
            end
            if overlayCopy then
                overlayCopy:Destroy()
            end
            for _, copy in ipairs(outlineCopies) do
                copy:Destroy()
            end
            avatar, overlayCopy = nil, nil
            table.clear(outlineCopies)
            table.clear(fillParts)
            table.clear(outlineParts)

            model.Name = "PreviewAvatar"
            for _, object in ipairs(model:GetDescendants()) do
                if object:IsA("BaseScript") or object:IsA("Sound") then
                    object:Destroy()
                elseif object:IsA("BasePart") then
                    preparePart(object, false)
                end
            end
            local humanoid = model:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
            end

            model:PivotTo(CFrame.new())
            local bodyCenter, bodySize = bodyBounds(model)
            center, size, basePivot = bodyCenter, bodySize, model:GetPivot()
            model.Parent = viewport
            avatar = model
            rigShown = detectRig(model) -- what is really on screen

            Status.Visible = false
            paintRig()
            placeCamera()
            layoutOverlay()
            lastSignature = nil
            if next(bindings) == nil then
                applyState()
            else
                poll()
            end
            applyYaw()
            runCustom()
        end)
    end

    ---------------------------------------------------------------
    -- Turning and following the controls
    ---------------------------------------------------------------
    viewport.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragFrom = input.Position.X
        end
    end)
    hooks.connect(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            yaw += (input.Position.X - dragFrom) * 0.012
            dragFrom = input.Position.X
        end
    end)
    hooks.connect(UserInputService.InputEnded, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)

    local pollTimer = 0
    hooks.connect(RunService.RenderStepped, function(delta)
        if not avatar or not hooks.isActive() then
            return
        end
        if spinning and not dragging then
            yaw += delta * 0.6
        end
        applyYaw()
        if state.Box.Enabled or state.Name.Enabled or state.Health.Enabled then
            layoutOverlay()
        end
        if custom then
            runCustom()
        end

        pollTimer += delta
        if pollTimer >= 0.1 then
            pollTimer = 0
            poll()
        end
    end)

    viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if avatar then
            placeCamera()
            layoutOverlay()
        end
    end)

    hooks.onTheme(function()
        Status.TextColor3 = CurrentTheme.TextSecondary
        paintRig()
    end)

    ---------------------------------------------------------------
    -- API
    ---------------------------------------------------------------
    local PREVIEW_KEYS = {
        Highlight = { "Enabled", "FillColor", "FillTransparency", "OutlineColor", "OutlineTransparency" },
        Box = { "Enabled", "Color", "Style", "FillColor", "FillTransparency" },
        Name = { "Enabled", "Color", "Text" },
        Health = { "Enabled", "Value", "ShowValue" },
    }

    -- Takes the keys an effect knows; the others are ignored. A Style that is not Full or Corner is ignored too.
    local function merge(kind, options)
        local target = state[kind]
        for _, key in ipairs(PREVIEW_KEYS[kind]) do
            local value = (options or {})[key]
            if value ~= nil then
                if key == "Style" then
                    value = normalizeBoxStyle(value)
                end
                if value ~= nil then
                    target[key] = value
                end
            end
        end
        lastSignature = nil
        applyState()
    end

    -- The preview follows these flags by itself. Keys (all optional):
    --   Highlight, Box, Name, Health            boolean flags (a checkbox, a module toggle, a mini toggle)
    --   HighlightFill, HighlightOutline         color picker flags (an alpha bar sets the transparency too)
    --   HighlightFillTransparency, HighlightOutlineTransparency, HealthValue
    --                                           number flags: "flag" (0 to 1) or { Flag = "flag", Max = 100 }
    --   BoxColor, NameColor                     color picker flags
    --   BoxFill                                 color picker flag: the box is filled with it (an alpha bar sets the transparency)
    --   BoxFillTransparency                     number flag
    --   BoxStyle                                flag with the text "Full" or "Corner" (a dropdown)
    --   HealthText                              boolean flag: the number next to the health bar
    function preview:Bind(map)
        bindings = {}
        for key, flag in pairs(map or {}) do
            bindings[key] = flag
        end
        lastSignature = nil
        poll()
    end

    function preview:Unbind()
        bindings = {}
    end

    -- Runs YOUR ESP in the preview, so the preview looks like what your script really draws. Write the ESP once:
    --   local ESP = {
    --       Create = function(env)                         -- once for each target
    --           local box = env.Drawing.new("Square")      -- env.Drawing: the Drawing library (here: a stand-in)
    --           local highlight = env.Highlight()          -- env.Highlight(): a Highlight (here: a stand-in)
    --           return { box = box, highlight = highlight }
    --       end,
    --       Update = function(object, target, settings)    -- every frame
    --           object.box.Position = target.Position      -- target: where the player is on the screen (see below)
    --           object.box.Size = target.Size
    --           object.box.Visible = settings.box
    --       end,
    --       Remove = function(object) object.box:Remove() end,
    --   }
    -- In the game call ESP.Create({ Drawing = Drawing, Highlight = function() return Instance.new("Highlight") end }) for
    -- each player and ESP.Update with the real position. In the preview: preview:SetESP(ESP, settings), settings being a
    -- table or a function that returns one (read on every frame, so it can read your flags).
    -- target: Name, DisplayName, Health, MaxHealth, Distance, Position and Size (the rectangle of the avatar), Center, Top,
    --         Bottom, Origin (a tracer starts there), Head and Root (Vector2), OnScreen, Character, Rig, IsPreview.
    -- The box, the name and the health bar of the preview are replaced by what your ESP draws.
    function preview:SetESP(definition, espSettings)
        if type(definition) ~= "table" or type(definition.Create) ~= "function" or type(definition.Update) ~= "function" then
            warn("[Sora x Hikaru] SetESP needs a table with a Create and an Update function")
            return false
        end
        preview:ClearESP()

        local layer = createDrawingLayer(ESPLayer)
        local highlight = createHighlightShim(function(changes)
            for key, value in pairs(changes) do
                state.Highlight[key] = value
            end
            lastSignature = nil
            applyState()
        end)
        local env = { Drawing = layer.Drawing, Highlight = function() return highlight end, IsPreview = true, Preview = preview }

        local ok, object = pcall(definition.Create, env)
        if not ok then
            layer.Destroy()
            warn("[Sora x Hikaru] your ESP could not be created in the preview: " .. tostring(object))
            return false
        end

        custom = { definition = definition, object = object, settings = espSettings or {}, layer = layer, highlight = highlight }
        state.Highlight.Enabled = false -- your ESP turns it on
        lastSignature = nil
        applyState()
        runCustom()
        return true
    end

    -- Takes your ESP out of the preview; the box, the name and the health bar of the preview come back.
    function preview:ClearESP()
        if not custom then
            return
        end
        local old = custom
        custom = nil
        if old.definition.Remove then
            pcall(old.definition.Remove, old.object)
        end
        old.layer.Destroy()
        old.highlight.Destroy()
        lastSignature = nil
        applyState()
    end

    function preview:HasESP()
        return custom ~= nil
    end

    function preview:SetHighlight(options) merge("Highlight", options) end
    function preview:SetBox(options) merge("Box", options) end
    function preview:SetName(options) merge("Name", options) end
    function preview:SetHealth(options) merge("Health", options) end

    function preview:SetRotation(enabled)
        spinning = enabled == true
    end

    function preview:Refresh()
        loadAvatar()
    end

    -- "R6", "R15" or "Auto". Loads the avatar again with that rig. Returns false for anything else.
    function preview:SetRig(rig)
        local wanted = (rig == "Auto") and "Auto" or normalizeRig(rig)
        if not wanted then
            warn("[Sora x Hikaru] SetRig needs \"R6\", \"R15\" or \"Auto\"")
            return false
        end
        if settings.flag then
            Library._config._flags[settings.flag] = wanted
            Config:save(game.GameId, Library._config)
        end
        if wanted ~= rigWanted or not avatar then
            rigWanted = wanted
            loadAvatar()
        end
        return true
    end

    -- The rig on screen: "R6" or "R15" (nil while the avatar is loading for the first time)
    function preview:GetRig()
        return rigShown
    end

    for rig, chip in pairs(rigChips) do
        chip.MouseButton1Click:Connect(function()
            preview:SetRig(rig)
        end)
    end

    function preview:GetModel()
        return avatar
    end

    loadAvatar()
    return preview
end

-- ESP for the game, with the same definition as the preview.
-- Write your ESP once as { Create(env), Update(object, target, settings), Remove(object) } (see Preview:SetESP), then:
--   preview:SetESP(ESP, settings)                          the preview runs it on your avatar
--   local esp = Library.CreateESP(ESP, settings)            the game runs it on every other player
-- Both give Update the same kind of `target` (where the player is on the screen), worked out with the same code, so the
-- ESP of the preview and the ESP of the game look the same. When the player is not on the screen, Update is called with
-- target.OnScreen = false: hide your drawings then.

-- The body of a character as a box turned by the yaw of its root part: the center, the size and the yaw.
-- Accessories are not counted, like in the preview.
local function characterBounds(character)
    local root = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
    if not root then
        return nil
    end
    local _, yaw = root.CFrame:ToOrientation()
    local upright = CFrame.new(root.Position) * CFrame.Angles(0, yaw, 0)

    local minimum, maximum
    for _, part in ipairs(character:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            local half = part.Size / 2
            for x = -1, 1, 2 do
                for y = -1, 1, 2 do
                    for z = -1, 1, 2 do
                        local corner = upright:PointToObjectSpace((part.CFrame * CFrame.new(half.X * x, half.Y * y, half.Z * z)).Position)
                        minimum = minimum and minimum:Min(corner) or corner
                        maximum = maximum and maximum:Max(corner) or corner
                    end
                end
            end
        end
    end
    if not minimum then
        return nil
    end
    return (upright * CFrame.new((minimum + maximum) / 2)).Position, maximum - minimum, yaw
end

-- Where a character is on the screen, in the form an ESP gets in Update (positions are screen pixels).
-- nil when the character is not in front of the camera.
function Library.GetESPTarget(character)
    local camera = workspace.CurrentCamera
    if not camera or not character then
        return nil
    end
    local center, size, yaw = characterBounds(character)
    if not center then
        return nil
    end

    local viewport = camera.ViewportSize
    local aspect = math.max(viewport.X, 1) / math.max(viewport.Y, 1)
    local function toCamera(x, y, z)
        local point = camera.CFrame:PointToObjectSpace(Vector3.new(x, y, z))
        return point.X, point.Y, point.Z
    end
    local left, top, right, bottom = projectBounds(center.X, center.Y, center.Z, size.X, size.Y, math.max(size.Z, 1.3), yaw, toCamera, camera.FieldOfView, aspect)
    if not left then
        return nil
    end

    local numbers = targetFromRect(left, top, right, bottom, viewport.X, viewport.Y)
    local function vector(pair)
        return Vector2.new(pair[1], pair[2])
    end
    local function screenPoint(part)
        if not part then
            return nil
        end
        local point = camera.CFrame:PointToObjectSpace(part.Position)
        local fractionX, fractionY = projectCameraSpace(point.X, point.Y, point.Z, camera.FieldOfView, aspect)
        return fractionX and Vector2.new(fractionX * viewport.X, fractionY * viewport.Y) or nil
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    return {
        Name = character.Name,
        DisplayName = humanoid and humanoid.DisplayName ~= "" and humanoid.DisplayName or character.Name,
        Health = humanoid and humanoid.Health or 0,
        MaxHealth = humanoid and humanoid.MaxHealth or 100,
        Distance = root and (camera.CFrame.Position - root.Position).Magnitude or 0,
        Position = vector(numbers.Position),
        Size = vector(numbers.Size),
        Center = vector(numbers.Center),
        Top = vector(numbers.Top),
        Bottom = vector(numbers.Bottom),
        Origin = vector(numbers.Origin),
        Head = screenPoint(character:FindFirstChild("Head")),
        Root = screenPoint(root or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")),
        OnScreen = right > 0 and left < 1 and bottom > 0 and top < 1,
        Character = character,
        IsPreview = false,
    }
end

-- Runs an ESP definition on the other players. settings is a table, or a function that returns one (read on every frame).
-- options: IncludeSelf = true also runs it on your own character.
-- Returns { SetEnabled(bool), IsEnabled(), Destroy() }.
function Library.CreateESP(definition, settings, options)
    if type(definition) ~= "table" or type(definition.Create) ~= "function" or type(definition.Update) ~= "function" then
        warn("[Sora x Hikaru] CreateESP needs a table with a Create and an Update function")
        return nil
    end
    options = options or {}

    local localPlayer = Players.LocalPlayer
    local objects = {}   -- [player] = what Create returned
    local lastError = {} -- [player] = the last error shown, so a mistake is reported once
    local connections = {}
    local enabled = true
    local manager = {}

    local function report(player, message)
        if lastError[player] ~= message then
            lastError[player] = message
            warn("[Sora x Hikaru] your ESP failed for " .. player.Name .. ": " .. message)
        end
    end

    local function add(player)
        if objects[player] or (player == localPlayer and not options.IncludeSelf) then
            return
        end
        local env = {
            Drawing = (getgenv and getgenv().Drawing) or Drawing,
            Highlight = function() return Instance.new("Highlight") end,
            IsPreview = false,
            Player = player,
        }
        local ok, object = pcall(definition.Create, env)
        if ok then
            objects[player] = object
        else
            report(player, tostring(object))
        end
    end

    local function remove(player)
        local object = objects[player]
        objects[player] = nil
        lastError[player] = nil
        if object and definition.Remove then
            pcall(definition.Remove, object)
        end
    end

    local function current()
        if type(settings) == "function" then
            local ok, result = pcall(settings)
            return ok and result or {}
        end
        return settings or {}
    end

    local function hideAll()
        for player, object in pairs(objects) do
            pcall(definition.Update, object, { OnScreen = false, Player = player, Name = player.Name, DisplayName = player.DisplayName, IsPreview = false }, current())
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        add(player)
    end
    table.insert(connections, Players.PlayerAdded:Connect(add))
    table.insert(connections, Players.PlayerRemoving:Connect(remove))
    table.insert(connections, RunService.RenderStepped:Connect(function()
        if not enabled then
            return
        end
        local values = current()
        for player, object in pairs(objects) do
            local target = player.Character and Library.GetESPTarget(player.Character)
            if target then
                target.Player = player
                target.Name = player.Name
                target.DisplayName = player.DisplayName
            else
                target = { OnScreen = false, Player = player, Name = player.Name, DisplayName = player.DisplayName, IsPreview = false }
            end
            local ok, err = pcall(definition.Update, object, target, values)
            if not ok then
                report(player, tostring(err))
            end
        end
    end))

    -- off: every drawing gets one last Update with OnScreen = false, so your ESP hides them
    function manager:SetEnabled(state)
        state = state == true
        if state == enabled then
            return
        end
        enabled = state
        if not enabled then
            hideAll()
        end
    end

    function manager:IsEnabled()
        return enabled
    end

    function manager:Destroy()
        for _, connection in ipairs(connections) do
            connection:Disconnect()
        end
        table.clear(connections)
        for player in pairs(table.clone(objects)) do
            remove(player)
        end
    end

    return manager
end

--  Notification 
local Notify = {}
local MAX_VISIBLE = 5
local active = {}
local order = 0
local notifyConnections = {}

local function getNotifyParent()
    local ok, ui = pcall(function() return gethui and gethui() end)
    return (ok and ui) or CoreGui
end

-- 
if getgenv().SxH_Notify then
    pcall(function() getgenv().SxH_Notify.Destroy() end)
end

local notifyGui = Instance.new("ScreenGui")
notifyGui.Name = "SxH_Notify"
notifyGui.ResetOnSpawn = false
notifyGui.IgnoreGuiInset = true
notifyGui.DisplayOrder = 999
notifyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
notifyGui.Parent = getNotifyParent()

local holder = Instance.new("Frame")
holder.Name = "Holder"
holder.AnchorPoint = Vector2.new(1, 0)
holder.Position = UDim2.new(1, -12, 0, 12)
holder.Size = UDim2.new(0, 300, 1, -24)
holder.BackgroundTransparency = 1
holder.Parent = notifyGui

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.HorizontalAlignment = Enum.HorizontalAlignment.Right
list.Parent = holder

local uiScale = Instance.new("UIScale")
uiScale.Parent = holder

local function updateNotifyScale()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local w = cam.ViewportSize.X
    uiScale.Scale = UserInputService.TouchEnabled and math.clamp(w / 1100, 0.7, 1) or 1
end
updateNotifyScale()
if workspace.CurrentCamera then
    table.insert(notifyConnections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateNotifyScale))
end

local function getNotifyColors()
    local accent = CurrentTheme.Accent
    return {
        info = accent,
        success = Color3.fromRGB(95, 220, 140),
        warning = Color3.fromRGB(255, 190, 70),
        error = Color3.fromRGB(255, 95, 95),
        bg = CurrentTheme.Card or CurrentTheme.BackgroundSecondary,
        title = CurrentTheme.TextPrimary,
        body = CurrentTheme.TextSecondary,
    }
end

-- ===== OLD style (original notification: colored bar on the left + progress bar) =====
local function sendOld(settings)
    settings = settings or {}
    local colors = getNotifyColors()
    local kind = (settings.type and colors[settings.type]) and settings.type or "info"
    local color = colors[kind]
    local duration = tonumber(settings.duration) or 4
    order += 1

    local wrapper = Instance.new("Frame")
    wrapper.Name = "Notification"
    wrapper.BackgroundTransparency = 1
    wrapper.Size = UDim2.new(1, 0, 0, 0)
    wrapper.AutomaticSize = Enum.AutomaticSize.Y
    wrapper.LayoutOrder = order
    wrapper.Parent = holder

    local inner = Instance.new("Frame")
    inner.Name = "Inner"
    inner.Size = UDim2.new(1, 0, 0, 0)
    inner.AutomaticSize = Enum.AutomaticSize.Y
    inner.Position = UDim2.new(1, 40, 0, 0)
    inner.BackgroundColor3 = colors.bg
    inner.BackgroundTransparency = 1
    inner.BorderSizePixel = 0
    inner.ClipsDescendants = true
    inner.Active = true
    inner.Parent = wrapper

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = inner

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Transparency = 0.55
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = inner

    local accent = Instance.new("Frame")
    accent.Name = "Accent"
    accent.Size = UDim2.new(0, 3, 1, 0)
    accent.BackgroundColor3 = color
    accent.BorderSizePixel = 0
    accent.ZIndex = 2
    accent.Parent = inner

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Size = UDim2.new(1, 0, 0, 0)
    content.AutomaticSize = Enum.AutomaticSize.Y
    content.BackgroundTransparency = 1
    content.Parent = inner

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 14)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 3)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = content

    local function makeLabel(text, font, size, col, layoutOrder)
        local lb = Instance.new("TextLabel")
        lb.BackgroundTransparency = 1
        lb.Size = UDim2.new(1, 0, 0, 0)
        lb.AutomaticSize = Enum.AutomaticSize.Y
        lb.Font = font
        lb.TextSize = size
        lb.TextColor3 = col
        lb.Text = text
        lb.TextWrapped = true
        lb.TextXAlignment = Enum.TextXAlignment.Left
        lb.TextYAlignment = Enum.TextYAlignment.Top
        lb.LayoutOrder = layoutOrder
        lb.Parent = content
        return lb
    end

    if settings.title and settings.title ~= "" then
        makeLabel(tostring(settings.title), Enum.Font.GothamBold, 14, colors.title, 1)
    end
    if settings.text and settings.text ~= "" then
        makeLabel(tostring(settings.text), Enum.Font.Gotham, 12, colors.body, 2)
    end

    local progress = Instance.new("Frame")
    progress.Name = "Progress"
    progress.AnchorPoint = Vector2.new(0, 1)
    progress.Position = UDim2.new(0, 0, 1, 0)
    progress.Size = UDim2.new(1, 0, 0, 2)
    progress.BackgroundColor3 = color
    progress.BackgroundTransparency = 0.25
    progress.BorderSizePixel = 0
    progress.ZIndex = 2
    progress.Parent = inner

    local closing = false
    local entry = {}

    local function dismiss()
        if closing then return end
        closing = true
        local idx = table.find(active, entry)
        if idx then table.remove(active, idx) end
        local tween = TweenService:Create(inner, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 40, 0, 0),
            BackgroundTransparency = 1,
        })
        tween:Play()
        tween.Completed:Once(function()
            wrapper:Destroy()
        end)
    end
    entry.Dismiss = dismiss

    table.insert(active, entry)
    if #active > MAX_VISIBLE then
        active[1].Dismiss()
    end

    inner.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dismiss()
        end
    end)

    TweenService:Create(inner, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 0.12,
    }):Play()

    TweenService:Create(progress, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 0, 2),
    }):Play()
    task.delay(duration, dismiss)

    return entry
end

-- ===== NEW style (rounded dark pill with a round icon on the left) =====
local function sendNew(settings)
    settings = settings or {}

    local accent = CurrentTheme.Accent
    local kinds = {
        info = { color = accent, symbol = "i" },
        success = { color = accent, symbol = "\226\156\147" },
        warning = { color = Color3.fromRGB(245, 180, 50), symbol = "!" },
        error = { color = Color3.fromRGB(240, 85, 85), symbol = "x" },
    }
    local kind = kinds[settings.type] and settings.type or "info"
    local style = kinds[kind]
    local duration = tonumber(settings.duration) or 4
    order += 1

    local wrapper = mk("Frame", {
        Name = "Notification",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = order,
    }, holder)

    local inner = mk("Frame", {
        Name = "Inner",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(1, 40, 0, 0),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
    }, wrapper)
    mk("UICorner", { CornerRadius = UDim.new(0, 14) }, inner)
    mk("UIStroke", { Color = CurrentTheme.Stroke, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inner)

    -- Round icon on the left
    local icon = mk("Frame", {
        Name = "Icon",
        Position = UDim2.fromOffset(12, 9),
        Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = style.color,
        BorderSizePixel = 0,
    }, inner)
    mk("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
    -- settings.icon (Lucide name / asset id / URL) replaces the default symbol
    local iconApplied = false
    if settings.icon then
        local symbolImage = mk("ImageLabel", {
            Name = "SymbolImage",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            ImageColor3 = contrastText(style.color),
        }, icon)
        iconApplied = applyIcon(symbolImage, settings.icon)
        if not iconApplied then
            symbolImage:Destroy()
        end
    end
    if not iconApplied then
        mk("TextLabel", {
            Name = "Symbol",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = contrastText(style.color),
            Text = style.symbol,
        }, icon)
    end

    local content = mk("Frame", {
        Name = "Content",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }, inner)
    mk("UIPadding", {
        PaddingTop = UDim.new(0, 11),
        PaddingBottom = UDim.new(0, 11),
        PaddingLeft = UDim.new(0, 46),
        PaddingRight = UDim.new(0, 14),
    }, content)
    mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, content)

    local function label(text, font, size, textColor, layoutOrder)
        return mk("TextLabel", {
            Name = "NotifyText",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = font,
            TextSize = size,
            TextColor3 = textColor,
            Text = text,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            LayoutOrder = layoutOrder,
        }, content)
    end

    if settings.title and settings.title ~= "" then
        label(tostring(settings.title), Enum.Font.GothamMedium, 13, CurrentTheme.TextPrimary, 1)
    end
    if settings.text and settings.text ~= "" then
        label(tostring(settings.text), Enum.Font.Gotham, 11, CurrentTheme.TextSecondary, 2)
    end

    local closing = false
    local entry = {}

    local function dismiss()
        if closing then return end
        closing = true
        local idx = table.find(active, entry)
        if idx then table.remove(active, idx) end
        local out = TweenService:Create(inner, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 40, 0, 0),
            BackgroundTransparency = 1,
        })
        out:Play()
        out.Completed:Once(function()
            wrapper:Destroy()
        end)
    end
    entry.Dismiss = dismiss

    table.insert(active, entry)
    if #active > MAX_VISIBLE then
        active[1].Dismiss()
    end

    inner.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dismiss()
        end
    end)

    TweenService:Create(inner, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 0.03,
    }):Play()
    task.delay(duration, dismiss)

    return entry
end

-- ===== DYNAMIC style (iOS Dynamic Island) =====
-- Two looks: Lib/d.lua (solid black) for dark themes and Lib/n.lua (glass) for light themes. Only one is loaded at a
-- time, it is loaded once and reused for every notification, and a change between a dark and a light theme swaps it.
local DYNAMIC_TYPES = { info = "Info", success = "Success", warning = "Warning", error = "Error" }
local DYNAMIC_URLS = {
    Dark = "https://raw.githubusercontent.com/chienminh21/SoraxHikaru/main/Lib/d.lua",
    Light = "https://raw.githubusercontent.com/chienminh21/SoraxHikaru/main/Lib/n.lua",
}
local dynamicIsland = nil
local dynamicVariant = nil
local dynamicFailedVariant = nil

-- "Light" when the active theme has a light background (the built-in Light theme and custom themes based on it)
local function getDynamicVariant()
    local background = CurrentTheme.Background
    local brightness = background.R * 0.299 + background.G * 0.587 + background.B * 0.114
    return brightness > 0.5 and "Light" or "Dark"
end

local function loadDynamicIsland(variant)
    local modules = GG.DynamicIslandModules
    local provided = type(modules) == "table" and modules[variant] or nil
    if type(provided) == "function" then
        return provided()
    elseif type(provided) == "table" then
        return provided
    end

    local urls = GG.DynamicIslandUrls
    local url = type(urls) == "table" and urls[variant] or nil
    if type(url) ~= "string" or url == "" then
        url = DYNAMIC_URLS[variant]
    end

    local source = game:HttpGet(url)
    -- Lib/n.lua does not end with "return Notify" (it only registers itself in _G), so the module is returned from
    -- here instead: no global is needed to reach it
    if not string.find(source, "return%s+Notify%s*$") then
        source = source .. "\nreturn Notify"
    end
    return loadstring(source, "=DynamicIsland")()
end

local function getDynamicIsland()
    local variant = getDynamicVariant()

    if dynamicIsland and dynamicVariant ~= variant then
        Notify.ResetDynamic()
    end
    if dynamicIsland then
        return dynamicIsland
    end
    if dynamicFailedVariant == variant then
        return nil
    end

    local loaded, island = pcall(loadDynamicIsland, variant)
    if loaded and type(island) == "table" and type(island.Send) == "function" then
        dynamicIsland = island
        dynamicVariant = variant
        dynamicFailedVariant = nil
        return dynamicIsland
    end

    -- Tried once for this look: later notifications go straight to the "new" style instead of loading again
    dynamicFailedVariant = variant
    warn("[Sora x Hikaru] Dynamic Island (" .. variant .. ") could not be loaded, notifications use the new style: " .. tostring(loaded and "the module has no Send method" or island))
    return nil
end

local function sendDynamic(settings)
    local island = getDynamicIsland()
    if not island then
        return sendNew(settings)
    end

    -- The island shows image icons only (an asset id or a downloaded image); Lucide names use the icon of the type
    local icon = settings.icon and resolveImageContent(settings.icon) or nil
    local kind = DYNAMIC_TYPES[settings.type] or "Info"
    local sent, result = pcall(island.Send, island, {
        Title = settings.title,
        Content = settings.text,
        Type = kind,
        Duration = settings.duration,
        Icon = icon,
    })
    if sent then
        return result
    end

    -- Send did not accept these options: try the shortcut of this type (content only), then the "new" style
    local content = (settings.title and settings.text) and (settings.title .. ": " .. settings.text) or settings.text or settings.title or ""
    if type(island[kind]) == "function" then
        local shortcutSent, shortcutResult = pcall(island[kind], island, content, settings.duration)
        if shortcutSent then
            return shortcutResult
        end
    end
    warn("[Sora x Hikaru] Dynamic Island rejected the notification: " .. tostring(result))
    return sendNew(settings)
end

local NOTIFY_MODES = { old = true, new = true, dynamic = true }

-- "old", "new" or "dynamic" (any capitalization); nil for anything else
local function normalizeNotifyMode(value)
    if type(value) ~= "string" then
        return nil
    end
    local mode = string.lower(value)
    return NOTIFY_MODES[mode] and mode or nil
end

-- Which style is active: GG.NotifyMode (if valid), otherwise the saved choice (if valid), otherwise "new"
local function getNotifyMode()
    local mode = normalizeNotifyMode(GG.NotifyMode)
    if not mode then
        mode = normalizeNotifyMode(Library._config._library and Library._config._library.notify_mode)
    end
    return mode or "new"
end

-- Accepts { title, text, duration, type, icon } as well as { Title, Content, Duration, Type, Icon }
local function readNotifyOptions(settings)
    settings = settings or {}
    local kind = string.lower(tostring(settings.type or settings.Type or "info"))
    if kind == "warn" then
        kind = "warning"
    end
    return {
        title = settings.title or settings.Title,
        text = settings.text or settings.Content,
        duration = settings.duration or settings.Duration,
        type = kind,
        icon = settings.icon or settings.Icon,
    }
end

-- History (GG.NotificationHistory = true): the last notifications are remembered, whatever the style was.
-- Without the config nothing is recorded.
local HISTORY_LIMIT = 100
local historyListeners = {}
Notify.History = {}   -- oldest first: { title, text, type, time, mode }
Notify.Unread = 0

local function fireHistoryChanged()
    for _, listener in ipairs(table.clone(historyListeners)) do
        listener()
    end
end

local function recordNotification(settings, mode)
    if not GG.NotificationHistory then
        return
    end
    table.insert(Notify.History, { title = settings.title, text = settings.text, type = settings.type, time = os.time(), mode = mode })
    if #Notify.History > HISTORY_LIMIT then
        table.remove(Notify.History, 1)
    end
    Notify.Unread += 1
    fireHistoryChanged()
end

-- The one entry point: every notification of every style goes through here
function Notify.Send(settings)
    settings = readNotifyOptions(settings)

    local mode = getNotifyMode()
    recordNotification(settings, mode)

    if mode == "dynamic" then
        return sendDynamic(settings)
    end
    if mode == "old" then
        return sendOld(settings)
    end
    return sendNew(settings)
end

function Notify.Info(title, text, duration)
    return Notify.Send({ title = title, text = text, duration = duration, type = "info" })
end
function Notify.Success(title, text, duration)
    return Notify.Send({ title = title, text = text, duration = duration, type = "success" })
end
function Notify.Warn(title, text, duration)
    return Notify.Send({ title = title, text = text, duration = duration, type = "warning" })
end
function Notify.Error(title, text, duration)
    return Notify.Send({ title = title, text = text, duration = duration, type = "error" })
end

Notify.Warning = Notify.Warn
Notify.SendNotification = Notify.Send

function Notify.Clear()
    for _, e in ipairs(table.clone(active)) do
        e.Dismiss()
    end
    if dynamicIsland and type(dynamicIsland.ClearQueue) == "function" then
        dynamicIsland:ClearQueue()
    end
end

-- Removes the Dynamic Island and forgets it; the next notification in "dynamic" mode loads it again
function Notify.ResetDynamic()
    local island = dynamicIsland
    dynamicIsland = nil
    dynamicVariant = nil
    dynamicFailedVariant = nil
    if island and type(island.Destroy) == "function" then
        island:Destroy()
    end
end

function Notify.Destroy()
    for _, c in ipairs(notifyConnections) do c:Disconnect() end
    table.clear(notifyConnections)
    table.clear(active)
    Notify.ResetDynamic()
    notifyGui:Destroy()
    getgenv().SxH_Notify = nil
end

getgenv().SxH_Notify = Notify

-- 
function Library.SendNotification(settings)
    return Notify.Send(settings)
end

Library.Notify = Notify

-- Library:Notify({ Title, Content, Type, Duration, Icon }) and Library.Notify({ ... }) go through Notify.Send,
-- while Library.Notify.Success(...) and the other helpers work as before
setmetatable(Notify, {
    __call = function(_, first, second)
        if first == Library then
            return Notify.Send(second)
        end
        return Notify.Send(first)
    end,
})

-- Switch the notification style: "old", "new" or "dynamic" (saved in the config).
-- Anything else selects "new", the default.
function Library.SetNotifyMode(mode)
    local previous = getNotifyMode()
    mode = normalizeNotifyMode(mode) or "new"
    GG.NotifyMode = mode
    Library._config._library.notify_mode = mode
    Config:save(game.GameId, Library._config)

    -- leaving "dynamic": take the island off the screen
    if previous == "dynamic" and mode ~= "dynamic" then
        Notify.ResetDynamic()
    end

    Notify.Info("Notifications", "Style: " .. mode, 2)
    return mode
end

-- The Dynamic Island instance (loaded on first use), for its own features:
-- LiveActivity, Update, Dismiss, SetSound, SetHaptic, SetIdleDelay, SetAccent. nil if it could not be loaded.
function Library.GetDynamicIsland()
    return getDynamicIsland()
end

-- Notification history. Everything here needs GG.NotificationHistory = true (the list stays empty without it).
function Library.GetNotificationHistory()
    local copy = {}
    for index, entry in ipairs(Notify.History) do
        copy[index] = table.clone(entry)
    end
    return copy
end

function Library.GetUnreadNotifications()
    return Notify.Unread
end

function Library.MarkNotificationsRead()
    Notify.Unread = 0
    fireHistoryChanged()
end

function Library.ClearNotificationHistory()
    table.clear(Notify.History)
    Notify.Unread = 0
    fireHistoryChanged()
end

-- callback() runs when the history changes. Returns a function that stops it.
function Library.OnNotificationHistory(callback)
    table.insert(historyListeners, callback)
    return function()
        local position = table.find(historyListeners, callback)
        if position then
            table.remove(historyListeners, position)
        end
    end
end

-- The panel exists only with the config; these are replaced when the window is built
function Library.OpenNotificationHistory()
    warn("[Sora x Hikaru] set GG.NotificationHistory = true to use the notification history")
end

function Library.CloseNotificationHistory() end

function Library.GetNotifyMode()
    return getNotifyMode()
end

function Library:get_screen_scale()
    local viewport_size_x = workspace.CurrentCamera.ViewportSize.X

    self._ui_scale = viewport_size_x / 1400
end


function Library:get_device()
    local device = 'Unknown'

    if not UserInputService.TouchEnabled and UserInputService.KeyboardEnabled and UserInputService.MouseEnabled then
        device = 'PC'
    elseif UserInputService.TouchEnabled then
        device = 'Mobile'
    elseif UserInputService.GamepadEnabled then
        device = 'Console'
    end

    self._device = device
end


function Library:removed(action: any)
    self._ui.AncestryChanged:Once(action)
end


function Library:flag_type(flag: any, flag_type: any)
    if not Library._config._flags[flag] then
        return
    end

    return typeof(Library._config._flags[flag]) == flag_type
end


function Library:remove_table_value(__table: any, table_value: string)
    for index, value in __table do
        if value ~= table_value then
            continue
        end

        table.remove(__table, index)
    end
end


function Library:create_ui()
    local old_SoraHikaru = CoreGui:FindFirstChild(GUI_NAME)

    if old_SoraHikaru then
        Debris:AddItem(old_SoraHikaru, 0)
    end

    local MainGui = Instance.new('ScreenGui')
    MainGui.ResetOnSpawn = false
    MainGui.Name = GUI_NAME
    MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    MainGui.Parent = CoreGui
    
    local Container = Instance.new('Frame')
    Container.ClipsDescendants = true
    Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Container.AnchorPoint = Vector2.new(0.5, 0.5)
    Container.Name = 'Container'
    Container.BackgroundTransparency = GG.Transparency or 0.25
    Container.BackgroundColor3 = CurrentTheme.Background
    Container.Position = UDim2.new(0.5, 0, 0.5, 0)
    Container.Size = UDim2.new(0, 0, 0, 0)
    Container.Active = true
    Container.BorderSizePixel = 0
    Container.Parent = MainGui
    
    local UICorner = Instance.new('UICorner')
    UICorner.CornerRadius = UDim.new(0, 12)
    UICorner.Parent = Container
    
    local UIStroke = Instance.new('UIStroke')
    UIStroke.Color = CurrentTheme.Stroke
    UIStroke.Transparency = 0.3
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = Container
    
    local Handler = Instance.new('Frame')
    Handler.BackgroundTransparency = 1
    Handler.Name = 'Handler'
    Handler.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Handler.Size = UDim2.new(0, 698, 0, 479)
    Handler.BorderSizePixel = 0
    Handler.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Handler.Parent = Container
    
    local Tabs = Instance.new('ScrollingFrame')
    Tabs.ScrollBarImageTransparency = 1
    Tabs.ScrollBarThickness = 0
    Tabs.Name = 'Tabs'
    Tabs.Size = UDim2.new(0, 129, 0, 330)
    Tabs.Selectable = false
    Tabs.AutomaticCanvasSize = Enum.AutomaticSize.XY
    Tabs.BackgroundTransparency = 1
    Tabs.Position = UDim2.new(0.026097271591424942, 0, 0.1111111119389534, 0)
    Tabs.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Tabs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Tabs.BorderSizePixel = 0
    Tabs.CanvasSize = UDim2.new(0, 0, 0.5, 0)
    Tabs.Parent = Handler
    
    local UIListLayout = Instance.new('UIListLayout')
    UIListLayout.Padding = UDim.new(0, 4)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Tabs
    
    local ClientName = Instance.new('TextLabel')
    ClientName.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    ClientName.TextColor3 = Color3.fromRGB(255, 255, 255)
    ClientName.TextTransparency = 0
    ClientName.Text = UI_NAME
    ClientName.Name = 'ClientName'
    ClientName.Size = UDim2.new(0, 110, 0, 16)
    ClientName.AnchorPoint = Vector2.new(0, 0.5)
    ClientName.Position = UDim2.new(0.0560000017285347, 0, 0.054999999701976776, 0)
    ClientName.BackgroundTransparency = 1
    ClientName.TextXAlignment = Enum.TextXAlignment.Left
    ClientName.BorderSizePixel = 0
    ClientName.TextSize = 14
    ClientName.Parent = Handler
    
    -- Galactic Text Effect
    if GG.GalacticText then
        local UIGradient = Instance.new('UIGradient')
        UIGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, GG.GalacticColor1),
            ColorSequenceKeypoint.new(0.5, GG.GalacticColor2),
            ColorSequenceKeypoint.new(1, GG.GalacticColor1)
        }
        UIGradient.Parent = ClientName

        --  gradient loop
        task.spawn(function()
            local offset = 0
            while ClientName and ClientName.Parent do
                offset = offset + 0.015 * (GG.GalacticSpeed or 1.5)
                if offset > 1 then offset = -1 end
                UIGradient.Offset = Vector2.new(offset, 0)
                task.wait()
            end
        end)
    else
        ClientName.TextColor3 = CurrentTheme.Accent
    end
    
    local Pin = Instance.new('Frame')
    Pin.Name = 'Pin'
    Pin.Position = UDim2.new(0.026000000536441803, 0, 0.13600000739097595, 0)
    Pin.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Pin.Size = UDim2.new(0, 2, 0, 16)
    Pin.BorderSizePixel = 0
    Pin.BackgroundColor3 = CurrentTheme.Accent
    Pin.Parent = Handler
    
    local UICorner = Instance.new('UICorner')
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Pin

    -- GG.TabHighlight: a box that slides to the selected tab. The pin becomes its left edge.
    -- The box lives in a clipping frame with the size of the tab list, so it never leaves the list.
    local TabHighlight = nil
    if GG.TabHighlight then
        local TabsClip = Instance.new('Frame')
        TabsClip.Name = 'TabsClip'
        TabsClip.BackgroundTransparency = 1
        TabsClip.BorderSizePixel = 0
        TabsClip.ClipsDescendants = true
        TabsClip.Position = Tabs.Position
        TabsClip.Size = Tabs.Size
        TabsClip.ZIndex = 1
        TabsClip.Parent = Handler
        Tabs.ZIndex = 2

        TabHighlight = Instance.new('Frame')
        TabHighlight.Name = 'TabHighlight'
        TabHighlight.Size = UDim2.fromOffset(129, 38)
        TabHighlight.BackgroundColor3 = CurrentTheme.Accent
        TabHighlight.BackgroundTransparency = 0.88
        TabHighlight.BorderSizePixel = 0
        TabHighlight.Visible = false -- until a tab is selected
        TabHighlight.Parent = TabsClip

        local HighlightCorner = Instance.new('UICorner')
        HighlightCorner.CornerRadius = UDim.new(0, 5)
        HighlightCorner.Parent = TabHighlight

        Pin.AnchorPoint = Vector2.new(0, 0.5)
        Pin.Position = UDim2.new(0, 3, 0.5, 0)
        Pin.Parent = TabHighlight

        table.insert(Library._theme_hooks, function()
            TabHighlight.BackgroundColor3 = CurrentTheme.Accent
        end)
    end

    -- Slides the box to the tab with this LayoutOrder (every tab is 38 px high with 4 px between them)
    function self:move_tab_highlight(order, animate)
        if not TabHighlight then
            return
        end
        self._highlight_order = order
        TabHighlight.Visible = true

        local position = UDim2.fromOffset(0, order * 42 - Tabs.CanvasPosition.Y)
        if animate then
            TweenService:Create(TabHighlight, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = position
            }):Play()
        else
            TabHighlight.Position = position
        end
    end

    if TabHighlight then
        Tabs:GetPropertyChangedSignal('CanvasPosition'):Connect(function()
            if self._highlight_order then
                self:move_tab_highlight(self._highlight_order, false)
            end
        end)
    end
    
    local Icon = Instance.new('ImageLabel')
    Icon.ImageColor3 = CurrentTheme.Accent
    Icon.ScaleType = Enum.ScaleType.Fit
    Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Icon.AnchorPoint = Vector2.new(0, 0.5)
    Icon.Image = 'rbxassetid://107819132007001'
    Icon.BackgroundTransparency = 1
    Icon.Position = UDim2.new(0.02500000037252903, 0, 0.054999999701976776, 0)
    Icon.Name = 'Icon'
    Icon.Size = UDim2.new(0, 18, 0, 18)
    Icon.BorderSizePixel = 0
    Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Icon.Parent = Handler
    
    local Divider = Instance.new('Frame')
    Divider.Name = 'Divider'
    Divider.BackgroundTransparency = 0.5
    Divider.Position = UDim2.new(0.23499999940395355, 0, 0, 0)
    Divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Divider.Size = UDim2.new(0, 1, 0, 479)
    Divider.BorderSizePixel = 0
    Divider.BackgroundColor3 = CurrentTheme.Stroke
    Divider.Parent = Handler
    
    local Sections = Instance.new('Folder')
    Sections.Name = 'Sections'
    Sections.Parent = Handler
    
    local Minimize = Instance.new('TextButton')
    Minimize.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Minimize.TextColor3 = Color3.fromRGB(0, 0, 0)
    Minimize.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Minimize.Text = ''
    Minimize.AutoButtonColor = false
    Minimize.Name = 'Minimize'
    Minimize.BackgroundTransparency = 1
    Minimize.Position = UDim2.new(0.020057305693626404, 0, 0.02922755666077137, 0)
    Minimize.Size = UDim2.new(0, 24, 0, 24)
    Minimize.BorderSizePixel = 0
    Minimize.TextSize = 14
    Minimize.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Minimize.Parent = Handler

    ---------------------------------------------------------------
    -- Info card (bottom-left of the sidebar)
    ---------------------------------------------------------------
    -- The line under the title: GG.InfoText, or GG.InfoLink (without https://) when there is one
    local infoText = GG.InfoText
    local infoLink = (type(GG.InfoLink) == 'string' and GG.InfoLink ~= '') and GG.InfoLink or nil
    local function infoLine()
        return infoLink and linkDisplayText(infoLink) or infoText
    end

    local InfoCard = mk('Frame', {
        Name = 'InfoCard',
        Position = UDim2.fromOffset(10, 397),
        Size = UDim2.fromOffset(144, 44),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(0, 9) }, InfoCard)
    local InfoStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, InfoCard)

    local InfoDot = mk('Frame', {
        Name = 'InfoDot',
        Position = UDim2.fromOffset(10, 14),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = CurrentTheme.Accent,
        BorderSizePixel = 0,
    }, InfoCard)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, InfoDot)
    local InfoLetter = mk('TextLabel', {
        Name = 'InfoLetter',
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = contrastText(CurrentTheme.Accent),
        Text = 'i',
    }, InfoDot)

    local InfoTitle = mk('TextLabel', {
        Name = 'InfoTitle',
        Position = UDim2.fromOffset(34, 8),
        Size = UDim2.fromOffset(104, 14),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = CurrentTheme.TextPrimary,
        Text = UI_NAME .. ' ' .. VERSION,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, InfoCard)
    local InfoSub = mk('TextLabel', {
        Name = 'InfoSub',
        Position = UDim2.fromOffset(34, 23),
        Size = UDim2.fromOffset(104, 12),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextColor3 = CurrentTheme.TextSecondary,
        Text = infoLine(),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, InfoCard)

    -- GG.InfoCopyLink = true: the card is a button that copies the link (or the text). While the mouse is over it, it says
    -- so; after a click it says "Copied!" for a moment.
    local copyToken = 0
    local function showInfoLine()
        InfoSub.Text = infoLine()
        InfoSub.TextColor3 = CurrentTheme.TextSecondary
    end

    if GG.InfoCopyLink then
        local InfoButton = mk('TextButton', {
            Name = 'InfoButton',
            Text = '',
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 3,
        }, InfoCard)

        InfoButton.MouseEnter:Connect(function()
            InfoStroke.Color = CurrentTheme.Accent
            if copyToken == 0 then
                InfoSub.Text = 'Click to copy'
                InfoSub.TextColor3 = CurrentTheme.Accent
            end
        end)
        InfoButton.MouseLeave:Connect(function()
            InfoStroke.Color = CurrentTheme.Stroke
            if copyToken == 0 then
                showInfoLine()
            end
        end)
        InfoButton.MouseButton1Click:Connect(function()
            local content = infoLink or infoText
            if not setclipboard then
                Library.Notify.Info('Copy', 'This executor cannot copy. ' .. content, 6)
                return
            end
            setclipboard(content)

            copyToken += 1
            local token = copyToken
            InfoSub.Text = 'Copied!'
            InfoSub.TextColor3 = CurrentTheme.Accent
            task.delay(1.5, function()
                if copyToken == token then
                    copyToken = 0
                    showInfoLine()
                end
            end)
        end)
    end

    -- Library.SetInfo(text, link) changes the line (link is optional; nil keeps the current one, false removes it)
    function Library.SetInfo(text, link)
        if text ~= nil then
            infoText = tostring(text)
        end
        if link == false then
            infoLink = nil
        elseif type(link) == 'string' and link ~= '' then
            infoLink = link
        end
        if copyToken == 0 then
            showInfoLine()
        end
    end

    ---------------------------------------------------------------
    -- Key hint: [*] [Insert] to toggle UI
    ---------------------------------------------------------------
    local KEY_CHIP_X = 36
    local function keyChipWidth(text)
        return TextService:GetTextSize(text, 10, Enum.Font.GothamMedium, Vector2.new(1000, 100)).X + 14
    end
    local rebindable = GG.ToggleKeyRebind == true
    local toggleKeyName = toggleKeysLabel(Library._toggle_keys)
    local keyWidth = keyChipWidth(toggleKeyName)

    local function makeChip(text, x, width, clickable)
        local properties = {
            Name = 'KeyChip',
            Text = text,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = CurrentTheme.TextPrimary,
            BackgroundColor3 = CurrentTheme.Card,
            Position = UDim2.fromOffset(x, 452),
            Size = UDim2.fromOffset(width, 18),
            BorderSizePixel = 0,
        }
        if clickable then
            properties.AutoButtonColor = false
        end
        local chip = mk(clickable and 'TextButton' or 'TextLabel', properties, Handler)
        mk('UICorner', { CornerRadius = UDim.new(0, 5) }, chip)
        return chip
    end

    local StarChip = makeChip('*', 14, 18)
    local KeyChip = makeChip(toggleKeyName, KEY_CHIP_X, keyWidth, rebindable)
    local HintLabel = mk('TextLabel', {
        Name = 'KeyHint',
        Text = 'to toggle UI',
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = CurrentTheme.TextSecondary,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(KEY_CHIP_X + keyWidth + 6, 452),
        Size = UDim2.fromOffset(60, 18),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Handler)

    -- The text of the key chip, and the hint after it, follow the key that is chosen
    local function refreshKeyChip(text)
        local width = keyChipWidth(text)
        KeyChip.Text = text
        KeyChip.Size = UDim2.fromOffset(width, 18)
        HintLabel.Position = UDim2.fromOffset(KEY_CHIP_X + width + 6, 452)
    end

    Library._on_toggle_key = function()
        refreshKeyChip(toggleKeysLabel(Library._toggle_keys))
    end
    -- (the cleanup of this is in the handler of scale-and-drag.lua that runs when the window is removed: self._ui does not
    -- exist yet at this point, so self:removed cannot be used here)

    -- GG.ToggleKeyRebind: click the key, press another one. Escape (or a click anywhere else) cancels, and so do 8 seconds
    -- without a key.
    if rebindable then
        local capturing = false
        local captureToken = 0

        local function stopCapture()
            if not capturing then
                return
            end
            capturing = false
            captureToken += 1
            Library._capturing_toggle_key = false
            -- the key that ends the capture reaches the other listeners too: it must not toggle the window as well
            Library._toggle_key_block = os.clock() + 0.3
            Connections:disconnect('toggle_key_capture')
            KeyChip.TextColor3 = CurrentTheme.TextPrimary
            refreshKeyChip(toggleKeysLabel(Library._toggle_keys))
        end

        local function startCapture()
            if capturing then
                stopCapture()
                return
            end
            capturing = true
            captureToken += 1
            local token = captureToken
            Library._capturing_toggle_key = true
            KeyChip.TextColor3 = CurrentTheme.Accent
            refreshKeyChip('Press a key...')

            Connections['toggle_key_capture'] = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    local corner, size = KeyChip.AbsolutePosition, KeyChip.AbsoluteSize
                    local onChip = input.Position.X >= corner.X and input.Position.X <= corner.X + size.X
                        and input.Position.Y >= corner.Y and input.Position.Y <= corner.Y + size.Y
                    if not onChip then
                        stopCapture()
                    end
                    return
                end
                if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
                    return
                end
                if input.KeyCode == Enum.KeyCode.Escape then
                    stopCapture()
                    return
                end

                local key = input.KeyCode
                stopCapture()
                Library.SetToggleKey(key)
                Library.Notify.Info('Toggle key', 'Press ' .. key.Name .. ' to show or hide the window', 3)
            end)

            task.delay(8, function()
                if capturing and captureToken == token then
                    stopCapture()
                end
            end)
        end

        KeyChip.MouseButton1Click:Connect(startCapture)
        KeyChip.MouseEnter:Connect(function()
            if not capturing then
                KeyChip.TextColor3 = CurrentTheme.Accent
            end
        end)
        KeyChip.MouseLeave:Connect(function()
            if not capturing then
                KeyChip.TextColor3 = CurrentTheme.TextPrimary
            end
        end)
    end
    ---------------------------------------------------------------
    -- "Show watermark" pill (bottom-right of the window)
    ---------------------------------------------------------------
    local Pill = mk('TextButton', {
        Name = 'WatermarkPill',
        Text = '',
        AutoButtonColor = false,
        Visible = GG.Watermark ~= false,  -- GG.Watermark = false removes the button
        ZIndex = 5,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -12, 1, -8),
        Size = UDim2.fromOffset(140, 28),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(0, 9) }, Pill)
    local PillStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Pill)
    local PillIcon = mk('ImageLabel', {
        Name = 'PillIcon',
        Position = UDim2.fromOffset(8, 6),
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
    }, Pill)
    -- Shows the same image as the watermark (GG.WatermarkIcon)
    local function refreshPillIcon()
        PillIcon.Visible = applyIcon(PillIcon, GG.WatermarkIcon, nil)
    end
    refreshPillIcon()
    Library._refresh_pill_icon = refreshPillIcon
    local PillText = mk('TextLabel', {
        Name = 'PillText',
        Position = UDim2.fromOffset(28, 0),
        Size = UDim2.fromOffset(76, 28),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = CurrentTheme.TextPrimary,
        Text = 'Show watermark',
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Pill)

    local PillTrack = mk('Frame', {
        Name = 'PillTrack',
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(26, 14),
        BackgroundColor3 = CurrentTheme.ToggleOff,
        BorderSizePixel = 0,
    }, Pill)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, PillTrack)
    local PillKnob = mk('Frame', {
        Name = 'PillKnob',
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 2, 0.5, 0),
        Size = UDim2.fromOffset(10, 10),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, PillTrack)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, PillKnob)

    local function paintPill(state)
        TweenService:Create(PillTrack, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            BackgroundColor3 = state and CurrentTheme.Accent or CurrentTheme.ToggleOff,
        }):Play()
        TweenService:Create(PillKnob, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = state and UDim2.new(1, -12, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
        }):Play()
    end
    Library._paint_watermark_pill = paintPill

    -- The whole pill is the button
    Pill.MouseButton1Click:Connect(function()
        Library.SetWatermark(not Library._watermark_on)
    end)

    -- Repaint the extra pieces when the theme changes
    table.insert(Library._theme_hooks, function()
        InfoCard.BackgroundColor3 = CurrentTheme.ModuleBackground
        InfoStroke.Color = CurrentTheme.Stroke
        InfoDot.BackgroundColor3 = CurrentTheme.Accent
        InfoLetter.TextColor3 = contrastText(CurrentTheme.Accent)
        InfoTitle.TextColor3 = CurrentTheme.TextPrimary
        InfoSub.TextColor3 = CurrentTheme.TextSecondary
        StarChip.BackgroundColor3 = CurrentTheme.Card
        StarChip.TextColor3 = CurrentTheme.TextPrimary
        KeyChip.BackgroundColor3 = CurrentTheme.Card
        KeyChip.TextColor3 = CurrentTheme.TextPrimary
        HintLabel.TextColor3 = CurrentTheme.TextSecondary
        Pill.BackgroundColor3 = CurrentTheme.ModuleBackground
        PillStroke.Color = CurrentTheme.Stroke
        PillText.TextColor3 = CurrentTheme.TextPrimary
        paintPill(Library._watermark_on)
    end)
    
    local UIScale = Instance.new('UIScale')
    UIScale.Parent = Container    
    
    self._ui = MainGui
    Library._ui = MainGui  --  colorpicker 

    local function on_drag(input: InputObject, process: boolean)
        local handle = Library._resize_handle
        if handle and handle.Parent then
            local corner, size = handle.AbsolutePosition, handle.AbsoluteSize
            if input.Position.X >= corner.X and input.Position.X <= corner.X + size.X
                and input.Position.Y >= corner.Y and input.Position.Y <= corner.Y + size.Y then
                return
            end
        end

        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
            self._dragging = true
            self._drag_start = input.Position
            self._container_position = Container.Position

            Connections['container_input_ended'] = input.Changed:Connect(function()
                if input.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                Connections:disconnect('container_input_ended')
                self._dragging = false
            end)
        end
    end

    local function update_drag(input: any)
        local delta = input.Position - self._drag_start
        local position = UDim2.new(self._container_position.X.Scale, self._container_position.X.Offset + delta.X, self._container_position.Y.Scale, self._container_position.Y.Offset + delta.Y)

        TweenService:Create(Container, TweenInfo.new(0.2), {
            Position = position
        }):Play()
    end

    local function drag(input: InputObject, process: boolean)
        if not self._dragging then
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            update_drag(input)
        end
    end

    Connections['container_input_began'] = Container.InputBegan:Connect(on_drag)
    Connections['input_changed'] = UserInputService.InputChanged:Connect(drag)

    self:removed(function()
        self._ui = nil
        Connections:disconnect_all()
        if Library._floating_gui then
            Library._floating_gui:Destroy()
            Library._floating_gui = nil
        end
        Notify.ResetDynamic()
        Library.DestroyArrayList()
        Library._on_toggle_key = nil
        Library._capturing_toggle_key = false
    end)

    ---------------------------------------------------------------
    -- Image background
    --   GG.ImageBackground = "rbxassetid://..." / image URL / ""   (empty = none)
    --   GG.ImageBackgroundStyle = Stretch | Fit | Crop | Tile | FadeLeft | FadeRight | FadeTop | FadeBottom
    --   GG.ImageBackgroundTransparency = 0..1
    ---------------------------------------------------------------
    local BgImage = nil
    local BgGradient = nil

    local BG_STYLES = {
        Stretch = { scale = Enum.ScaleType.Stretch },
        Fit = { scale = Enum.ScaleType.Fit },
        Crop = { scale = Enum.ScaleType.Crop },
        Tile = { scale = Enum.ScaleType.Tile },
        FadeLeft = { scale = Enum.ScaleType.Crop, rotation = 0 },
        FadeRight = { scale = Enum.ScaleType.Crop, rotation = 180 },
        FadeTop = { scale = Enum.ScaleType.Crop, rotation = 90 },
        FadeBottom = { scale = Enum.ScaleType.Crop, rotation = 270 },
    }

    function Library.SetImageBackground(image, style, transparency)
        GG.ImageBackground = image or ""
        if style then GG.ImageBackgroundStyle = style end
        if transparency ~= nil then GG.ImageBackgroundTransparency = transparency end

        local content = resolveImageContent(GG.ImageBackground)
        if not content then
            if BgImage then BgImage.Visible = false end
            return false
        end

        if not BgImage then
            -- ZIndex 0 keeps it behind everything inside the window
            BgImage = mk('ImageLabel', {
                Name = 'ImageBackground',
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 0,
            }, Container)
            BgGradient = mk('UIGradient', {
                Enabled = false,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0),
                }),
            }, BgImage)
        end

        local definition = BG_STYLES[GG.ImageBackgroundStyle] or BG_STYLES.Crop
        BgImage.Image = content
        BgImage.ScaleType = definition.scale
        BgImage.TileSize = UDim2.fromOffset(128, 128)
        BgImage.ImageTransparency = math.clamp(tonumber(GG.ImageBackgroundTransparency) or 0.7, 0, 1)
        BgGradient.Enabled = definition.rotation ~= nil
        BgGradient.Rotation = definition.rotation or 0
        BgImage.Visible = true
        return true
    end

    function self:SetImageBackground(image, style, transparency)
        return Library.SetImageBackground(image, style, transparency)
    end

    local initialBackground = (GG.ImageBackground ~= "" and GG.ImageBackground) or GG.BackgroundImage or ""
    Library.SetImageBackground(initialBackground)

    ---------------------------------------------------------------
    -- Dialog (modal window with icon, title, text and buttons)
    --   Window:Dialog({ Icon, IconThemed, Title, Content, Dismissible, Buttons = {
    --       { Title, Icon, Variant = "Primary" | "Secondary" | "Destructive" | "Tertiary", Callback, Close = true } } })
    ---------------------------------------------------------------
    function self:Dialog(config)
        config = config or {}
        local T = CurrentTheme
        local closed = false
        local accentB = T.Accent:Lerp(Color3.fromRGB(139, 92, 246), 0.55)

        local Overlay = mk('TextButton', {
            Name = 'DialogOverlay',
            Text = '',
            AutoButtonColor = false,
            Position = UDim2.new(0, 0, 0, -100),
            Size = UDim2.new(1, 0, 1, 100),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 100,
        }, MainGui)

        local Card = mk('Frame', {
            Name = 'DialogCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 50),
            Size = UDim2.new(0, 300, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = T.ModuleBackground,
            BorderSizePixel = 0,
            ZIndex = 101,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, Card)
        mk('UIStroke', { Color = T.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)
        local CardScale = mk('UIScale', { Scale = 0.92 }, Card)
        local targetScale = math.clamp((workspace.CurrentCamera.ViewportSize.X - 24) / 324, 0.6, 1)
        mk('UIPadding', {
            PaddingTop = UDim.new(0, 18),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 18),
        }, Card)
        mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)

        -- Header: icon + title
        local Header = mk('Frame', {
            Name = 'DialogHeader',
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 24),
            LayoutOrder = 1,
        }, Card)

        local titleX = 0
        if config.Icon ~= nil and config.Icon ~= '' then
            local DialogIcon = mk('ImageLabel', {
                Name = 'DialogIcon',
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                BackgroundTransparency = 1,
                ZIndex = 102,
            }, Header)
            if applyIcon(DialogIcon, config.Icon, config.IconThemed and T.Accent or nil) then
                titleX = 30
            else
                DialogIcon:Destroy()
            end
        end

        mk('TextLabel', {
            Name = 'DialogTitle',
            Position = UDim2.fromOffset(titleX, 0),
            Size = UDim2.new(1, -titleX, 1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(config.Title or 'Dialog'),
            ZIndex = 102,
        }, Header)

        if config.Content and config.Content ~= '' then
            mk('TextLabel', {
                Name = 'DialogContent',
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Font = Enum.Font.Gotham,
                TextSize = 12,
                TextColor3 = T.TextSecondary,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Text = tostring(config.Content),
                LayoutOrder = 2,
                ZIndex = 102,
            }, Card)
        end

        local Row = mk('Frame', {
            Name = 'DialogButtons',
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            LayoutOrder = 3,
        }, Card)
        mk('UIListLayout', {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, Row)

        local dialog = {}

        local function close()
            if closed then return end
            closed = true
            TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
            local out = TweenService:Create(CardScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.92 })
            out:Play()
            out.Completed:Once(function()
                Overlay:Destroy()
            end)
        end
        dialog.Close = close
        dialog.Destroy = close
        dialog.Overlay = Overlay

        local buttons = config.Buttons
        if type(buttons) ~= 'table' or #buttons == 0 then
            buttons = { { Title = 'OK', Variant = 'Primary' } }
        end

        for index, info in ipairs(buttons) do
            local variant = info.Variant or (index == 1 and 'Primary' or 'Secondary')
            local background, foreground = T.Card, T.TextPrimary
            local backgroundTransparency = 0
            local useStroke, useGradient = true, false

            if variant == 'Primary' then
                background, foreground = Color3.new(1, 1, 1), contrastText(T.Accent)
                useStroke, useGradient = false, true
            elseif variant == 'Destructive' then
                background, foreground = Color3.fromRGB(240, 85, 85), Color3.new(1, 1, 1)
                useStroke = false
            elseif variant == 'Tertiary' then
                backgroundTransparency, foreground = 1, T.TextSecondary
                useStroke = false
            end

            local Button = mk('TextButton', {
                Name = 'DialogButton',
                Text = '',
                AutoButtonColor = false,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = background,
                BackgroundTransparency = backgroundTransparency,
                BorderSizePixel = 0,
                LayoutOrder = index,
                ZIndex = 102,
            }, Row)
            mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Button)
            mk('UIPadding', { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Button)
            if useStroke then
                mk('UIStroke', { Color = T.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Button)
            end
            if useGradient then
                mk('UIGradient', { Color = ColorSequence.new(T.Accent, accentB) }, Button)
            end

            local Inner = mk('Frame', {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                ZIndex = 103,
            }, Button)
            mk('UIListLayout', {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, Inner)

            if info.Icon ~= nil and info.Icon ~= '' then
                local ButtonIcon = mk('ImageLabel', {
                    Name = 'ButtonIcon',
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundTransparency = 1,
                    ImageColor3 = foreground,
                    LayoutOrder = 1,
                    ZIndex = 104,
                }, Inner)
                if not applyIcon(ButtonIcon, info.Icon) then
                    ButtonIcon:Destroy()
                end
            end

            mk('TextLabel', {
                Name = 'ButtonText',
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = foreground,
                Text = tostring(info.Title or 'Button'),
                LayoutOrder = 2,
                ZIndex = 104,
            }, Inner)

            Button.MouseEnter:Connect(function()
                if variant == 'Primary' or variant == 'Destructive' then
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundTransparency = 0.12 }):Play()
                elseif variant == 'Tertiary' then
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundTransparency = 0.6 }):Play()
                else
                    TweenService:Create(Button, TweenInfo.new(0.15), { BackgroundColor3 = T.Card:Lerp(T.Accent, 0.15) }):Play()
                end
            end)
            Button.MouseLeave:Connect(function()
                TweenService:Create(Button, TweenInfo.new(0.15), {
                    BackgroundTransparency = backgroundTransparency,
                    BackgroundColor3 = background,
                }):Play()
            end)

            Button.MouseButton1Click:Connect(function()
                if info.Callback then
                    local ok, err = pcall(info.Callback)
                    if not ok then
                        warn('[Sora x Hikaru] dialog callback error:', err)
                    end
                end
                if info.Close ~= false then
                    close()
                end
            end)
        end

        Overlay.MouseButton1Click:Connect(function()
            if config.Dismissible then
                close()
            end
        end)

        TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 0.45 }):Play()
        TweenService:Create(CardScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = targetScale }):Play()

        return dialog
    end

    ---------------------------------------------------------------
    -- Progress bar (small card in the top-right corner of the window)
    --   Tab:ProgressBar({ Title, Desc, Icon, Value = { Min, Max, Default },
    --       Callback(value), OnComplete(), AutoHide = true, HideDelay = 1.5, Closable = true, Visible = true })
    --   Methods: Set, Increment, Get, SetTitle, SetDesc, SetRange, Run(seconds), Stop, Reset, Show, Hide, Destroy
    ---------------------------------------------------------------
    local ProgressHolder = mk('Frame', {
        Name = 'ProgressHolder',
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 42),
        Size = UDim2.new(0, 214, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ZIndex = 20,
    }, Handler)
    mk('UIListLayout', {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
    }, ProgressHolder)
    local progressOrder = 0

    local function createProgressBar(settings)
        settings = settings or {}
        local T = CurrentTheme
        local valueConfig = settings.Value or {}
        local minValue = tonumber(valueConfig.Min) or 0
        local maxValue = tonumber(valueConfig.Max) or 100
        local value = math.clamp(tonumber(valueConfig.Default) or minValue, minValue, maxValue)
        local completed = false
        local runToken = 0
        local destroyed = false
        local autoHide = settings.AutoHide ~= false
        local hideDelay = tonumber(settings.HideDelay) or 1.5
        progressOrder += 1

        local Card = mk('CanvasGroup', {
            Name = 'ProgressCard',
            Size = UDim2.new(0, 214, 0, 54),
            BackgroundColor3 = T.ModuleBackground,
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            GroupTransparency = 1,
            LayoutOrder = progressOrder,
            Visible = settings.Visible ~= false,
            ZIndex = 21,
        }, ProgressHolder)
        mk('UICorner', { CornerRadius = UDim.new(0, 10) }, Card)
        mk('UIStroke', { Color = T.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)

        local titleX = 12
        if settings.Icon ~= nil and settings.Icon ~= '' then
            local CardIcon = mk('ImageLabel', {
                Name = 'ProgressIcon',
                Position = UDim2.fromOffset(10, 7),
                Size = UDim2.fromOffset(14, 14),
                BackgroundTransparency = 1,
                ImageColor3 = T.Accent,
            }, Card)
            if applyIcon(CardIcon, settings.Icon) then
                titleX = 30
            else
                CardIcon:Destroy()
            end
        end

        local TitleLabel = mk('TextLabel', {
            Name = 'ProgressTitle',
            Position = UDim2.fromOffset(titleX, 7),
            Size = UDim2.new(1, -(titleX + 62), 0, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(settings.Title or 'Progress'),
        }, Card)

        local PercentLabel = mk('TextLabel', {
            Name = 'ProgressPercent',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -28, 0, 7),
            Size = UDim2.fromOffset(40, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Right,
            Text = '0%',
        }, Card)

        local CloseButton = mk('TextButton', {
            Name = 'ProgressClose',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, 7),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            Text = 'X',
            AutoButtonColor = false,
            Visible = settings.Closable ~= false,
        }, Card)

        local DescLabel = mk('TextLabel', {
            Name = 'ProgressDesc',
            Position = UDim2.fromOffset(12, 23),
            Size = UDim2.new(1, -24, 0, 12),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(settings.Desc or ''),
        }, Card)

        local Track = mk('Frame', {
            Name = 'ProgressTrack',
            Position = UDim2.fromOffset(12, 40),
            Size = UDim2.new(1, -24, 0, 6),
            BackgroundColor3 = T.Card,
            BorderSizePixel = 0,
        }, Card)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Track)

        local Fill = mk('Frame', {
            Name = 'ProgressFill',
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
        }, Track)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Fill)
        mk('UIGradient', { Color = ColorSequence.new(T.Accent, T.AccentHover or T.Accent) }, Fill)

        local manager = {}

        local function render()
            local fraction = (maxValue == minValue) and 1 or math.clamp((value - minValue) / (maxValue - minValue), 0, 1)
            PercentLabel.Text = string.format('%d%%', math.floor(fraction * 100 + 0.5))
            TweenService:Create(Fill, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(fraction, 0, 1, 0),
            }):Play()
        end

        function manager:Show()
            if destroyed then return end
            Card.Visible = true
            TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 0 }):Play()
        end

        function manager:Hide()
            if destroyed then return end
            local fade = TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 1 })
            fade:Play()
            fade.Completed:Once(function()
                if not destroyed then
                    Card.Visible = false
                end
            end)
        end

        function manager:Destroy()
            destroyed = true
            runToken += 1
            Card:Destroy()
        end

        function manager:Set(newValue)
            if destroyed then return end
            value = math.clamp(tonumber(newValue) or value, minValue, maxValue)
            render()

            if settings.Callback then
                pcall(settings.Callback, value)
            end

            if value >= maxValue then
                if not completed then
                    completed = true
                    if settings.OnComplete then
                        pcall(settings.OnComplete)
                    end
                    if autoHide then
                        task.delay(hideDelay, function()
                            if completed and not destroyed then
                                manager:Hide()
                            end
                        end)
                    end
                end
            else
                completed = false
            end
        end

        function manager:Increment(amount)
            manager:Set(value + (tonumber(amount) or 1))
        end

        function manager:Get()
            return value
        end

        function manager:SetTitle(text)
            TitleLabel.Text = tostring(text)
        end

        function manager:SetDesc(text)
            DescLabel.Text = tostring(text)
        end

        function manager:SetRange(newMin, newMax)
            minValue = tonumber(newMin) or minValue
            maxValue = tonumber(newMax) or maxValue
            manager:Set(value)
        end

        -- Fill the bar up to the max over `seconds`
        function manager:Run(seconds)
            runToken += 1
            local token = runToken
            local startValue = value
            local duration = math.max(tonumber(seconds) or 5, 0.1)
            manager:Show()
            task.spawn(function()
                local elapsed = 0
                while token == runToken and not destroyed and elapsed < duration do
                    elapsed += task.wait(0.05)
                    manager:Set(startValue + (maxValue - startValue) * math.min(elapsed / duration, 1))
                end
            end)
        end

        function manager:Stop()
            runToken += 1
        end

        function manager:Reset()
            runToken += 1
            completed = false
            value = minValue
            render()
            manager:Show()
        end

        CloseButton.MouseButton1Click:Connect(function()
            runToken += 1
            manager:Hide()
        end)

        render()
        if Card.Visible then
            TweenService:Create(Card, TweenInfo.new(0.25), { GroupTransparency = 0 }):Play()
        end
        if value >= maxValue then
            completed = true
        end

        return manager
    end

    function self:ProgressBar(settings)
        return createProgressBar(settings)
    end

    ---------------------------------------------------------------
    -- Search: circle button in the top-right corner of the window (Ctrl+F)
    -- Finds modules and their controls by name, then jumps to them.
    -- GG.Search = false hides it, GG.SearchKey changes the key used with Ctrl.
    ---------------------------------------------------------------
    local SEARCH_MAX_RESULTS = 30
    local SEARCH_ROW_HEIGHT = 38

    -- Shown on the right of a result, taken from the control's instance name
    local CONTROL_KINDS = {
        Checkbox = "Toggle",
        MiniToggle = "Toggle",
        Slider = "Slider",
        RangeSlider = "Range",
        Dropdown = "Dropdown",
        Button = "Button",
        ColorPickerRow = "Color",
        Paragraph = "Text",
        Text = "Text",
        TextLabel = "Input",
        OuterFrame = "Divider",
    }

    local SearchButton = mk('TextButton', {
        Name = 'SearchButton',
        Text = '',
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 4),
        Size = UDim2.fromOffset(28, 28),
        BackgroundColor3 = CurrentTheme.Card,
        BorderSizePixel = 0,
        Visible = GG.Search ~= false,
        ZIndex = 45,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(1, 0) }, SearchButton)
    local SearchButtonStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, SearchButton)

    local SearchIcon = mk('ImageLabel', {
        Name = 'SearchIcon',
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(14, 14),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 46,
    }, SearchButton)
    if not applyIcon(SearchIcon, 'search') then
        -- The Lucide library could not be loaded: show an emoji instead
        SearchIcon.Visible = false
        mk('TextLabel', {
            Name = 'SearchFallback',
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = '\240\159\148\141',
            TextSize = 13,
            ZIndex = 46,
        }, SearchButton)
    end

    local SearchPanel = mk('Frame', {
        Name = 'SearchPanel',
        Visible = false,
        Active = true, -- also stops the window drag while using the panel
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 38),
        Size = UDim2.fromOffset(280, 58),
        BackgroundColor3 = CurrentTheme.ModuleBackground,
        BackgroundTransparency = 0.02,
        BorderSizePixel = 0,
        ZIndex = 40,
    }, Handler)
    mk('UICorner', { CornerRadius = UDim.new(0, 12) }, SearchPanel)
    local SearchPanelStroke = mk('UIStroke', {
        Color = CurrentTheme.Stroke,
        Thickness = 1.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, SearchPanel)

    local SearchBox = mk('TextBox', {
        Name = 'SearchBox',
        Position = UDim2.fromOffset(10, 10),
        Size = UDim2.new(1, -20, 0, 30),
        BackgroundColor3 = CurrentTheme.Card,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = CurrentTheme.TextPrimary,
        PlaceholderText = 'Search modules and functions...',
        PlaceholderColor3 = CurrentTheme.TextSecondary,
        Text = '',
        TextXAlignment = Enum.TextXAlignment.Left,
    }, SearchPanel)
    mk('UICorner', { CornerRadius = UDim.new(0, 8) }, SearchBox)
    mk('UIPadding', { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, SearchBox)

    local SearchResults = mk('ScrollingFrame', {
        Name = 'SearchResults',
        Position = UDim2.fromOffset(10, 48),
        Size = UDim2.new(1, -20, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = CurrentTheme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, SearchPanel)
    mk('UIListLayout', { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, SearchResults)

    local searchOpen = false

    local function paintSearchButton(active)
        SearchButton.BackgroundColor3 = active and CurrentTheme.Accent or CurrentTheme.Card
        SearchIcon.ImageColor3 = active and contrastText(CurrentTheme.Accent) or CurrentTheme.TextSecondary
    end
    paintSearchButton(false)

    local function isInside(guiObject, position)
        local topLeft, size = guiObject.AbsolutePosition, guiObject.AbsoluteSize
        return position.X >= topLeft.X and position.X <= topLeft.X + size.X
            and position.Y >= topLeft.Y and position.Y <= topLeft.Y + size.Y
    end

    local function closeSearch()
        if not searchOpen then
            return
        end
        searchOpen = false
        SearchPanel.Visible = false
        SearchBox:ReleaseFocus()
        paintSearchButton(false)
        Connections:disconnect('search_outside')
    end

    -- First text found inside a control (its title), looking at children in creation order
    local function findTitle(instance)
        if (instance:IsA('TextLabel') or instance:IsA('TextButton')) and instance.Text ~= '' then
            return (string.gsub(instance.Text, '^%s+', ''))
        end
        for _, child in ipairs(instance:GetChildren()) do
            local title = findTitle(child)
            if title then
                return title
            end
        end
        return nil
    end

    -- Every module and control of every tab, in the order they appear in the UI
    local function buildSearchIndex()
        local entries = {}

        for _, tabManager in ipairs(self._tabs or {}) do
            local tabTitle = findTitle(tabManager.Frame) or 'Tab'

            for _, moduleManager in ipairs(tabManager.Modules or {}) do
                local frame = moduleManager.Frame
                local header = frame and frame:FindFirstChild('Header')
                local nameLabel = header and header:FindFirstChild('ModuleName')
                local descriptionLabel = header and header:FindFirstChild('Description')
                local moduleTitle = nameLabel and nameLabel.Text or ''

                if moduleTitle ~= '' then
                    table.insert(entries, {
                        Kind = 'Module',
                        Title = moduleTitle,
                        Context = tabTitle,
                        Detail = descriptionLabel and descriptionLabel.Text or '',
                        Tab = tabManager,
                        Module = moduleManager,
                        Target = frame,
                    })

                    local options = frame:FindFirstChild('Options')
                    for _, control in ipairs(options and options:GetChildren() or {}) do
                        local title = control:IsA('GuiObject') and findTitle(control) or nil
                        if title and title ~= '' then
                            table.insert(entries, {
                                Kind = CONTROL_KINDS[control.Name] or 'Control',
                                Title = title,
                                Context = tabTitle .. '  >  ' .. moduleTitle,
                                Detail = '',
                                Tab = tabManager,
                                Module = moduleManager,
                                Target = control,
                            })
                        end
                    end
                end
            end
        end

        return entries
    end

    -- All words of the query must appear in the title, tab, module or description
    local function searchEntries(query)
        local terms = {}
        for term in string.gmatch(string.lower(query), '%S+') do
            table.insert(terms, term)
        end

        local scored = {}
        for order, entry in ipairs(buildSearchIndex()) do
            local title = string.lower(entry.Title)
            local haystack = title .. ' ' .. string.lower(entry.Context) .. ' ' .. string.lower(entry.Detail)

            local matches = (#terms > 0) or entry.Kind == 'Module' -- empty query lists the modules only
            for _, term in ipairs(terms) do
                if not string.find(haystack, term, 1, true) then
                    matches = false
                    break
                end
            end

            if matches then
                local score = 0
                local first = terms[1]
                if first then
                    if title == first then
                        score = 3
                    elseif string.sub(title, 1, #first) == first then
                        score = 2
                    elseif string.find(title, first, 1, true) then
                        score = 1
                    end
                end
                if entry.Kind == 'Module' then
                    score += 0.5
                end
                table.insert(scored, { entry = entry, score = score, order = order })
            end
        end

        table.sort(scored, function(left, right)
            if left.score ~= right.score then
                return left.score > right.score
            end
            return left.order < right.order
        end)

        local results = {}
        for index = 1, math.min(#scored, SEARCH_MAX_RESULTS) do
            results[index] = scored[index].entry
        end
        return results
    end

    -- Brief accent outline that fades out
    local function highlightTarget(target)
        local outline = mk('UIStroke', {
            Color = CurrentTheme.Accent,
            Thickness = 2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, target)
        local fade = TweenService:Create(outline, TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
        })
        fade:Play()
        fade.Completed:Once(function()
            outline:Destroy()
        end)
    end

    local function scrollToTarget(tabManager, target)
        local section = target:IsDescendantOf(tabManager.LeftSection) and tabManager.LeftSection or tabManager.RightSection
        local scale = math.max(UIScale.Scale, 0.01)
        local offset = (target.AbsolutePosition.Y - section.AbsolutePosition.Y) / scale + section.CanvasPosition.Y - 8
        section.CanvasPosition = Vector2.new(0, math.max(0, offset))
    end

    local function goToEntry(entry)
        local tabManager = entry.Tab
        if tabManager._destroyed or not entry.Target.Parent then
            return
        end

        closeSearch()
        tabManager:Select()

        task.spawn(function()
            task.wait(0.05) -- let the layout settle after the tab became visible
            if not entry.Target.Parent then
                return
            end

            scrollToTarget(tabManager, entry.Target)
            highlightTarget(entry.Target)

            -- Controls are clipped while their module is off. We never switch it for the user,
            -- because the module toggle also runs the module's callback.
            if entry.Kind ~= 'Module' and not entry.Module._state then
                Library.Notify.Info('Search', string.format('"%s" is inside "%s". Turn that module on to show it.', entry.Title, entry.Context), 4)
            end
        end)
    end

    local function renderResults()
        for _, child in ipairs(SearchResults:GetChildren()) do
            if child:IsA('GuiObject') then
                child:Destroy()
            end
        end

        local results = searchEntries(SearchBox.Text)
        local listHeight

        if #results == 0 then
            mk('TextLabel', {
                Name = 'Description', -- recolored with the secondary text color on theme changes
                Size = UDim2.new(1, 0, 0, 26),
                BackgroundTransparency = 1,
                Font = Enum.Font.Gotham,
                TextSize = 11,
                TextColor3 = CurrentTheme.TextSecondary,
                Text = 'No matches',
            }, SearchResults)
            listHeight = 26
        else
            for index, entry in ipairs(results) do
                local Row = mk('TextButton', {
                    Name = 'SearchResult',
                    Text = '',
                    AutoButtonColor = false,
                    Size = UDim2.new(1, -6, 0, SEARCH_ROW_HEIGHT),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    LayoutOrder = index,
                }, SearchResults)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Row)

                mk('TextLabel', {
                    Name = 'ResultTitle',
                    Position = UDim2.fromOffset(10, 4),
                    Size = UDim2.new(1, -84, 0, 16),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 12,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.Title,
                }, Row)
                mk('TextLabel', {
                    Name = 'Description',
                    Position = UDim2.fromOffset(10, 21),
                    Size = UDim2.new(1, -20, 0, 13),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.Context,
                }, Row)
                mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -8, 0, 5),
                    Size = UDim2.fromOffset(62, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 9,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = entry.Kind,
                }, Row)

                Row.MouseEnter:Connect(function()
                    TweenService:Create(Row, TweenInfo.new(0.12), { BackgroundTransparency = 0.05 }):Play()
                end)
                Row.MouseLeave:Connect(function()
                    TweenService:Create(Row, TweenInfo.new(0.12), { BackgroundTransparency = 0.4 }):Play()
                end)
                Row.MouseButton1Click:Connect(function()
                    goToEntry(entry)
                end)
            end
            listHeight = #results * (SEARCH_ROW_HEIGHT + 4)
        end

        local visibleHeight = math.min(listHeight, 250)
        SearchResults.Size = UDim2.new(1, -20, 0, visibleHeight)
        SearchResults.CanvasPosition = Vector2.new(0, 0)
        SearchPanel.Size = UDim2.fromOffset(280, 58 + visibleHeight + 8)
    end

    local function openSearch(query)
        if searchOpen then
            if query then
                SearchBox.Text = query
            end
            return
        end

        searchOpen = true
        Library.CloseNotificationHistory()
        SearchBox.Text = query or ''
        renderResults()
        SearchPanel.Visible = true
        paintSearchButton(true)

        -- Click or tap outside the panel closes it
        Connections['search_outside'] = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            if not isInside(SearchPanel, input.Position) and not isInside(SearchButton, input.Position) then
                closeSearch()
            end
        end)

        task.defer(function()
            if searchOpen then
                SearchBox:CaptureFocus()
            end
        end)
    end

    SearchBox:GetPropertyChangedSignal('Text'):Connect(function()
        if searchOpen then
            renderResults()
        end
    end)

    -- Enter jumps to the first result
    SearchBox.FocusLost:Connect(function(enterPressed)
        if enterPressed and searchOpen then
            local first = searchEntries(SearchBox.Text)[1]
            if first then
                goToEntry(first)
            end
        end
    end)

    SearchButton.MouseButton1Click:Connect(function()
        if searchOpen then
            closeSearch()
        else
            openSearch()
        end
    end)

    Connections['search_keys'] = UserInputService.InputBegan:Connect(function(input, processed)
        if input.KeyCode == Enum.KeyCode.Escape and searchOpen then
            closeSearch()
            return
        end

        if processed or GG.Search == false or not self._ui_open or not MainGui.Enabled then
            return
        end

        local searchKey = GG.SearchKey or Enum.KeyCode.F
        local controlDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
        if input.KeyCode == searchKey and controlDown then
            openSearch()
        end
    end)

    table.insert(Library._theme_hooks, function()
        SearchButtonStroke.Color = CurrentTheme.Stroke
        SearchPanelStroke.Color = CurrentTheme.Stroke
        SearchPanel.BackgroundColor3 = CurrentTheme.ModuleBackground
        SearchBox.BackgroundColor3 = CurrentTheme.Card
        SearchBox.TextColor3 = CurrentTheme.TextPrimary
        SearchBox.PlaceholderColor3 = CurrentTheme.TextSecondary
        SearchResults.ScrollBarImageColor3 = CurrentTheme.Accent
        paintSearchButton(searchOpen)
    end)

    -- Library.OpenSearch("speed") / Window:Search("speed")
    function Library.OpenSearch(query)
        openSearch(query)
    end

    function Library.CloseSearch()
        closeSearch()
    end

    function self:Search(query)
        openSearch(query)
    end

    ---------------------------------------------------------------
    -- Notification history (GG.NotificationHistory = true): a bell button left of the search button with a badge for the
    -- notifications you have not looked at, and a list of the last ones (kept by Notify.Send).
    ---------------------------------------------------------------
    if GG.NotificationHistory then
        local HISTORY_ROW_HEIGHT = 44
        local HISTORY_SHOWN = 40
        local historyOpen = false

        local function typeColor(kind)
            if kind == 'success' then
                return Color3.fromRGB(95, 220, 140)
            elseif kind == 'warning' then
                return Color3.fromRGB(255, 190, 70)
            elseif kind == 'error' then
                return Color3.fromRGB(255, 95, 95)
            end
            return CurrentTheme.Accent
        end

        local function ago(timestamp)
            local seconds = os.time() - timestamp
            if seconds < 5 then
                return 'now'
            elseif seconds < 60 then
                return seconds .. 's'
            elseif seconds < 3600 then
                return math.floor(seconds / 60) .. 'm'
            end
            return math.floor(seconds / 3600) .. 'h'
        end

        local HistoryButton = mk('TextButton', {
            Name = 'HistoryButton',
            Text = '',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, GG.Search ~= false and -46 or -12, 0, 4),
            Size = UDim2.fromOffset(28, 28),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            ZIndex = 45,
        }, Handler)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, HistoryButton)
        local HistoryButtonStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, HistoryButton)

        local HistoryIcon = mk('ImageLabel', {
            Name = 'HistoryIcon',
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 46,
        }, HistoryButton)
        if not applyIcon(HistoryIcon, 'bell') then
            HistoryIcon.Visible = false
            mk('TextLabel', {
                Name = 'HistoryFallback',
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = '\240\159\148\148',
                TextSize = 13,
                ZIndex = 46,
            }, HistoryButton)
        end

        local Badge = mk('Frame', {
            Name = 'HistoryBadge',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 4, 0, -4),
            Size = UDim2.fromOffset(16, 16),
            BackgroundColor3 = CurrentTheme.Accent,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 47,
        }, HistoryButton)
        mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Badge)
        local BadgeText = mk('TextLabel', {
            Name = 'BadgeText',
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextColor3 = contrastText(CurrentTheme.Accent),
            Text = '',
            ZIndex = 48,
        }, Badge)

        local HistoryPanel = mk('Frame', {
            Name = 'HistoryPanel',
            Visible = false,
            Active = true, -- also stops the window drag while using the panel
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 38),
            Size = UDim2.fromOffset(300, 336),
            BackgroundColor3 = CurrentTheme.ModuleBackground,
            BackgroundTransparency = 0.02,
            BorderSizePixel = 0,
            ZIndex = 40,
        }, Handler)
        mk('UICorner', { CornerRadius = UDim.new(0, 12) }, HistoryPanel)
        local HistoryPanelStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, HistoryPanel)

        local HistoryTitle = mk('TextLabel', {
            Name = 'HistoryTitle',
            Position = UDim2.fromOffset(14, 10),
            Size = UDim2.fromOffset(180, 20),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = CurrentTheme.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = 'Notifications',
            ZIndex = 41,
        }, HistoryPanel)

        local ClearButton = mk('TextButton', {
            Name = 'HistoryClear',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 10),
            Size = UDim2.fromOffset(52, 20),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamMedium,
            TextSize = 10,
            TextColor3 = CurrentTheme.TextSecondary,
            Text = 'Clear',
            ZIndex = 41,
        }, HistoryPanel)
        mk('UICorner', { CornerRadius = UDim.new(0, 6) }, ClearButton)

        local HistoryList = mk('ScrollingFrame', {
            Name = 'HistoryList',
            Position = UDim2.fromOffset(10, 40),
            Size = UDim2.new(1, -20, 1, -50),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = CurrentTheme.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 41,
        }, HistoryPanel)
        mk('UIListLayout', { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, HistoryList)

        local function updateBadge()
            local unread = Library.GetUnreadNotifications()
            Badge.Visible = unread > 0 and not historyOpen
            BadgeText.Text = unread > 99 and '99+' or tostring(unread)
        end

        -- Newest first
        local function renderHistory()
            for _, child in ipairs(HistoryList:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end

            local entries = Library.GetNotificationHistory()
            if #entries == 0 then
                mk('TextLabel', {
                    Name = 'Description', -- recolored with the secondary text color on theme changes
                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextSecondary,
                    Text = 'No notifications yet',
                    ZIndex = 42,
                }, HistoryList)
                return
            end

            local shown = 0
            for index = #entries, 1, -1 do
                local entry = entries[index]
                shown += 1
                if shown > HISTORY_SHOWN then
                    break
                end

                local Row = mk('Frame', {
                    Name = 'HistoryRow',
                    Size = UDim2.new(1, -6, 0, HISTORY_ROW_HEIGHT),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.4,
                    BorderSizePixel = 0,
                    LayoutOrder = shown,
                    ZIndex = 42,
                }, HistoryList)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Row)

                local Dot = mk('Frame', {
                    Name = 'HistoryDot',
                    Position = UDim2.fromOffset(10, 18),
                    Size = UDim2.fromOffset(8, 8),
                    BackgroundColor3 = typeColor(entry.type),
                    BorderSizePixel = 0,
                    ZIndex = 43,
                }, Row)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Dot)

                mk('TextLabel', {
                    Name = 'HistoryRowTitle',
                    Position = UDim2.fromOffset(26, 6),
                    Size = UDim2.new(1, -86, 0, 15),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.title or 'Notification',
                    ZIndex = 43,
                }, Row)
                mk('TextLabel', {
                    Name = 'Description',
                    Position = UDim2.fromOffset(26, 22),
                    Size = UDim2.new(1, -36, 0, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = entry.text or '',
                    ZIndex = 43,
                }, Row)
                mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -8, 0, 7),
                    Size = UDim2.fromOffset(46, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 9,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = ago(entry.time),
                    ZIndex = 43,
                }, Row)
            end
        end

        local function closeHistory()
            if not historyOpen then
                return
            end
            historyOpen = false
            HistoryPanel.Visible = false
            Connections:disconnect('history_outside')
            updateBadge()
        end

        local function openHistory()
            if historyOpen then
                return
            end
            Library.CloseSearch()
            historyOpen = true
            Library.MarkNotificationsRead()
            renderHistory()
            HistoryPanel.Visible = true
            updateBadge()

            -- Click or tap outside the panel closes it
            Connections['history_outside'] = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                if not isInside(HistoryPanel, input.Position) and not isInside(HistoryButton, input.Position) then
                    closeHistory()
                end
            end)
        end

        HistoryButton.MouseButton1Click:Connect(function()
            if historyOpen then
                closeHistory()
            else
                openHistory()
            end
        end)
        ClearButton.MouseButton1Click:Connect(function()
            Library.ClearNotificationHistory()
        end)

        Connections['history_keys'] = UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Escape and historyOpen then
                closeHistory()
            end
        end)

        local stopListening = Library.OnNotificationHistory(function()
            updateBadge()
            if historyOpen then
                renderHistory()
            end
        end)
        self:removed(stopListening)

        table.insert(Library._theme_hooks, function()
            HistoryButton.BackgroundColor3 = CurrentTheme.Card
            HistoryButtonStroke.Color = CurrentTheme.Stroke
            Badge.BackgroundColor3 = CurrentTheme.Accent
            BadgeText.TextColor3 = contrastText(CurrentTheme.Accent)
            HistoryPanel.BackgroundColor3 = CurrentTheme.ModuleBackground
            HistoryPanelStroke.Color = CurrentTheme.Stroke
            HistoryTitle.TextColor3 = CurrentTheme.TextPrimary
            ClearButton.BackgroundColor3 = CurrentTheme.Card
            ClearButton.TextColor3 = CurrentTheme.TextSecondary
            HistoryList.ScrollBarImageColor3 = CurrentTheme.Accent
            if historyOpen then
                renderHistory()
            end
        end)

        function Library.OpenNotificationHistory()
            openHistory()
        end

        function Library.CloseNotificationHistory()
            closeHistory()
        end

        updateBadge()
    end

    ---------------------------------------------------------------
    -- Command palette (GG.CommandPalette = true): Ctrl + K (GG.CommandPaletteKey) opens a box where you type to jump
    -- to any module or control (the same index as the search) or to run a command. Up / Down choose, Enter runs, Esc closes.
    ---------------------------------------------------------------
    if GG.CommandPalette then
        local PALETTE_ROW_HEIGHT = 38
        local PALETTE_VISIBLE_ROWS = 8
        local paletteOpen = false
        local paletteRows = {}   -- { kind = 'command' | 'entry', command | entry, title, subtitle, label }
        local paletteButtons = {}
        local selectedIndex = 1

        local Overlay = mk('TextButton', {
            Name = 'CommandPaletteOverlay',
            Text = '',
            AutoButtonColor = false,
            Visible = false,
            Position = UDim2.new(0, 0, 0, -100),
            Size = UDim2.new(1, 0, 1, 100),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            ZIndex = 120,
        }, MainGui)

        local PaletteCard = mk('Frame', {
            Name = 'CommandPaletteCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 70),
            Size = UDim2.fromOffset(420, 58),
            BackgroundColor3 = CurrentTheme.ModuleBackground,
            BorderSizePixel = 0,
            ZIndex = 121,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, PaletteCard)
        local PaletteStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, PaletteCard)
        mk('UIScale', { Scale = math.clamp((workspace.CurrentCamera.ViewportSize.X - 24) / 440, 0.6, 1) }, PaletteCard)

        local PaletteInput = mk('TextBox', {
            Name = 'CommandPaletteInput',
            Position = UDim2.fromOffset(12, 12),
            Size = UDim2.new(1, -24, 0, 34),
            BackgroundColor3 = CurrentTheme.Card,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            Font = Enum.Font.Gotham,
            TextSize = 13,
            TextColor3 = CurrentTheme.TextPrimary,
            PlaceholderText = 'Type to find a feature or a command...',
            PlaceholderColor3 = CurrentTheme.TextSecondary,
            Text = '',
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 122,
        }, PaletteCard)
        mk('UICorner', { CornerRadius = UDim.new(0, 8) }, PaletteInput)
        mk('UIPadding', { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, PaletteInput)

        local PaletteResults = mk('ScrollingFrame', {
            Name = 'CommandPaletteResults',
            Position = UDim2.fromOffset(10, 54),
            Size = UDim2.new(1, -20, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = CurrentTheme.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 122,
        }, PaletteCard)
        mk('UIListLayout', { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, PaletteResults)

        -- Commands: the built-in ones are made each time the palette opens, so they follow the tabs, themes and profiles that exist now
        local function builtInCommands()
            local list = {}
            local function add(name, description, callback)
                table.insert(list, { Name = name, Description = description, Keywords = '', Callback = callback })
            end

            for _, tabManager in ipairs(self._tabs or {}) do
                if not tabManager._destroyed then
                    local title = findTitle(tabManager.Frame) or 'Tab'
                    add('Go to tab: ' .. title, 'Open this tab', function()
                        tabManager:Select()
                    end)
                end
            end

            for _, themeName in ipairs(Library.GetThemes()) do
                add('Theme: ' .. themeName, 'Change the colors of the UI', function()
                    GG.AccentColor, GG.TextColor, GG.TextSecondaryColor = nil, nil, nil
                    Library.SetTheme(themeName)
                end)
            end

            for _, mode in ipairs({ 'new', 'old', 'dynamic' }) do
                add('Notifications: ' .. mode, 'Change the notification style', function()
                    Library.SetNotifyMode(mode)
                end)
            end

            add('Toggle the window size', 'Collapse or open the window', function()
                self._ui_open = not self._ui_open
                self:change_visiblity(self._ui_open)
            end)
            add('Open search', 'Search modules and controls', function()
                Library.OpenSearch()
            end)
            if GG.NotificationHistory then
                add('Open notification history', 'See the last notifications', function()
                    Library.OpenNotificationHistory()
                end)
            end
            if GG.ArrayList then
                add('Array list: show or hide', 'The list of enabled modules', function()
                    Library.SetArrayList(not Library.GetArrayList())
                end)
            end
            if GG.ResizableWindow then
                add('Reset the window size', 'Back to the normal size', function()
                    Library.SetWindowScale(1)
                end)
            end

            if Library.GetActiveProfile() then
                add('Profile: save "' .. Library.GetActiveProfile() .. '"', 'Save the active profile', function()
                    Library.SaveProfile()
                end)
            end
            for _, profileName in ipairs(Library.GetProfiles()) do
                add('Profile: load ' .. profileName, 'Put this profile into the window', function()
                    Library.LoadProfile(profileName)
                end)
            end

            for _, command in ipairs(Library._get_extra_commands()) do
                table.insert(list, command)
            end
            return list
        end

        local function paintSelection()
            for index, button in ipairs(paletteButtons) do
                local selected = index == selectedIndex
                button.BackgroundColor3 = selected and CurrentTheme.Accent or CurrentTheme.Card
                button.BackgroundTransparency = selected and 0.8 or 0.5
            end

            -- keep the chosen row in view
            local top = (selectedIndex - 1) * (PALETTE_ROW_HEIGHT + 2)
            local view = PaletteResults.AbsoluteWindowSize.Y / math.max(UIScale.Scale, 0.01)
            if top < PaletteResults.CanvasPosition.Y then
                PaletteResults.CanvasPosition = Vector2.new(0, top)
            elseif top + PALETTE_ROW_HEIGHT > PaletteResults.CanvasPosition.Y + view then
                PaletteResults.CanvasPosition = Vector2.new(0, top + PALETTE_ROW_HEIGHT - view)
            end
        end

        local closePalette

        local function runRow(row)
            if not row then
                return
            end
            closePalette()
            if row.kind == 'command' then
                local ok, err = pcall(row.command.Callback)
                if not ok then
                    warn('[Sora x Hikaru] command "' .. row.command.Name .. '" failed: ' .. tostring(err))
                end
            else
                task.defer(goToEntry, row.entry)
            end
        end

        local function renderPalette()
            for _, child in ipairs(PaletteResults:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end
            table.clear(paletteButtons)
            table.clear(paletteRows)

            local query = PaletteInput.Text
            for _, command in ipairs(Library._rank_commands(builtInCommands(), query)) do
                if #paletteRows >= 8 and query == '' then
                    break
                end
                table.insert(paletteRows, { kind = 'command', command = command, title = command.Name, subtitle = command.Description, label = 'Command' })
            end
            for _, entry in ipairs(searchEntries(query)) do
                table.insert(paletteRows, { kind = 'entry', entry = entry, title = entry.Title, subtitle = entry.Context, label = entry.Kind })
            end

            for index, row in ipairs(paletteRows) do
                local Button = mk('TextButton', {
                    Name = 'PaletteRow',
                    Text = '',
                    AutoButtonColor = false,
                    Size = UDim2.new(1, -6, 0, PALETTE_ROW_HEIGHT),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.5,
                    BorderSizePixel = 0,
                    LayoutOrder = index,
                    ZIndex = 123,
                }, PaletteResults)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Button)
                mk('TextLabel', {
                    Name = 'PaletteRowTitle',
                    Position = UDim2.fromOffset(12, 4),
                    Size = UDim2.new(1, -100, 0, 16),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 12,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = row.title,
                    ZIndex = 124,
                }, Button)
                mk('TextLabel', {
                    Name = 'Description',
                    Position = UDim2.fromOffset(12, 21),
                    Size = UDim2.new(1, -24, 0, 13),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = row.subtitle or '',
                    ZIndex = 124,
                }, Button)
                mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -10, 0, 6),
                    Size = UDim2.fromOffset(74, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 9,
                    TextColor3 = CurrentTheme.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = row.label,
                    ZIndex = 124,
                }, Button)

                Button.MouseEnter:Connect(function()
                    selectedIndex = index
                    paintSelection()
                end)
                Button.MouseButton1Click:Connect(function()
                    runRow(row)
                end)
                paletteButtons[index] = Button
            end

            local visibleRows = math.min(#paletteRows, PALETTE_VISIBLE_ROWS)
            PaletteResults.Size = UDim2.new(1, -20, 0, visibleRows * (PALETTE_ROW_HEIGHT + 2))
            PaletteCard.Size = UDim2.fromOffset(420, 58 + visibleRows * (PALETTE_ROW_HEIGHT + 2) + (visibleRows > 0 and 8 or 0))
            PaletteResults.CanvasPosition = Vector2.new(0, 0)
            selectedIndex = 1
            paintSelection()
        end

        closePalette = function()
            if not paletteOpen then
                return
            end
            paletteOpen = false
            Overlay.Visible = false
            PaletteInput:ReleaseFocus()
        end

        local function openPalette()
            if paletteOpen then
                return
            end
            Library.CloseSearch()
            Library.CloseNotificationHistory()
            paletteOpen = true
            PaletteInput.Text = ''
            Overlay.Visible = true
            renderPalette()
            PaletteInput:CaptureFocus()
            -- the key that opened the palette may have typed a letter
            task.defer(function()
                if paletteOpen then
                    PaletteInput.Text = ''
                end
            end)
        end

        PaletteInput:GetPropertyChangedSignal('Text'):Connect(function()
            if paletteOpen then
                renderPalette()
            end
        end)
        PaletteInput.FocusLost:Connect(function(enterPressed)
            if paletteOpen and enterPressed then
                runRow(paletteRows[selectedIndex])
            end
        end)
        Overlay.MouseButton1Click:Connect(closePalette)

        Connections['palette_keys'] = UserInputService.InputBegan:Connect(function(input, processed)
            if paletteOpen then
                -- the box has the focus, so these keys arrive as "processed"
                if input.KeyCode == Enum.KeyCode.Escape then
                    closePalette()
                elseif input.KeyCode == Enum.KeyCode.Down and #paletteRows > 0 then
                    selectedIndex = selectedIndex % #paletteRows + 1
                    paintSelection()
                elseif input.KeyCode == Enum.KeyCode.Up and #paletteRows > 0 then
                    selectedIndex = (selectedIndex - 2) % #paletteRows + 1
                    paintSelection()
                end
                return
            end

            if processed or not MainGui.Enabled then
                return
            end
            local controlDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
            if controlDown and input.KeyCode == (GG.CommandPaletteKey or Enum.KeyCode.K) then
                openPalette()
            end
        end)

        table.insert(Library._theme_hooks, function()
            PaletteCard.BackgroundColor3 = CurrentTheme.ModuleBackground
            PaletteStroke.Color = CurrentTheme.Stroke
            PaletteInput.BackgroundColor3 = CurrentTheme.Card
            PaletteInput.TextColor3 = CurrentTheme.TextPrimary
            PaletteInput.PlaceholderColor3 = CurrentTheme.TextSecondary
            PaletteResults.ScrollBarImageColor3 = CurrentTheme.Accent
            if paletteOpen then
                renderPalette()
            end
        end)

        function Library.OpenCommandPalette()
            openPalette()
        end

        function Library.CloseCommandPalette()
            closePalette()
        end
    end

    ---------------------------------------------------------------
    -- Window size. The scale of the window is the scale for the screen (phones) times the scale you choose.
    -- GG.ResizableWindow = true adds a handle in the bottom right corner: drag it to make the window bigger or smaller.
    -- The layout is scaled, not rearranged. The size is saved, and kept between GG.WindowMinScale and GG.WindowMaxScale
    -- and never bigger than the screen.
    ---------------------------------------------------------------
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

    function self:Update1Run(a)
        if a == "nil" then
            Container.BackgroundTransparency = 0.05
        else
            pcall(function()
                Container.BackgroundTransparency = tonumber(a)
            end)
        end
    end

    function self:SetTransparency(value)
        value = math.clamp(tonumber(value) or 0.15, 0, 0.9)
        GG.Transparency = value
        Container.BackgroundTransparency = value
    end

    Library.SetTransparency = function(value)
        if Library._ui then
            local container = Library._ui:FindFirstChild("Container")
            if container then
                value = math.clamp(tonumber(value) or 0.15, 0, 0.9)
                GG.Transparency = value
                container.BackgroundTransparency = value
            end
        end
    end

    function self:UIVisiblity()
        MainGui.Enabled = not MainGui.Enabled;
    end;

    function self:change_visiblity(state: boolean)
        if state then
            TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(698, 479)
            }):Play()
        else
            TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(104.5, 52)
            }):Play()
        end
    end
    

    function self:load()
        local content = {}
    
        for _, object in MainGui:GetDescendants() do
            if not object:IsA('ImageLabel') then
                continue
            end
    
            table.insert(content, object)
        end
    
        ContentProvider:PreloadAsync(content)
        self:get_device()

        if self._device == 'Mobile' or self._device == 'Unknown' then
            self:get_screen_scale()
            self._apply_window_scale()
    
            Connections['ui_scale'] = workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(function()
                self:get_screen_scale()
                self._apply_window_scale()
            end)
        end
    
        TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(698, 479)
        }):Play()

        AcrylicBlur.new(Container)

        -- Watermark: GG.Watermark = false turns it off for good (and the button is hidden);
        -- otherwise the saved choice wins, then GG.Watermark decides
        local savedWatermark = Library._config._library.watermark
        if GG.Watermark == false then
            savedWatermark = false
        elseif savedWatermark == nil then
            savedWatermark = true
        end
        Library.SetWatermark(savedWatermark, true)

        self._ui_loaded = true
    end

    function self:update_tabs(tab: TextButton)
        local highlight = GG.TabHighlight == true  -- the box slides, so the buttons themselves stay transparent

        for index, object in Tabs:GetChildren() do
            if object.Name ~= 'Tab' then
                continue
            end

            if object == tab then
                if not object:GetAttribute('TabSelected') then
                    object:SetAttribute('TabSelected', true)

                    if highlight then
                        self:move_tab_highlight(object.LayoutOrder, true)
                    else
                        local offset = object.LayoutOrder * (0.113 / 1.3)

                        TweenService:Create(Pin, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Position = UDim2.fromScale(0.026, 0.135 + offset)
                        }):Play()

                        TweenService:Create(object, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.5
                        }):Play()
                    end

                    TweenService:Create(object.TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        TextTransparency = 0.2,
                        TextColor3 = CurrentTheme.Accent
                    }):Play()

                    TweenService:Create(object.TextLabel.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Offset = Vector2.new(1, 0)
                    }):Play()

                    TweenService:Create(object.Icon, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        ImageTransparency = 0.2,
                        ImageColor3 = CurrentTheme.Accent
                    }):Play()
                end

                continue
            end

            if object:GetAttribute('TabSelected') then
                object:SetAttribute('TabSelected', false)

                TweenService:Create(object, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play()
                
                TweenService:Create(object.TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    TextTransparency = 0.7,
                    TextColor3 = CurrentTheme.TextPrimary
                }):Play()

                TweenService:Create(object.TextLabel.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Offset = Vector2.new(0, 0)
                }):Play()

                TweenService:Create(object.Icon, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    ImageTransparency = 0.8,
                    ImageColor3 = Color3.fromRGB(255, 255, 255)
                }):Play()
            end
        end
    end

    function self:update_sections(left_section: ScrollingFrame, right_section: ScrollingFrame)
        for _, object in Sections:GetChildren() do
            if object == left_section or object == right_section then
                object.Visible = true

                continue
            end

            object.Visible = false
        end
    end

    -- After a tab is destroyed: keep LayoutOrder contiguous, move the pin and select a fallback tab
    function self:renumber_tabs(selectFallback)
        local tabs = self._tabs or {}

        for index, tabManager in ipairs(tabs) do
            tabManager.Frame.LayoutOrder = index - 1
        end
        self._tab = #tabs

        local selected = nil
        for _, tabManager in ipairs(tabs) do
            if tabManager.LeftSection.Visible or tabManager.RightSection.Visible then
                selected = tabManager
            end
        end

        if not selected and selectFallback and tabs[1] then
            selected = tabs[1]
            self:update_tabs(selected.Frame)
            self:update_sections(selected.LeftSection, selected.RightSection)
        end

        if selected then
            if GG.TabHighlight then
                self:move_tab_highlight(selected.Frame.LayoutOrder, true)
            else
                TweenService:Create(Pin, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.fromScale(0.026, 0.135 + selected.Frame.LayoutOrder * (0.113 / 1.3))
                }):Play()
            end
        end
    end

    ---------------------------------------------------------------
    -- Module settings and notification panels (opened by the gear and the bell of a module)
    -- spec = { Title, Subtitle, Rows = function() return { row, ... } end }
    -- row  = { Type = "Toggle" | "Segmented" | "Keybind" | "Slider" | "Button", Name, Get(), Set(value),
    --          Options, Min, Max, Step, Action() }
    ---------------------------------------------------------------
    local modulePanel = nil

    local function closeModulePanel()
        if not modulePanel then
            return
        end
        local open = modulePanel
        modulePanel = nil
        open.cleanup()
        open.overlay:Destroy()
    end

    local function openModulePanel(spec)
        closeModulePanel()

        local T = CurrentTheme
        local panelConnections = {}
        local rowConnections = {}
        local viewport = workspace.CurrentCamera.ViewportSize
        local panelScale = math.clamp(math.min((viewport.X - 24) / 324, (viewport.Y - 24) / 420), 0.55, 1)
        local semibold = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

        local Overlay = mk('TextButton', {
            Name = 'ModulePanelOverlay',
            Text = '',
            AutoButtonColor = false,
            Position = UDim2.new(0, 0, 0, -100),
            Size = UDim2.new(1, 0, 1, 100),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 100,
        }, MainGui)

        local Card = mk('Frame', {
            Name = 'ModulePanelCard',
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 300, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            -- the color and the transparency of the window, so the panel looks like a part of it (you see the window through it)
            BackgroundColor3 = T.Background,
            BackgroundTransparency = Container.BackgroundTransparency,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 101,
        }, Overlay)
        mk('UICorner', { CornerRadius = UDim.new(0, 14) }, Card)
        mk('UIStroke', { Color = T.Stroke, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Card)
        local CardScale = mk('UIScale', { Scale = panelScale * 0.92 }, Card)
        mk('UIPadding', {
            PaddingTop = UDim.new(0, 18),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 18),
        }, Card)
        mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)

        local Header = mk('Frame', { Name = 'PanelHeader', BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 1 }, Card)
        mk('TextLabel', {
            Name = 'PanelTitle',
            Size = UDim2.new(1, -40, 0, 18),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = T.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(spec.Title or 'Module'),
            ZIndex = 102,
        }, Header)
        mk('TextLabel', {
            Name = 'Description',
            Position = UDim2.fromOffset(0, 19),
            Size = UDim2.new(1, -40, 0, 14),
            BackgroundTransparency = 1,
            FontFace = semibold,
            TextSize = 10,
            TextColor3 = T.TextSecondary,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = tostring(spec.Subtitle or ''),
            ZIndex = 102,
        }, Header)
        local CloseButton = mk('TextButton', {
            Name = 'PanelClose',
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(26, 26),
            AutoButtonColor = false,
            BackgroundColor3 = T.Card,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = T.TextSecondary,
            Text = 'X',
            ZIndex = 103,
        }, Header)
        mk('UICorner', { CornerRadius = UDim.new(0, 6) }, CloseButton)

        -- The body is as tall as its rows but never taller than the screen leaves room for: longer content scrolls
        local Body = mk('ScrollingFrame', {
            Name = 'PanelBody',
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = T.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ClipsDescendants = true,
            LayoutOrder = 2,
            ZIndex = 102,
        }, Card)
        local BodyLayout = mk('UIListLayout', { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Body)
        mk('UIPadding', { PaddingRight = UDim.new(0, 8) }, Body)
        local maxBodyHeight = math.clamp(math.floor(viewport.Y / panelScale) - 150, 120, 340)
        local function fitBody()
            Body.Size = UDim2.new(1, 0, 0, math.min(BodyLayout.AbsoluteContentSize.Y, maxBodyHeight))
        end
        table.insert(panelConnections, BodyLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(fitBody))

        local function clearRows()
            for _, connection in ipairs(rowConnections) do
                connection:Disconnect()
            end
            table.clear(rowConnections)
            for _, child in ipairs(Body:GetChildren()) do
                if child:IsA('GuiObject') then
                    child:Destroy()
                end
            end
        end

        local render

        local function addRow(row, order)
            local Line = mk('Frame', {
                Name = 'PanelRow',
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = order,
            }, Body)
            mk('UIListLayout', { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, Line)

            if row.Type == 'Button' then
                local Button = mk('TextButton', {
                    Name = 'PanelButton',
                    Size = UDim2.new(1, 0, 0, 26),
                    AutoButtonColor = false,
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.15,
                    BorderSizePixel = 0,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = row.Name,
                    ZIndex = 103,
                }, Line)
                mk('UICorner', { CornerRadius = UDim.new(0, 6) }, Button)
                mk('UIStroke', { Color = T.Accent, Transparency = 0.4 }, Button)
                table.insert(rowConnections, Button.MouseEnter:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), { BackgroundTransparency = 0 }):Play()
                end))
                table.insert(rowConnections, Button.MouseLeave:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), { BackgroundTransparency = 0.15 }):Play()
                end))
                table.insert(rowConnections, Button.MouseButton1Click:Connect(function()
                    row.Action()
                    render()
                end))
                return
            end

            local Top = mk('Frame', { Name = 'PanelTop', Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1 }, Line)
            mk('TextLabel', {
                Name = 'PanelLabel',
                Size = UDim2.new(1, -90, 1, 0),
                BackgroundTransparency = 1,
                FontFace = semibold,
                TextSize = 11,
                TextColor3 = T.TextPrimary,
                TextTransparency = 0.2,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = row.Name,
                ZIndex = 103,
            }, Top)

            if row.Type == 'Toggle' then
                local state = row.Get() == true
                local Track = mk('TextButton', {
                    Name = 'PanelToggle',
                    Text = '',
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(25, 12),
                    BackgroundColor3 = state and T.Accent or Color3.new(0, 0, 0),
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Track)
                local Knob = mk('Frame', {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = state and UDim2.fromScale(0.53, 0.5) or UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    BackgroundColor3 = state and T.Accent or T.ToggleOff,
                    BackgroundTransparency = 0.2,
                    BorderSizePixel = 0,
                    ZIndex = 104,
                }, Track)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Knob)
                table.insert(rowConnections, Track.MouseButton1Click:Connect(function()
                    state = not state
                    local info = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    TweenService:Create(Track, info, { BackgroundColor3 = state and T.Accent or Color3.new(0, 0, 0) }):Play()
                    TweenService:Create(Knob, info, {
                        BackgroundColor3 = state and T.Accent or T.ToggleOff,
                        Position = state and UDim2.fromScale(0.53, 0.5) or UDim2.fromScale(0, 0.5),
                    }):Play()
                    row.Set(state)
                end))

            elseif row.Type == 'Segmented' then
                local Segments = mk('Frame', {
                    Name = 'PanelSegments',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(0, 22),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(0, 4) }, Segments)
                mk('UIListLayout', { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Segments)
                mk('UIPadding', { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) }, Segments)
                local buttons = {}
                local function paint(value)
                    for option, button in pairs(buttons) do
                        local selected = option == value
                        button.BackgroundTransparency = selected and 0.7 or 1
                        button.TextTransparency = selected and 0.1 or 0.6
                    end
                end
                for index, option in ipairs(row.Options) do
                    local Button = mk('TextButton', {
                        AutoButtonColor = false,
                        Size = UDim2.fromOffset(0, 18),
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = T.Accent,
                        BorderSizePixel = 0,
                        FontFace = semibold,
                        TextSize = 10,
                        TextColor3 = T.TextPrimary,
                        Text = option,
                        LayoutOrder = index,
                        ZIndex = 104,
                    }, Segments)
                    mk('UICorner', { CornerRadius = UDim.new(0, 3) }, Button)
                    mk('UIPadding', { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, Button)
                    buttons[option] = Button
                    table.insert(rowConnections, Button.MouseButton1Click:Connect(function()
                        row.Set(option)
                        paint(option)
                    end))
                end
                paint(row.Get())

            elseif row.Type == 'Keybind' then
                local Chip = mk('TextButton', {
                    Name = 'PanelKeybind',
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(72, 20),
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                    FontFace = semibold,
                    TextSize = 10,
                    TextColor3 = T.TextPrimary,
                    Text = row.Get() or 'None',
                    ZIndex = 103,
                }, Top)
                mk('UICorner', { CornerRadius = UDim.new(0, 3) }, Chip)
                local listening = false
                table.insert(rowConnections, Chip.MouseButton1Click:Connect(function()
                    if listening or Library._choosing_keybind then
                        return
                    end
                    listening = true
                    Library._choosing_keybind = true
                    Chip.Text = '...'

                    local connection
                    connection = UserInputService.InputBegan:Connect(function(input)
                        if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
                            return
                        end
                        connection:Disconnect()
                        listening = false
                        -- Escape also closes the panel: keep the "choosing" flag until this frame is over
                        task.defer(function()
                            Library._choosing_keybind = false
                        end)
                        if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
                            row.Set(nil)
                        else
                            row.Set(input.KeyCode)
                        end
                        Chip.Text = row.Get() or 'None'
                    end)
                    table.insert(rowConnections, connection)
                end))

            elseif row.Type == 'Slider' then
                local minimum, maximum, step = row.Min or 0, row.Max or 100, row.Step
                local value = math.clamp(row.Get() or minimum, minimum, maximum)
                local ValueLabel = mk('TextLabel', {
                    Name = 'Value',
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(60, 13),
                    BackgroundTransparency = 1,
                    FontFace = semibold,
                    TextSize = 10,
                    TextColor3 = T.TextSecondary,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = tostring(value),
                    ZIndex = 103,
                }, Top)
                local Holder = mk('Frame', { Name = 'PanelSlider', Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, LayoutOrder = 2 }, Line)
                local Bar = mk('Frame', {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 4),
                    BackgroundColor3 = T.Accent,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    ZIndex = 103,
                }, Holder)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, Bar)
                local BarFill = mk('Frame', { Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Accent, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 104 }, Bar)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, BarFill)
                local BarKnob = mk('Frame', {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(8, 8),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 105,
                }, Bar)
                mk('UICorner', { CornerRadius = UDim.new(1, 0) }, BarKnob)

                local function renderSlider()
                    local fraction = maximum == minimum and 0 or (value - minimum) / (maximum - minimum)
                    BarFill.Size = UDim2.fromScale(fraction, 1)
                    BarKnob.Position = UDim2.fromScale(fraction, 0.5)
                    ValueLabel.Text = tostring(value)
                end
                renderSlider()

                local function setFromPosition(position)
                    local fraction = math.clamp((position.X - Bar.AbsolutePosition.X) / math.max(Bar.AbsoluteSize.X, 1), 0, 1)
                    local newValue = minimum + (maximum - minimum) * fraction
                    if step and step > 0 then
                        newValue = math.clamp(math.floor(newValue / step + 0.5) * step, minimum, maximum)
                    end
                    if newValue ~= value then
                        value = newValue
                        renderSlider()
                        row.Set(value)
                    end
                end

                local dragging = false
                table.insert(rowConnections, Holder.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        setFromPosition(input.Position)
                    end
                end))
                table.insert(rowConnections, UserInputService.InputChanged:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        setFromPosition(input.Position)
                    end
                end))
                table.insert(rowConnections, UserInputService.InputEnded:Connect(function(input)
                    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                        dragging = false
                    end
                end))
            end
        end

        -- Builds the rows again from the current values (after Reset)
        render = function()
            clearRows()
            for index, row in ipairs(spec.Rows()) do
                addRow(row, index)
            end
            fitBody()
        end
        render()

        table.insert(panelConnections, Overlay.MouseButton1Click:Connect(closeModulePanel))
        table.insert(panelConnections, CloseButton.MouseButton1Click:Connect(closeModulePanel))
        table.insert(panelConnections, UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Escape and not Library._choosing_keybind then
                closeModulePanel()
            end
        end))

        modulePanel = {
            overlay = Overlay,
            cleanup = function()
                for _, connection in ipairs(panelConnections) do
                    connection:Disconnect()
                end
                clearRows()
            end,
        }

        TweenService:Create(Overlay, TweenInfo.new(0.2), { BackgroundTransparency = 0.45 }):Play()
        TweenService:Create(CardScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = panelScale }):Play()
    end

    function self:create_tab(title: string, icon: string)
        local TabManager = {}
        local window = self
        self._tabs = self._tabs or {}

        local LayoutOrder = 0;

        local font_params = Instance.new('GetTextBoundsParams')
        font_params.Text = title
        font_params.Font = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
        font_params.Size = 13
        font_params.Width = 10000

        local font_size = TextService:GetTextBoundsAsync(font_params)
        local first_tab = not Tabs:FindFirstChild('Tab')

        local Tab = Instance.new('TextButton')
        Tab.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        Tab.TextColor3 = Color3.fromRGB(0, 0, 0)
        Tab.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Tab.Text = ''
        Tab.AutoButtonColor = false
        Tab.BackgroundTransparency = 1
        Tab.Name = 'Tab'
        Tab.Size = UDim2.new(0, 129, 0, 38)
        Tab.BorderSizePixel = 0
        Tab.TextSize = 14
        Tab.BackgroundColor3 = CurrentTheme.BackgroundSecondary
        Tab.Parent = Tabs
        Tab.LayoutOrder = self._tab
        
        local UICorner = Instance.new('UICorner')
        UICorner.CornerRadius = UDim.new(0, 5)
        UICorner.Parent = Tab
        
        local TextLabel = Instance.new('TextLabel')
        TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
        TextLabel.TextColor3 = CurrentTheme.TextPrimary
        TextLabel.TextTransparency = 0.7 -- 0.800000011920929
        TextLabel.Text = title
        TextLabel.Size = UDim2.new(0, font_size.X, 0, 16)
        TextLabel.AnchorPoint = Vector2.new(0, 0.5)
        TextLabel.Position = UDim2.new(0.2400001734495163, 0, 0.5, 0)
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.BorderSizePixel = 0
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.TextSize = 13
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Parent = Tab
        
        local UIGradient = Instance.new('UIGradient')
        UIGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(155, 155, 155)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(58, 58, 58))
        }
        UIGradient.Parent = TextLabel
        
        local Icon = Instance.new('ImageLabel')
        Icon.ScaleType = Enum.ScaleType.Fit
        Icon.ImageTransparency = 0.800000011920929
        Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Icon.AnchorPoint = Vector2.new(0, 0.5)
        Icon.BackgroundTransparency = 1
        Icon.Position = UDim2.new(0.10000000149011612, 0, 0.5, 0)
        Icon.Name = 'Icon'
        applyIcon(Icon, icon)  -- Lucide name, rbxassetid://, number or URL
        Icon.Size = UDim2.new(0, 12, 0, 12)
        Icon.BorderSizePixel = 0
        Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Icon.Parent = Tab

        local LeftSection = Instance.new('ScrollingFrame')
        LeftSection.Name = 'LeftSection'
        LeftSection.AutomaticCanvasSize = Enum.AutomaticSize.XY
        LeftSection.ScrollBarThickness = 0
        LeftSection.Size = UDim2.new(0, 243, 0, 412)
        LeftSection.Selectable = false
        LeftSection.AnchorPoint = Vector2.new(0, 0.5)
        LeftSection.ScrollBarImageTransparency = 1
        LeftSection.BackgroundTransparency = 1
        LeftSection.Position = UDim2.new(0.2594326436519623, 0, 0.5, 0)
        LeftSection.BorderColor3 = Color3.fromRGB(0, 0, 0)
        LeftSection.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        LeftSection.BorderSizePixel = 0
        LeftSection.CanvasSize = UDim2.new(0, 0, 0.5, 0)
        LeftSection.Visible = false
        LeftSection.Parent = Sections
        
        local UIListLayout = Instance.new('UIListLayout')
        UIListLayout.Padding = UDim.new(0, 11)
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = LeftSection
        
        local UIPadding = Instance.new('UIPadding')
        UIPadding.PaddingTop = UDim.new(0, 1)
        UIPadding.PaddingBottom = UDim.new(0, 16)
        UIPadding.Parent = LeftSection

        local RightSection = Instance.new('ScrollingFrame')
        RightSection.Name = 'RightSection'
        RightSection.AutomaticCanvasSize = Enum.AutomaticSize.XY
        RightSection.ScrollBarThickness = 0
        RightSection.Size = UDim2.new(0, 243, 0, 412)
        RightSection.Selectable = false
        RightSection.AnchorPoint = Vector2.new(0, 0.5)
        RightSection.ScrollBarImageTransparency = 1
        RightSection.BackgroundTransparency = 1
        RightSection.Position = UDim2.new(0.6290000081062317, 0, 0.5, 0)
        RightSection.BorderColor3 = Color3.fromRGB(0, 0, 0)
        RightSection.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        RightSection.BorderSizePixel = 0
        RightSection.CanvasSize = UDim2.new(0, 0, 0.5, 0)
        RightSection.Visible = false
        RightSection.Parent = Sections
        
        local UIListLayout = Instance.new('UIListLayout')
        UIListLayout.Padding = UDim.new(0, 11)
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = RightSection
        
        local UIPadding = Instance.new('UIPadding')
        UIPadding.PaddingTop = UDim.new(0, 1)
        UIPadding.PaddingBottom = UDim.new(0, 16)
        UIPadding.Parent = RightSection

        self._tab += 1

        if first_tab then
            self:update_tabs(Tab, LeftSection, RightSection)
            self:update_sections(LeftSection, RightSection)
        end

        Tab.MouseButton1Click:Connect(function()
            self:update_tabs(Tab, LeftSection, RightSection)
            self:update_sections(LeftSection, RightSection)
        end)

        -- Handles for plugin support: the tab button, both columns and the modules created in this tab
        TabManager.Frame = Tab
        TabManager.LeftSection = LeftSection
        TabManager.RightSection = RightSection
        TabManager.Modules = {}
        table.insert(self._tabs, TabManager)

        -- Show this tab (same as clicking its button)
        function TabManager:Select()
            window:update_tabs(Tab)
            window:update_sections(LeftSection, RightSection)
        end

        -- Remove the tab, its columns and every module inside it
        function TabManager:Destroy()
            if TabManager._destroyed then
                return
            end
            TabManager._destroyed = true

            local wasSelected = LeftSection.Visible or RightSection.Visible

            for index = #TabManager.Modules, 1, -1 do
                local moduleManager = TabManager.Modules[index]
                if moduleManager then
                    pcall(function() moduleManager:Destroy() end)
                end
            end
            table.clear(TabManager.Modules)

            local position = table.find(window._tabs, TabManager)
            if position then
                table.remove(window._tabs, position)
            end

            Tab:Destroy()
            LeftSection:Destroy()
            RightSection:Destroy()

            window:renumber_tabs(wasSelected)
        end

        -- Tab:ProgressBar({ Title, Desc, Value = { Min, Max, Default } ... }) shows in the top-right corner of the window
        function TabManager:ProgressBar(settings)
            return createProgressBar(settings)
        end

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

        -- Tab:create_preview_panel({ title = "ESP Preview", section = "right", height = 400, rig = "Auto", flag = "esp_rig", rotate = false })
        -- A panel for a whole column of the tab: a title and a big avatar in a framed box, looking at you. It is the same
        -- preview as Module:create_preview (Bind, SetHighlight, SetBox, SetName, SetHealth, SetRig, GetRig, SetRotation,
        -- Refresh), but it does not turn by itself unless you pass rotate = true, and it only works while its tab is open.
        -- Put the settings in the other column and Bind the preview to their flags.
        function TabManager:create_preview_panel(settings)
            settings = settings or {}
            local section = settings.section == 'left' and LeftSection or RightSection
            local height = math.clamp(settings.height or 400, 160, 412)

            local Panel = mk('Frame', {
                Name = 'PreviewPanel',
                Size = UDim2.fromOffset(241, height),
                BackgroundColor3 = CurrentTheme.ModuleBackground,
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                ClipsDescendants = true,
            }, section)
            mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Panel)
            local PanelStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Panel)

            local Title = mk('TextLabel', {
                Name = 'PreviewPanelTitle',
                Position = UDim2.fromOffset(12, 8),
                Size = UDim2.new(1, -24, 0, 16),
                BackgroundTransparency = 1,
                FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                TextSize = 11,
                TextColor3 = CurrentTheme.TextPrimary,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = settings.title or 'Preview',
            }, Panel)

            -- the framed box with the avatar
            local Box = mk('Frame', {
                Name = 'PreviewPanelBox',
                Position = UDim2.fromOffset(8, 30),
                Size = UDim2.new(1, -16, 1, -38),
                BackgroundColor3 = CurrentTheme.Card,
                BorderSizePixel = 0,
                ClipsDescendants = true,
            }, Panel)
            mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Box)
            local BoxStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Box)

            -- The connections to global signals end with the panel (when the tab is destroyed)
            local connections, themeCallbacks = {}, {}
            local function repaint()
                Panel.BackgroundColor3 = CurrentTheme.ModuleBackground
                PanelStroke.Color = CurrentTheme.Stroke
                Title.TextColor3 = CurrentTheme.TextPrimary
                Box.BackgroundColor3 = CurrentTheme.Card
                BoxStroke.Color = CurrentTheme.Stroke
                for _, callback in ipairs(themeCallbacks) do
                    callback()
                end
            end
            table.insert(Library._theme_hooks, repaint)

            Panel.Destroying:Connect(function()
                for _, connection in ipairs(connections) do
                    connection:Disconnect()
                end
                table.clear(connections)
                local position = table.find(Library._theme_hooks, repaint)
                if position then
                    table.remove(Library._theme_hooks, position)
                end
            end)

            settings.rotate = settings.rotate == true -- a panel looks at you unless you ask it to turn
            return createAvatarPreview(Box, settings, {
                isActive = function()
                    return isGuiShown(Panel)
                end,
                connect = function(signal, handler)
                    local connection = signal:Connect(handler)
                    table.insert(connections, connection)
                    return connection
                end,
                onTheme = function(callback)
                    table.insert(themeCallbacks, callback)
                end,
            })
        end

        function TabManager:create_module(settings: any)

            local LayoutOrderModule = 0;
            local ParentTab = self

            local ModuleManager = {
                _state = false,
                _size = 0,
                _multiplier = 0,
                _keys = {},         -- keys of Connections owned by this module
                _connections = {},  -- other connections owned by this module
            }

            -- Remember a key of the shared Connections table so Destroy can disconnect it
            local function trackKey(key)
                table.insert(ModuleManager._keys, key)
                return key
            end

            -- Connect to a global signal and disconnect it when the module is destroyed
            local function trackedConnect(signal, handler)
                local connection = signal:Connect(handler)
                table.insert(ModuleManager._connections, connection)
                return connection
            end

            if settings.section == 'right' then
                settings.section = RightSection
            else
                settings.section = LeftSection
            end

            local Module = Instance.new('Frame')
            Module.ClipsDescendants = true
            Module.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Module.BackgroundTransparency = 0.5
            Module.Position = UDim2.new(0.004115226212888956, 0, 0, 0)
            Module.Name = 'Module'
            Module.Size = UDim2.new(0, 241, 0, 93)
            Module.BorderSizePixel = 0
            Module.BackgroundColor3 = CurrentTheme.ModuleBackground
            Module.Parent = settings.section

            -- Track for Search
            table.insert(Library._all_modules, {
                frame = Module,
                title = string.lower(settings.title or "")
            })

            -- Handles for plugin support
            ModuleManager.Frame = Module
            if ParentTab.Modules then
                table.insert(ParentTab.Modules, ModuleManager)
            end

            -- Remove the module and every connection it owns
            function ModuleManager:Destroy()
                if ModuleManager._destroyed then
                    return
                end
                ModuleManager._destroyed = true

                if Library._close_picker then
                    pcall(Library._close_picker)
                end

                for _, connection in ipairs(ModuleManager._connections) do
                    pcall(function() connection:Disconnect() end)
                end
                table.clear(ModuleManager._connections)

                for _, key in ipairs(ModuleManager._keys) do
                    Connections:disconnect(key)
                end
                table.clear(ModuleManager._keys)

                Connections:disconnect(settings.flag .. '_keybind')
                Connections:disconnect(settings.flag .. '_input_began')
                Connections:disconnect(settings.flag .. '_keybind_end')
                if ModuleManager._cleanup_extras then
                    ModuleManager._cleanup_extras()
                end
                if Library._choosing_keybind then
                    Connections:disconnect('keybind_choose_start')
                    Library._choosing_keybind = false
                end

                for index, data in ipairs(Library._all_modules) do
                    if data.frame == Module then
                        table.remove(Library._all_modules, index)
                        break
                    end
                end

                if ParentTab.Modules then
                    local position = table.find(ParentTab.Modules, ModuleManager)
                    if position then
                        table.remove(ParentTab.Modules, position)
                    end
                end

                Module:Destroy()
            end

            local UIListLayout = Instance.new('UIListLayout')
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = Module
            
            local UICorner = Instance.new('UICorner')
            UICorner.CornerRadius = UDim.new(0, 5)
            UICorner.Parent = Module
            
            local UIStroke = Instance.new('UIStroke')
            UIStroke.Color = CurrentTheme.Stroke
            UIStroke.Transparency = 0.5
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.Parent = Module
            
            local Header = Instance.new('TextButton')
            Header.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            Header.TextColor3 = Color3.fromRGB(0, 0, 0)
            Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Header.Text = ''
            Header.AutoButtonColor = false
            Header.BackgroundTransparency = 1
            Header.Name = 'Header'
            Header.Size = UDim2.new(0, 241, 0, 93)
            Header.BorderSizePixel = 0
            Header.TextSize = 14
            Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Header.Parent = Module
            
            local Icon = Instance.new('ImageLabel')
            Icon.ImageColor3 = CurrentTheme.Accent
            Icon.ScaleType = Enum.ScaleType.Fit
            Icon.ImageTransparency = 0.699999988079071
            Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Icon.AnchorPoint = Vector2.new(0, 0.5)
            Icon.Image = 'rbxassetid://79095934438045'
            Icon.BackgroundTransparency = 1
            Icon.Position = UDim2.new(0.07100000232458115, 0, 0.8199999928474426, 0)
            Icon.Name = 'Icon'
            Icon.Size = UDim2.new(0, 15, 0, 15)
            Icon.BorderSizePixel = 0
            Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Icon.Parent = Header
            if settings.icon then
                -- Lucide name / asset id / URL for this module (tinted with the accent color)
                applyIcon(Icon, settings.icon, CurrentTheme.Accent)
                Icon.ImageTransparency = 0.3
            end
            
            local ModuleName = Instance.new('TextLabel')
            ModuleName.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
            ModuleName.TextColor3 = CurrentTheme.Accent
            ModuleName.TextTransparency = 0.20000000298023224
            if not settings.rich then
                ModuleName.Text = settings.title or "Skibidi"
            else
                ModuleName.RichText = true
                ModuleName.Text = settings.richtext or "<font color='rgb(255,0,0)'>" .. UI_NAME .. "</font> user"
            end;
            ModuleName.Name = 'ModuleName'
            ModuleName.Size = UDim2.new(0, 205, 0, 13)
            ModuleName.AnchorPoint = Vector2.new(0, 0.5)
            ModuleName.Position = UDim2.new(0.0729999989271164, 0, 0.23999999463558197, 0)
            ModuleName.BackgroundTransparency = 1
            ModuleName.TextXAlignment = Enum.TextXAlignment.Left
            ModuleName.BorderSizePixel = 0
            ModuleName.BorderColor3 = Color3.fromRGB(0, 0, 0)
            ModuleName.TextSize = 13
            ModuleName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            ModuleName.Parent = Header
            
            local Description = Instance.new('TextLabel')
            Description.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
            Description.TextColor3 = CurrentTheme.Accent
            Description.TextTransparency = 0.699999988079071
            Description.Text = settings.description
            Description.Name = 'Description'
            Description.Size = UDim2.new(0, 205, 0, 13)
            Description.AnchorPoint = Vector2.new(0, 0.5)
            Description.Position = UDim2.new(0.0729999989271164, 0, 0.41999998688697815, 0)
            Description.BackgroundTransparency = 1
            Description.TextXAlignment = Enum.TextXAlignment.Left
            Description.BorderSizePixel = 0
            Description.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Description.TextSize = 10
            Description.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Description.Parent = Header
            
            local Toggle = Instance.new('Frame')
            Toggle.Name = 'Toggle'
            Toggle.BackgroundTransparency = 0.699999988079071
            Toggle.Position = UDim2.new(0.8199999928474426, 0, 0.7570000290870667, 0)
            Toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Toggle.Size = UDim2.new(0, 25, 0, 12)
            Toggle.BorderSizePixel = 0
            Toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            Toggle.Parent = Header
            
            local UICorner = Instance.new('UICorner')
            UICorner.CornerRadius = UDim.new(1, 0)
            UICorner.Parent = Toggle
            
            local Circle = Instance.new('Frame')
            Circle.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Circle.AnchorPoint = Vector2.new(0, 0.5)
            Circle.BackgroundTransparency = 0.20000000298023224
            Circle.Position = UDim2.new(0, 0, 0.5, 0)
            Circle.Name = 'Circle'
            Circle.Size = UDim2.new(0, 12, 0, 12)
            Circle.BorderSizePixel = 0
            Circle.BackgroundColor3 = Color3.fromRGB(66, 80, 115)
            Circle.Parent = Toggle
            
            local UICorner = Instance.new('UICorner')
            UICorner.CornerRadius = UDim.new(1, 0)
            UICorner.Parent = Circle
            
            local Keybind = Instance.new('Frame')
            Keybind.Name = 'Keybind'
            Keybind.BackgroundTransparency = 0.699999988079071
            Keybind.Position = UDim2.new(0.15000000596046448, 0, 0.7350000143051147, 0)
            Keybind.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Keybind.Size = UDim2.new(0, 33, 0, 15)
            Keybind.BorderSizePixel = 0
            Keybind.BackgroundColor3 = CurrentTheme.Accent
            Keybind.Parent = Header
            
            local UICorner = Instance.new('UICorner')
            UICorner.CornerRadius = UDim.new(0, 3)
            UICorner.Parent = Keybind
            
            local TextLabel = Instance.new('TextLabel')
            TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
            TextLabel.TextColor3 = Color3.fromRGB(209, 222, 255)
            TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.Text = 'None'
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Size = UDim2.new(0, 25, 0, 13)
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
            TextLabel.BorderSizePixel = 0
            TextLabel.TextSize = 10
            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.Parent = Keybind
            
            local Divider = Instance.new('Frame')
            Divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Divider.AnchorPoint = Vector2.new(0.5, 0)
            Divider.BackgroundTransparency = 0.5
            Divider.Position = UDim2.new(0.5, 0, 0.6200000047683716, 0)
            Divider.Name = 'Divider'
            Divider.Size = UDim2.new(0, 241, 0, 1)
            Divider.BorderSizePixel = 0
            Divider.BackgroundColor3 = CurrentTheme.Stroke
            Divider.Parent = Header
            
            local Divider = Instance.new('Frame')
            Divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Divider.AnchorPoint = Vector2.new(0.5, 0)
            Divider.BackgroundTransparency = 0.5
            Divider.Position = UDim2.new(0.5, 0, 1, 0)
            Divider.Name = 'Divider'
            Divider.Size = UDim2.new(0, 241, 0, 1)
            Divider.BorderSizePixel = 0
            Divider.BackgroundColor3 = CurrentTheme.Stroke
            Divider.Parent = Header
            
            local Options = Instance.new('Frame')
            Options.Name = 'Options'
            Options.BackgroundTransparency = 1
            Options.Position = UDim2.new(0, 0, 1, 0)
            Options.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Options.Size = UDim2.new(0, 241, 0, 8)
            Options.BorderSizePixel = 0
            Options.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Options.Parent = Module

            local UIPadding = Instance.new('UIPadding')
            UIPadding.PaddingTop = UDim.new(0, 8)
            UIPadding.Parent = Options

            local UIListLayout = Instance.new('UIListLayout')
            UIListLayout.Padding = UDim.new(0, 5)
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = Options

            UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if ModuleManager._state then
                    ModuleManager:refresh_size()
                end
            end)

            local function get_options_height()
                local layout = Options:FindFirstChildOfClass("UIListLayout")
                local contentY = layout and layout.AbsoluteContentSize.Y or 0
                local trackedHeight = ModuleManager._size or 0

                -- Keep enough room for layout padding and the last control.
                local measuredHeight = contentY + 20
                -- open dropdowns are counted in _multiplier, an open color picker in _size
                local fallbackHeight = trackedHeight + (ModuleManager._multiplier or 0) + 20

                return math.max(measuredHeight, fallbackHeight)
            end

            -- Scroll the column so an expanded control (an open dropdown, a color picker) is fully visible
            function ModuleManager:reveal(target, delaySeconds)
                task.delay(delaySeconds or 0.1, function()
                    local section = settings.section
                    if not target.Parent or not section.Parent then
                        return
                    end

                    local scale = math.max(UIScale.Scale, 0.01)
                    local overflow = (target.AbsolutePosition.Y + target.AbsoluteSize.Y) - (section.AbsolutePosition.Y + section.AbsoluteSize.Y)
                    if overflow > -12 then
                        local maxScroll = math.max(section.AbsoluteCanvasSize.Y - section.AbsoluteWindowSize.Y, 0)
                        section.CanvasPosition = Vector2.new(0, math.min(section.CanvasPosition.Y + (overflow + 12) / scale, maxScroll))
                    end
                end)
            end

            function ModuleManager:refresh_size()
                if not ModuleManager._state then
                    return
                end

                local optionsHeight = get_options_height()

                Options.Size = UDim2.fromOffset(241, optionsHeight)
                Module.Size = UDim2.fromOffset(241, 93 + optionsHeight)
            end

            -- UIListLayout can update its content size one frame after a control
            -- is inserted. Recalculate after the layout has settled so the last
            -- control is not clipped by Module.ClipsDescendants.
            local function schedule_size_refresh()
                task.defer(function()
                    task.defer(function()
                        ModuleManager:refresh_size()
                    end)
                end)
            end

            Options.ChildAdded:Connect(schedule_size_refresh)
            Options.ChildRemoved:Connect(schedule_size_refresh)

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

            function ModuleManager:create_paragraph(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1;

                local ParagraphManager = {}
                
                if self._size == 0 then
                    self._size = 11
                end
            
                self._size += settings.customScale or 70
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
            
                Options.Size = UDim2.fromOffset(241, self._size)
            
                -- Container Frame
                local Paragraph = Instance.new('Frame')
                Paragraph.BackgroundColor3 = CurrentTheme.Card
                Paragraph.BackgroundTransparency = 0.1
                Paragraph.Size = UDim2.new(0, 207, 0, 30) -- Initial size, auto-resized later
                Paragraph.BorderSizePixel = 0
                Paragraph.Name = "Paragraph"
                Paragraph.AutomaticSize = Enum.AutomaticSize.Y -- Support auto-resizing height
                Paragraph.Parent = Options
                Paragraph.LayoutOrder = LayoutOrderModule;
            
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(0, 4)
                UICorner.Parent = Paragraph
            
                -- Title Label
                local Title = Instance.new('TextLabel')
                Title.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                Title.TextColor3 = CurrentTheme.TextPrimary
                Title.Text = settings.title or "Title"
                Title.Size = UDim2.new(1, -10, 0, 20)
                Title.Position = UDim2.new(0, 5, 0, 5)
                Title.BackgroundTransparency = 1
                Title.TextXAlignment = Enum.TextXAlignment.Left
                Title.TextYAlignment = Enum.TextYAlignment.Center
                Title.TextSize = 12
                Title.AutomaticSize = Enum.AutomaticSize.XY
                Title.Parent = Paragraph
            
                -- Body Text
                local Body = Instance.new('TextLabel')
                Body.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Body.TextColor3 = CurrentTheme.TextSecondary
                
                if not settings.rich then
                    Body.Text = settings.text or "Skibidi"
                else
                    Body.RichText = true
                    Body.Text = settings.richtext or "<font color='rgb(255,0,0)'>" .. UI_NAME .. "</font> user"
                end
                
                Body.Size = UDim2.new(1, -10, 0, 20)
                Body.Position = UDim2.new(0, 5, 0, 30)
                Body.BackgroundTransparency = 1
                Body.TextXAlignment = Enum.TextXAlignment.Left
                Body.TextYAlignment = Enum.TextYAlignment.Top
                Body.TextSize = 11
                Body.TextWrapped = true
                Body.AutomaticSize = Enum.AutomaticSize.XY
                Body.Parent = Paragraph
            
                -- Hover effect for Paragraph (optional)
                Paragraph.MouseEnter:Connect(function()
                    TweenService:Create(Paragraph, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Card:Lerp(CurrentTheme.Accent, 0.15)
                    }):Play()
                end)
            
                Paragraph.MouseLeave:Connect(function()
                    TweenService:Create(Paragraph, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Card
                    }):Play()
                end)

                return ParagraphManager
            end

            function ModuleManager:create_text(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
            
                local TextManager = {}
            
                if self._size == 0 then
                    self._size = 11
                end
            
                self._size += settings.customScale or 50 -- Adjust the default height for text elements
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
            
                Options.Size = UDim2.fromOffset(241, self._size)
            
                -- Container Frame
                local TextFrame = Instance.new('Frame')
                TextFrame.BackgroundColor3 = CurrentTheme.Card
                TextFrame.BackgroundTransparency = 0.1
                TextFrame.Size = UDim2.new(0, 207, 0, settings.CustomYSize) -- Initial size, auto-resized later
                TextFrame.BorderSizePixel = 0
                TextFrame.Name = "Text"
                TextFrame.AutomaticSize = Enum.AutomaticSize.Y -- Support auto-resizing height
                TextFrame.Parent = Options
                TextFrame.LayoutOrder = LayoutOrderModule
            
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(0, 4)
                UICorner.Parent = TextFrame
            
                -- Body Text
                local Body = Instance.new('TextLabel')
                Body.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Body.TextColor3 = CurrentTheme.TextSecondary
            
                if not settings.rich then
                    Body.Text = settings.text or "Skibidi" -- Default text
                else
                    Body.RichText = true
                    Body.Text = settings.richtext or "<font color='rgb(255,0,0)'>" .. UI_NAME .. "</font> user" -- Default rich text
                end
            
                Body.Size = UDim2.new(1, -10, 1, 0)
                Body.Position = UDim2.new(0, 5, 0, 5)
                Body.BackgroundTransparency = 1
                Body.TextXAlignment = Enum.TextXAlignment.Left
                Body.TextYAlignment = Enum.TextYAlignment.Top
                Body.TextSize = 10
                Body.TextWrapped = true
                Body.AutomaticSize = Enum.AutomaticSize.XY
                Body.Parent = TextFrame
            
                -- Hover effect for TextFrame (optional)
                TextFrame.MouseEnter:Connect(function()
                    TweenService:Create(TextFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Card:Lerp(CurrentTheme.Accent, 0.15)
                    }):Play()
                end)
            
                TextFrame.MouseLeave:Connect(function()
                    TweenService:Create(TextFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundColor3 = CurrentTheme.Card
                    }):Play()
                end)

                function TextManager:Set(new_settings)
                    if not new_settings.rich then
                        Body.Text = new_settings.text or "Skibidi" -- Default text
                    else
                        Body.RichText = true
                        Body.Text = new_settings.richtext or "<font color='rgb(255,0,0)'>" .. UI_NAME .. "</font> user" -- Default rich text
                    end
                end;
            
                return TextManager
            end
            function ModuleManager:create_textbox(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
            
                local TextboxManager = {
                    _text = ""
                }
            
                if self._size == 0 then
                    self._size = 11
                end
            
                self._size += 32
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
            
                Options.Size = UDim2.fromOffset(241, self._size)
            
                local Label = Instance.new('TextLabel')
                Label.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                Label.TextColor3 = CurrentTheme.TextPrimary
                Label.TextTransparency = 0.2
                Label.Text = settings.title or "Enter text"
                Label.Size = UDim2.new(0, 207, 0, 13)
                Label.AnchorPoint = Vector2.new(0, 0)
                Label.Position = UDim2.new(0, 0, 0, 0)
                Label.BackgroundTransparency = 1
                Label.TextXAlignment = Enum.TextXAlignment.Left
                Label.BorderSizePixel = 0
                Label.Parent = Options
                Label.TextSize = 10;
                Label.LayoutOrder = LayoutOrderModule
            
                local Textbox = Instance.new('TextBox')
                Textbox.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Textbox.TextColor3 = CurrentTheme.TextPrimary
                Textbox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Textbox.PlaceholderText = settings.placeholder or "Enter text..."
                Textbox.Text = Library._config._flags[settings.flag] or ""
                Textbox.Name = 'Textbox'
                Textbox.Size = UDim2.new(0, 207, 0, 15)
                Textbox.BorderSizePixel = 0
                Textbox.TextSize = 10
                Textbox.BackgroundColor3 = CurrentTheme.Accent
                Textbox.BackgroundTransparency = 0.9
                Textbox.ClearTextOnFocus = false
                Textbox.Parent = Options
                Textbox.LayoutOrder = LayoutOrderModule
            
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(0, 4)
                UICorner.Parent = Textbox
            
                function TextboxManager:update_text(text: string)
                    self._text = text
                    Library._config._flags[settings.flag] = self._text
                    Config:save(game.GameId, Library._config)
                    settings.callback(self._text)
                end
            
                if Library:flag_type(settings.flag, 'string') then
                    TextboxManager:update_text(Library._config._flags[settings.flag])
                end
            
                Textbox.FocusLost:Connect(function()
                    TextboxManager:update_text(Textbox.Text)
                end)
            
                registerControl(settings.flag, function()
                    local text = Library._config._flags[settings.flag]
                    if type(text) ~= 'string' then
                        text = ''
                    end
                    Textbox.Text = text
                    TextboxManager:update_text(text)
                end, false)

                return TextboxManager
            end   

            function ModuleManager:create_checkbox(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
                local CheckboxManager = { _state = false }
            
                if self._size == 0 then
                    self._size = 11
                end
                self._size += 20
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)
            
                local Checkbox = Instance.new("TextButton")
                Checkbox.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Checkbox.TextColor3 = Color3.fromRGB(0, 0, 0)
                Checkbox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Checkbox.Text = ""
                Checkbox.AutoButtonColor = false
                Checkbox.BackgroundTransparency = 1
                Checkbox.Name = "Checkbox"
                Checkbox.Size = UDim2.new(0, 207, 0, 15)
                Checkbox.BorderSizePixel = 0
                Checkbox.TextSize = 14
                Checkbox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                Checkbox.Parent = Options
                Checkbox.LayoutOrder = LayoutOrderModule
            
                local TitleLabel = Instance.new("TextLabel")
                TitleLabel.Name = "TitleLabel"
                if SelectedLanguage == "th" then
                    TitleLabel.FontFace = Font.new("rbxasset://fonts/families/NotoSansThai.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TitleLabel.TextSize = 13
                else
                    TitleLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TitleLabel.TextSize = 11
                end
                TitleLabel.TextColor3 = CurrentTheme.TextPrimary
                TitleLabel.TextTransparency = 0.2
                TitleLabel.Text = settings.title or "Skibidi"
                TitleLabel.Size = UDim2.new(0, 142, 0, 13)
                TitleLabel.AnchorPoint = Vector2.new(0, 0.5)
                TitleLabel.Position = UDim2.new(0, 0, 0.5, 0)
                TitleLabel.BackgroundTransparency = 1
                TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
                TitleLabel.Parent = Checkbox

                local KeybindBox = Instance.new("Frame")
                KeybindBox.Name = "KeybindBox"
                KeybindBox.Size = UDim2.fromOffset(14, 14)
                KeybindBox.Position = UDim2.new(1, -35, 0.5, 0)
                KeybindBox.AnchorPoint = Vector2.new(0, 0.5)
                KeybindBox.BackgroundColor3 = CurrentTheme.Accent
                KeybindBox.BorderSizePixel = 0
                KeybindBox.Parent = Checkbox
            
                local KeybindCorner = Instance.new("UICorner")
                KeybindCorner.CornerRadius = UDim.new(0, 4)
                KeybindCorner.Parent = KeybindBox
            
                local KeybindLabel = Instance.new("TextLabel")
                KeybindLabel.Name = "KeybindLabel"
                KeybindLabel.Size = UDim2.new(1, 0, 1, 0)
                KeybindLabel.BackgroundTransparency = 1
                KeybindLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
                KeybindLabel.TextScaled = false
                KeybindLabel.TextSize = 10
                KeybindLabel.Font = Enum.Font.SourceSans
                KeybindLabel.Text = Library._config._keybinds[settings.flag] 
                    and string.gsub(tostring(Library._config._keybinds[settings.flag]), "Enum.KeyCode.", "") 
                    or "..."
                KeybindLabel.Parent = KeybindBox
            
                local Box = Instance.new("Frame")
                Box.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Box.AnchorPoint = Vector2.new(1, 0.5)
                Box.BackgroundTransparency = 0.9
                Box.Position = UDim2.new(1, 0, 0.5, 0)
                Box.Name = "Box"
                Box.Size = UDim2.new(0, 15, 0, 15)
                Box.BorderSizePixel = 0
                Box.BackgroundColor3 = CurrentTheme.Accent
                Box.Parent = Checkbox
            
                local BoxCorner = Instance.new("UICorner")
                BoxCorner.CornerRadius = UDim.new(0, 4)
                BoxCorner.Parent = Box
            
                local Fill = Instance.new("Frame")
                Fill.AnchorPoint = Vector2.new(0.5, 0.5)
                Fill.BackgroundTransparency = 0.2
                Fill.Position = UDim2.new(0.5, 0, 0.5, 0)
                Fill.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Fill.Name = "Fill"
                Fill.BorderSizePixel = 0
                Fill.BackgroundColor3 = CurrentTheme.Accent
                Fill.Parent = Box
            
                local FillCorner = Instance.new("UICorner")
                FillCorner.CornerRadius = UDim.new(0, 3)
                FillCorner.Parent = Fill
            
                function CheckboxManager:change_state(state: boolean)
                    self._state = state
                    if self._state then
                        TweenService:Create(Box, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.7
                        }):Play()
                        TweenService:Create(Fill, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(9, 9)
                        }):Play()
                    else
                        TweenService:Create(Box, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.9
                        }):Play()
                        TweenService:Create(Fill, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(0, 0)
                        }):Play()
                    end
                    Library._config._flags[settings.flag] = self._state
                    Config:save(game.GameId, Library._config)
                    settings.callback(self._state)
                end
            
                if Library:flag_type(settings.flag, "boolean") then
                    CheckboxManager:change_state(Library._config._flags[settings.flag])
                end
            
                Checkbox.MouseButton1Click:Connect(function()
                    CheckboxManager:change_state(not CheckboxManager._state)
                end)
            
                Checkbox.InputBegan:Connect(function(input, gameProcessed)
                    if gameProcessed then return end
                    if input.UserInputType ~= Enum.UserInputType.MouseButton3 then return end
                    if Library._choosing_keybind then return end
            
                    Library._choosing_keybind = true
                    local chooseConnection
                    chooseConnection = UserInputService.InputBegan:Connect(function(keyInput, processed)
                        if processed then return end
                        if keyInput.UserInputType ~= Enum.UserInputType.Keyboard then return end
                        if keyInput.KeyCode == Enum.KeyCode.Unknown then return end
            
                        if keyInput.KeyCode == Enum.KeyCode.Backspace then
                            ModuleManager:scale_keybind(true)
                            Library._config._keybinds[settings.flag] = nil
                            Config:save(game.GameId, Library._config)
                            KeybindLabel.Text = "..."
                            if Connections[settings.flag .. "_keybind"] then
                                Connections[settings.flag .. "_keybind"]:Disconnect()
                                Connections[settings.flag .. "_keybind"] = nil
                            end
                            chooseConnection:Disconnect()
                            Library._choosing_keybind = false
                            return
                        end
            
                        chooseConnection:Disconnect()
                        Library._config._keybinds[settings.flag] = tostring(keyInput.KeyCode)
                        Config:save(game.GameId, Library._config)
                        if Connections[settings.flag .. "_keybind"] then
                            Connections[settings.flag .. "_keybind"]:Disconnect()
                            Connections[settings.flag .. "_keybind"] = nil
                        end
                        ModuleManager:connect_keybind()
                        ModuleManager:scale_keybind()
                        Library._choosing_keybind = false
            
                        local keybind_string = string.gsub(tostring(Library._config._keybinds[settings.flag]), "Enum.KeyCode.", "")
                        KeybindLabel.Text = keybind_string
                    end)
                end)
            
                local keyPressConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                    if gameProcessed then return end
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        local storedKey = Library._config._keybinds[settings.flag]
                        if storedKey and tostring(input.KeyCode) == storedKey then
                            CheckboxManager:change_state(not CheckboxManager._state)
                        end
                    end
                end)
                Connections[settings.flag .. "_keypress"] = keyPressConnection
                trackKey(settings.flag .. "_keypress")
            
                registerControl(settings.flag, function()
                    local value = Library._config._flags[settings.flag] == true
                    if CheckboxManager._state ~= value then
                        CheckboxManager:change_state(value)
                    end
                end, false)

                return CheckboxManager
            end

            function ModuleManager:create_divider(settings: any)
                -- Layout order management
                LayoutOrderModule = LayoutOrderModule + 1;
            
                if self._size == 0 then
                    self._size = 11
                end
            
                self._size += 27
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end

                local dividerHeight = 1
                local dividerWidth = 207 -- Adjust this to fit your UI width
            
                -- Create the outer frame to control spacing above and below
                local OuterFrame = Instance.new('Frame')
                OuterFrame.Size = UDim2.new(0, dividerWidth, 0, 20) -- Height here controls spacing above and below
                OuterFrame.BackgroundTransparency = 1 -- Fully invisible
                OuterFrame.Name = 'OuterFrame'
                OuterFrame.Parent = Options
                OuterFrame.LayoutOrder = LayoutOrderModule

                if settings and settings.showtopic then
                    local TextLabel = Instance.new('TextLabel')
                    TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextColor3 = CurrentTheme.TextPrimary -- 154, 182, 255
                    TextLabel.TextTransparency = 0
                    TextLabel.Text = settings.title
                    TextLabel.Size = UDim2.new(0, 153, 0, 13)
                    TextLabel.Position = UDim2.new(0.5, 0, 0.501, 0)
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
                    TextLabel.BorderSizePixel = 0
                    TextLabel.AnchorPoint = Vector2.new(0.5,0.5)
                    TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    TextLabel.TextSize = 11
                    TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    TextLabel.ZIndex = 3;
                    TextLabel.TextStrokeTransparency = 0;
                    TextLabel.Parent = OuterFrame
                end;
                
                if not settings or settings and not settings.disableline then
                    -- Create the inner divider frame that will be placed in the middle of the OuterFrame
                    local Divider = Instance.new('Frame')
                    Divider.Size = UDim2.new(1, 0, 0, dividerHeight)
                    Divider.BackgroundColor3 = CurrentTheme.TextPrimary -- same color as the UI text
                    Divider.BorderSizePixel = 0
                    Divider.Name = 'ControlDivider'
                    Divider.Parent = OuterFrame
                    Divider.ZIndex = 2;
                    Divider.Position = UDim2.new(0, 0, 0.5, -dividerHeight / 2) -- Center the divider vertically in the OuterFrame
                
                    -- Add a UIGradient to the divider for left and right transparency
                    local Gradient = Instance.new('UIGradient')
                    Gradient.Parent = Divider
                    Gradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),  -- white keeps the divider's own color
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)), -- Keep it white in the middle
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))  -- the fade comes from Transparency below
                    })
                    Gradient.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),   
                        NumberSequenceKeypoint.new(0.5, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                    Gradient.Rotation = 0 -- Horizontal gradient (fade from left to right)
                
                    -- Optionally, you can add a corner radius for rounded ends
                    local UICorner = Instance.new('UICorner')
                    UICorner.CornerRadius = UDim.new(0, 2) -- Small corner radius for smooth edges
                    UICorner.Parent = Divider

                end;
            
                return true;
            end
            
            function ModuleManager:create_slider(settings: any)

                LayoutOrderModule = LayoutOrderModule + 1

                local SliderManager = {}
                trackKey('slider_drag_' .. settings.flag)
                trackKey('slider_input_' .. settings.flag)

                if self._size == 0 then
                    self._size = 11
                end

                self._size += 27

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end

                Options.Size = UDim2.fromOffset(241, self._size)

                local Slider = Instance.new('TextButton')
                Slider.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal);
                Slider.TextSize = 14;
                Slider.TextColor3 = Color3.fromRGB(0, 0, 0)
                Slider.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Slider.Text = ''
                Slider.AutoButtonColor = false
                Slider.BackgroundTransparency = 1
                Slider.Name = 'Slider'
                Slider.Size = UDim2.new(0, 207, 0, 22)
                Slider.BorderSizePixel = 0
                Slider.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                Slider.Parent = Options
                Slider.LayoutOrder = LayoutOrderModule
                
                local TextLabel = Instance.new('TextLabel')
                if SelectedLanguage == "th" then
                    TextLabel.FontFace = Font.new("rbxasset://fonts/families/NotoSansThai.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextSize = 13;
                else
                    TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextSize = 11;
                end;
                TextLabel.TextColor3 = CurrentTheme.TextPrimary
                TextLabel.TextTransparency = 0.20000000298023224
                TextLabel.Text = settings.title
                TextLabel.Size = UDim2.new(0, 153, 0, 13)
                TextLabel.Position = UDim2.new(0, 0, 0.05000000074505806, 0)
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.BorderSizePixel = 0
                TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.Parent = Slider
                
                local Drag = Instance.new('Frame')
                Drag.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Drag.AnchorPoint = Vector2.new(0.5, 1)
                Drag.BackgroundTransparency = 0.8999999761581421
                Drag.Position = UDim2.new(0.5, 0, 0.949999988079071, 0)
                Drag.Name = 'Drag'
                Drag.Size = UDim2.new(0, 207, 0, 4)
                Drag.BorderSizePixel = 0
                Drag.BackgroundColor3 = CurrentTheme.Accent
                Drag.Parent = Slider
                
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(1, 0)
                UICorner.Parent = Drag
                
                local Fill = Instance.new('Frame')
                Fill.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Fill.AnchorPoint = Vector2.new(0, 0.5)
                Fill.BackgroundTransparency = 0
                Fill.Position = UDim2.new(0, 0, 0.5, 0)
                Fill.Name = 'SliderFill'
                Fill.Size = UDim2.new(0, 103, 0, 4)
                Fill.BorderSizePixel = 0
                Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Fill.Parent = Drag
                
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(0, 3)
                UICorner.Parent = Fill
                
                -- left_color is the color on the left of the fill (default white); the right end of the fill moves
                -- towards max_color (default black) and reaches it when the slider is dragged to the maximum
                local leftColor = settings.left_color or Color3.fromRGB(255, 255, 255)
                local maxColor = settings.max_color or Color3.fromRGB(0, 0, 0)
                local UIGradient = Instance.new('UIGradient')
                UIGradient.Color = ColorSequence.new(leftColor, leftColor)
                UIGradient.Parent = Fill
                
                local Circle = Instance.new('Frame')
                Circle.AnchorPoint = Vector2.new(1, 0.5)
                Circle.Name = 'Circle'
                Circle.Position = UDim2.new(1, 0, 0.5, 0)
                Circle.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Circle.Size = UDim2.new(0, 6, 0, 6)
                Circle.BorderSizePixel = 0
                Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Circle.Parent = Fill
                
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(1, 0)
                UICorner.Parent = Circle
                
                local Value = Instance.new('TextLabel')
                Value.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                Value.TextColor3 = CurrentTheme.TextPrimary
                Value.TextTransparency = 0.20000000298023224
                Value.Text = '50'
                Value.Name = 'Value'
                Value.Size = UDim2.new(0, 42, 0, 13)
                Value.AnchorPoint = Vector2.new(1, 0)
                Value.Position = UDim2.new(1, 0, 0, 0)
                Value.BackgroundTransparency = 1
                Value.TextXAlignment = Enum.TextXAlignment.Right
                Value.BorderSizePixel = 0
                Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Value.TextSize = 10
                Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Value.Parent = Slider

                local bubble = createValueBubble(Drag)

                function SliderManager:set_percentage(percentage: number)
                    local rounded_number = 0

                    if settings.round_number then
                        rounded_number = math.floor(percentage)
                    else
                        rounded_number = math.floor(percentage * 10) / 10
                    end

                    percentage = (percentage - settings.minimum_value) / (settings.maximum_value - settings.minimum_value)
                    UIGradient.Color = ColorSequence.new(leftColor, leftColor:Lerp(maxColor, math.clamp(percentage, 0, 1)))
                    
                    local slider_size = math.clamp(percentage, 0.02, 1) * Drag.Size.X.Offset
                    local number_threshold = math.clamp(rounded_number, settings.minimum_value, settings.maximum_value)
    
                    Library._config._flags[settings.flag] = number_threshold
                    Value.Text = number_threshold
                    if bubble then
                        bubble.Move(slider_size, number_threshold)
                    end
    
                    TweenService:Create(Fill, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2.fromOffset(slider_size, Drag.Size.Y.Offset)
                    }):Play()
    
                    settings.callback(number_threshold)
                end

                function SliderManager:update()
                    local mouse_position = (mouse.X - Drag.AbsolutePosition.X) / Drag.Size.X.Offset
                    local percentage = settings.minimum_value + (settings.maximum_value - settings.minimum_value) * mouse_position

                    self:set_percentage(percentage)
                end

                function SliderManager:input()
                    SliderManager:update()
                    if bubble then
                        bubble.Show(true)
                    end
    
                    Connections['slider_drag_'..settings.flag] = mouse.Move:Connect(function()
                        SliderManager:update()
                    end)
                    
                    Connections['slider_input_'..settings.flag] = UserInputService.InputEnded:Connect(function(input: InputObject, process: boolean)
                        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end
    
                        Connections:disconnect('slider_drag_'..settings.flag)
                        Connections:disconnect('slider_input_'..settings.flag)
                        if bubble then
                            bubble.Show(false)
                        end

                        if not settings.ignoresaved then
                            Config:save(game.GameId, Library._config);
                        end;
                    end)
                end


                if Library:flag_type(settings.flag, 'number') then
                    if not settings.ignoresaved then
                        SliderManager:set_percentage(Library._config._flags[settings.flag]);
                    else
                        SliderManager:set_percentage(settings.value);
                    end;
                else
                    SliderManager:set_percentage(settings.value);
                end;
    
                Slider.MouseButton1Down:Connect(function()
                    SliderManager:input()
                end)

                registerControl(settings.flag, function()
                    local value = Library._config._flags[settings.flag]
                    if settings.ignoresaved or type(value) ~= 'number' then
                        value = settings.value
                    end
                    SliderManager:set_percentage(value)
                end, false)

                return SliderManager
            end

            function ModuleManager:create_range_slider(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1

                local RangeSliderManager = {
                    min_value = settings.min_value or settings.minimum_value or 0,
                    max_value = settings.max_value or settings.maximum_value or 100,
                }

                if self._size == 0 then
                    self._size = 11
                end
                self._size += 27

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Slider = Instance.new('TextButton')
                Slider.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Slider.TextSize = 14
                Slider.TextColor3 = Color3.fromRGB(0, 0, 0)
                Slider.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Slider.Text = ''
                Slider.AutoButtonColor = false
                Slider.BackgroundTransparency = 1
                Slider.Name = 'RangeSlider'
                Slider.Size = UDim2.new(0, 207, 0, 22)
                Slider.BorderSizePixel = 0
                Slider.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                Slider.Parent = Options
                Slider.LayoutOrder = LayoutOrderModule

                local TextLabel = Instance.new('TextLabel')
                if SelectedLanguage == "th" then
                    TextLabel.FontFace = Font.new("rbxasset://fonts/families/NotoSansThai.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextSize = 13
                else
                    TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextSize = 11
                end
                TextLabel.TextColor3 = CurrentTheme.TextPrimary
                TextLabel.TextTransparency = 0.2
                TextLabel.Text = settings.title or "Range"
                TextLabel.Size = UDim2.new(0, 153, 0, 13)
                TextLabel.Position = UDim2.new(0, 0, 0.05, 0)
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.BorderSizePixel = 0
                TextLabel.Parent = Slider

                local Drag = Instance.new('Frame')
                Drag.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Drag.AnchorPoint = Vector2.new(0.5, 1)
                Drag.BackgroundTransparency = 0.9
                Drag.Position = UDim2.new(0.5, 0, 0.95, 0)
                Drag.Name = 'Drag'
                Drag.Size = UDim2.new(0, 207, 0, 4)
                Drag.BorderSizePixel = 0
                Drag.BackgroundColor3 = CurrentTheme.Accent
                Drag.Parent = Slider

                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(1, 0)
                UICorner.Parent = Drag

                local Fill = Instance.new('Frame')
                Fill.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Fill.AnchorPoint = Vector2.new(0, 0.5)
                Fill.BackgroundTransparency = 0
                Fill.Position = UDim2.new(0, 0, 0.5, 0)
                Fill.Name = 'SliderFill'
                Fill.Size = UDim2.new(0, 0, 0, 4)
                Fill.BorderSizePixel = 0
                Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Fill.Parent = Drag

                local UICornerFill = Instance.new('UICorner')
                UICornerFill.CornerRadius = UDim.new(0, 3)
                UICornerFill.Parent = Fill

                -- left_color on the left of the fill (default white); the right end moves towards max_color
                -- (default black) and reaches it when the right thumb is at the maximum
                local leftColor = settings.left_color or Color3.fromRGB(255, 255, 255)
                local maxColor = settings.max_color or Color3.fromRGB(0, 0, 0)
                local FillGradient = Instance.new('UIGradient')
                FillGradient.Color = ColorSequence.new(leftColor, leftColor)
                FillGradient.Parent = Fill

                local MinThumb = Instance.new('Frame')
                MinThumb.AnchorPoint = Vector2.new(0.5, 0.5)
                MinThumb.Name = 'MinThumb'
                MinThumb.Position = UDim2.new(0, 0, 0.5, 0)
                MinThumb.Size = UDim2.new(0, 8, 0, 8)
                MinThumb.BorderSizePixel = 0
                MinThumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                MinThumb.Parent = Drag

                local MinCorner = Instance.new('UICorner')
                MinCorner.CornerRadius = UDim.new(1, 0)
                MinCorner.Parent = MinThumb

                local MaxThumb = Instance.new('Frame')
                MaxThumb.AnchorPoint = Vector2.new(0.5, 0.5)
                MaxThumb.Name = 'MaxThumb'
                MaxThumb.Position = UDim2.new(1, 0, 0.5, 0)
                MaxThumb.Size = UDim2.new(0, 8, 0, 8)
                MaxThumb.BorderSizePixel = 0
                MaxThumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                MaxThumb.Parent = Drag

                local MaxCorner = Instance.new('UICorner')
                MaxCorner.CornerRadius = UDim.new(1, 0)
                MaxCorner.Parent = MaxThumb

                local ValueDisplay = Instance.new('TextLabel')
                ValueDisplay.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                ValueDisplay.TextColor3 = CurrentTheme.TextPrimary
                ValueDisplay.TextTransparency = 0.2
                ValueDisplay.Text = string.format("%.1f - %.1f", RangeSliderManager.min_value, RangeSliderManager.max_value)
                ValueDisplay.Name = 'Value'
                ValueDisplay.Size = UDim2.new(0, 80, 0, 13)
                ValueDisplay.AnchorPoint = Vector2.new(1, 0)
                ValueDisplay.Position = UDim2.new(1, 0, 0, 0)
                ValueDisplay.BackgroundTransparency = 1
                ValueDisplay.TextXAlignment = Enum.TextXAlignment.Right
                ValueDisplay.TextSize = 10
                ValueDisplay.Parent = Slider

                local bubble = createValueBubble(Drag)

                local min_val = settings.minimum_value or 0
                local max_val = settings.maximum_value or 100

                function RangeSliderManager:update_positions(animate)
                    local min_percent = math.clamp((self.min_value - min_val) / (max_val - min_val), 0, 1)
                    local max_percent = math.clamp((self.max_value - min_val) / (max_val - min_val), 0, 1)
                    FillGradient.Color = ColorSequence.new(leftColor, leftColor:Lerp(maxColor, max_percent))

                    if animate then
                        TweenService:Create(MinThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {Position = UDim2.new(min_percent, 0, 0.5, 0)}):Play()
                        TweenService:Create(MaxThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {Position = UDim2.new(max_percent, 0, 0.5, 0)}):Play()
                        TweenService:Create(Fill, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
                            Size = UDim2.new(max_percent - min_percent, 0, 1, 0),
                            Position = UDim2.new(min_percent, 0, 0.5, 0)
                        }):Play()
                    else
                        MinThumb.Position = UDim2.new(min_percent, 0, 0.5, 0)
                        MaxThumb.Position = UDim2.new(max_percent, 0, 0.5, 0)
                        Fill.Size = UDim2.new(max_percent - min_percent, 0, 1, 0)
                        Fill.Position = UDim2.new(min_percent, 0, 0.5, 0)
                    end

                    if settings.round_number then
                        ValueDisplay.Text = string.format("%d - %d", math.floor(self.min_value), math.floor(self.max_value))
                    else
                        ValueDisplay.Text = string.format("%.1f - %.1f", self.min_value, self.max_value)
                    end

                    Library._config._flags[settings.flag .. "_min"] = self.min_value
                    Library._config._flags[settings.flag .. "_max"] = self.max_value
                    Config:save(game.GameId, Library._config)

                    if settings.callback then
                        settings.callback(self.min_value, self.max_value)
                    end
                end

                local active_thumb = nil

                Slider.InputBegan:Connect(function(input)
                    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end

                    local mouse_pos = mouse.X - Drag.AbsolutePosition.X
                    local total_width = Drag.AbsoluteSize.X
                    local min_pixel = ((RangeSliderManager.min_value - min_val) / (max_val - min_val)) * total_width
                    local max_pixel = ((RangeSliderManager.max_value - min_val) / (max_val - min_val)) * total_width

                    if math.abs(mouse_pos - min_pixel) < math.abs(mouse_pos - max_pixel) then
                        active_thumb = "min"
                    else
                        active_thumb = "max"
                    end
                    if bubble then
                        bubble.Show(true)
                    end
                end)

                trackedConnect(UserInputService.InputChanged, function(input)
                    if not active_thumb then return end
                    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end

                    local mouse_pos = math.clamp(mouse.X - Drag.AbsolutePosition.X, 0, Drag.AbsoluteSize.X)
                    local percentage = mouse_pos / Drag.AbsoluteSize.X
                    local new_value = min_val + (max_val - min_val) * percentage

                    if active_thumb == "min" then
                        RangeSliderManager.min_value = math.clamp(new_value, min_val, RangeSliderManager.max_value)
                    else
                        RangeSliderManager.max_value = math.clamp(new_value, RangeSliderManager.min_value, max_val)
                    end
                    RangeSliderManager:update_positions(false)

                    if bubble then
                        local thumbValue = active_thumb == "min" and RangeSliderManager.min_value or RangeSliderManager.max_value
                        bubble.Move(percentage * Drag.Size.X.Offset, settings.round_number and math.floor(thumbValue) or string.format("%.1f", thumbValue))
                    end
                end)

                trackedConnect(UserInputService.InputEnded, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        if active_thumb then
                            RangeSliderManager:update_positions(true)
                            if bubble then
                                bubble.Show(false)
                            end
                        end
                        active_thumb = nil
                    end
                end)

                if Library:flag_type(settings.flag .. "_min", "number") then
                    RangeSliderManager.min_value = Library._config._flags[settings.flag .. "_min"]
                    RangeSliderManager.max_value = Library._config._flags[settings.flag .. "_max"] or max_val
                end

                task.defer(function()
                    RangeSliderManager:update_positions(true)
                end)

                registerControl(settings.flag, function()
                    local low = Library._config._flags[settings.flag .. "_min"]
                    local high = Library._config._flags[settings.flag .. "_max"]
                    RangeSliderManager.min_value = type(low) == "number" and low or (settings.min_value or settings.minimum_value or 0)
                    RangeSliderManager.max_value = type(high) == "number" and high or (settings.max_value or settings.maximum_value or 100)
                    RangeSliderManager:update_positions(true)
                end, false)

                return RangeSliderManager
            end

            function ModuleManager:create_dropdown(settings: any)

                if not settings.Order then
                    LayoutOrderModule = LayoutOrderModule + 1;
                end;

                local DropdownManager = {
                    _state = false,
                    _size = 0
                }

                if not settings.Order then
                    if self._size == 0 then
                        self._size = 11
                    end

                    self._size += 44
                end;

                if not settings.Order then
                    if ModuleManager._state then
                        Module.Size = UDim2.fromOffset(241, 93 + self._size)
                    end
                    Options.Size = UDim2.fromOffset(241, self._size)
                end

                local Dropdown = Instance.new('TextButton')
                Dropdown.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                Dropdown.TextColor3 = Color3.fromRGB(0, 0, 0)
                Dropdown.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Dropdown.Text = ''
                Dropdown.AutoButtonColor = false
                Dropdown.BackgroundTransparency = 1
                Dropdown.Name = 'Dropdown'
                Dropdown.Size = UDim2.new(0, 207, 0, 39)
                Dropdown.BorderSizePixel = 0
                Dropdown.TextSize = 14
                Dropdown.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                Dropdown.Parent = Options

                if not settings.Order then
                    Dropdown.LayoutOrder = LayoutOrderModule;
                else
                    Dropdown.LayoutOrder = settings.OrderValue;
                end;

                if not Library._config._flags[settings.flag] then
                    Library._config._flags[settings.flag] = {};
                end;
                
                local TextLabel = Instance.new('TextLabel')
                if SelectedLanguage == "th" then
                    TextLabel.FontFace = Font.new("rbxasset://fonts/families/NotoSansThai.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    TextLabel.TextSize = 13;
                else
                    TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextLabel.TextSize = 11;
                end;
                TextLabel.TextColor3 = CurrentTheme.TextPrimary
                TextLabel.TextTransparency = 0.20000000298023224
                TextLabel.Text = settings.title
                TextLabel.Size = UDim2.new(0, 207, 0, 13)
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.BorderSizePixel = 0
                TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.Parent = Dropdown
                
                local Box = Instance.new('Frame')
                Box.ClipsDescendants = true
                Box.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Box.AnchorPoint = Vector2.new(0.5, 0)
                Box.BackgroundTransparency = 0.8999999761581421
                Box.Position = UDim2.new(0.5, 0, 1.2000000476837158, 0)
                Box.Name = 'Box'
                Box.Size = UDim2.new(0, 207, 0, 22)
                Box.BorderSizePixel = 0
                Box.BackgroundColor3 = CurrentTheme.Accent
                Box.Parent = TextLabel
                
                local UICorner = Instance.new('UICorner')
                UICorner.CornerRadius = UDim.new(0, 4)
                UICorner.Parent = Box
                
                local Header = Instance.new('Frame')
                Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Header.AnchorPoint = Vector2.new(0.5, 0)
                Header.BackgroundTransparency = 1
                Header.Position = UDim2.new(0.5, 0, 0, 0)
                Header.Name = 'Header'
                Header.Size = UDim2.new(0, 207, 0, 22)
                Header.BorderSizePixel = 0
                Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Header.Parent = Box
                
                local CurrentOption = Instance.new('TextLabel')
                CurrentOption.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                CurrentOption.TextColor3 = CurrentTheme.TextPrimary
                CurrentOption.TextTransparency = 0.20000000298023224
                CurrentOption.Name = 'CurrentOption'
                CurrentOption.Size = UDim2.new(0, 161, 0, 13)
                CurrentOption.AnchorPoint = Vector2.new(0, 0.5)
                CurrentOption.Position = UDim2.new(0.04999988153576851, 0, 0.5, 0)
                CurrentOption.BackgroundTransparency = 1
                CurrentOption.TextXAlignment = Enum.TextXAlignment.Left
                CurrentOption.BorderSizePixel = 0
                CurrentOption.BorderColor3 = Color3.fromRGB(0, 0, 0)
                CurrentOption.TextSize = 10
                CurrentOption.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                CurrentOption.Parent = Header
                local UIGradient = Instance.new('UIGradient')
                UIGradient.Transparency = NumberSequence.new{
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.704, 0),
                    NumberSequenceKeypoint.new(0.872, 0.36250001192092896),
                    NumberSequenceKeypoint.new(1, 1)
                }
                UIGradient.Parent = CurrentOption
                
                local Arrow = Instance.new('ImageLabel')
                Arrow.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Arrow.AnchorPoint = Vector2.new(0, 0.5)
                Arrow.Image = 'rbxassetid://84232453189324'
                Arrow.BackgroundTransparency = 1
                Arrow.Position = UDim2.new(0.9100000262260437, 0, 0.5, 0)
                Arrow.Name = 'Arrow'
                Arrow.Size = UDim2.new(0, 8, 0, 8)
                Arrow.BorderSizePixel = 0
                Arrow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Arrow.Parent = Header
                
                local Options = Instance.new('ScrollingFrame')
                Options.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
                Options.Active = true
                Options.ScrollBarImageTransparency = 1
                Options.AutomaticCanvasSize = Enum.AutomaticSize.XY
                Options.ScrollBarThickness = 0
                Options.Name = 'Options'
                Options.Size = UDim2.new(0, 207, 0, 0)
                Options.BackgroundTransparency = 1
                Options.Position = UDim2.new(0, 0, 1, 0)
                Options.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Options.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Options.BorderSizePixel = 0
                Options.CanvasSize = UDim2.new(0, 0, 0.5, 0)
                Options.Parent = Box
                
                local UIListLayout = Instance.new('UIListLayout')
                UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                UIListLayout.Parent = Options
                
                local UIPadding = Instance.new('UIPadding')
                UIPadding.PaddingTop = UDim.new(0, -1)
                UIPadding.PaddingLeft = UDim.new(0, 10)
                UIPadding.Parent = Options
                
                local UIListLayout = Instance.new('UIListLayout')
                UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                UIListLayout.Parent = Box

                function DropdownManager:update(option: string)
                    -- If multi-dropdown is enabled
                    if settings.multi_dropdown then
                        -- Split the CurrentOption.Text by commas into a table

                        if not Library._config._flags[settings.flag] then
                            Library._config._flags[settings.flag] = {};
                        end;

                        local CurrentTargetValue = nil;
                        
                        if #Library._config._flags[settings.flag] > 0 then

                            CurrentTargetValue = convertTableToString(Library._config._flags[settings.flag]);

                        end;

                        local selected = {}

                        if CurrentTargetValue then
                            for value in string.gmatch(CurrentTargetValue, "([^,]+)") do
                                -- Trim spaces around the option using string.match
                                local trimmedValue = value:match("^%s*(.-)%s*$")  -- Trim leading and trailing spaces
                                
                                -- Exclude any unwanted labels (e.g. "Label")
                                if trimmedValue ~= "Label" then
                                    table.insert(selected, trimmedValue)
                                end
                            end
                        else
                            for value in string.gmatch(CurrentOption.Text, "([^,]+)") do
                                -- Trim spaces around the option using string.match
                                local trimmedValue = value:match("^%s*(.-)%s*$")  -- Trim leading and trailing spaces
                                
                                -- Exclude any unwanted labels (e.g. "Label")
                                if trimmedValue ~= "Label" then
                                    table.insert(selected, trimmedValue)
                                end
                            end
                        end;
                
                        local CurrentTextGet = convertStringToTable(CurrentOption.Text);

                        optionSkibidi = "nil";
                        if typeof(option) ~= 'string' then
                            optionSkibidi = option.Name;
                        else
                            optionSkibidi = option;
                        end;

                        local found = false
                        for i, v in pairs(CurrentTextGet) do
                            if v == optionSkibidi then
                                table.remove(CurrentTextGet, i);
                                break;
                            end
                        end

                        CurrentOption.Text = table.concat(selected, ", ")
                        local OptionsChild = {}
                        -- Update the transparent effect of each option
                        for _, object in Options:GetChildren() do
                            if object.Name == "Option" then
                                table.insert(OptionsChild, object.Text)
                                if table.find(selected, object.Text) then
                                    object.TextTransparency = 0.2
                                else
                                    object.TextTransparency = 0.6
                                end
                            end
                        end

                        CurrentTargetValue = convertStringToTable(CurrentOption.Text);

                        for _, v in CurrentTargetValue do
                            if not table.find(OptionsChild, v) and table.find(selected, v) then
                                table.remove(selected, _)
                            end;
                        end;

                        CurrentOption.Text = table.concat(selected, ", ");
                
                        Library._config._flags[settings.flag] = convertStringToTable(CurrentOption.Text);
                    else
                        -- For single dropdown, just set the CurrentOption.Text to the selected option
                        CurrentOption.Text = (typeof(option) == "string" and option) or option.Name
                        for _, object in Options:GetChildren() do
                            if object.Name == "Option" then
                                -- Only update transparency for actual option text buttons
                                if object.Text == CurrentOption.Text then
                                    object.TextTransparency = 0.2
                                else
                                    object.TextTransparency = 0.6
                                end
                            end
                        end
                        Library._config._flags[settings.flag] = option
                    end
                
                    -- Save the configuration state
                    Config:save(game.GameId, Library._config)
                
                    -- Callback with the updated option(s)
                    if settings.callback then
                        pcall(settings.callback, option)
                    end
                end
                
                local CurrentDropSizeState = 0;

                function DropdownManager:unfold_settings()
                    self._state = not self._state

                    if self._state then
                        ModuleManager._multiplier += self._size
                        ModuleManager:refresh_size()

                        CurrentDropSizeState = self._size;

                        -- scroll the column once the list has finished opening so all of it can be reached
                        ModuleManager:reveal(Box, 0.55)

                        TweenService:Create(Dropdown, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(207, 39 + self._size)
                        }):Play()

                        TweenService:Create(Box, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(207, 22 + self._size)
                        }):Play()

                        TweenService:Create(Arrow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Rotation = 180
                        }):Play()
                    else
                        ModuleManager._multiplier -= self._size
                        ModuleManager:refresh_size()

                        CurrentDropSizeState = 0;

                        TweenService:Create(Dropdown, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(207, 39)
                        }):Play()

                        TweenService:Create(Box, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2.fromOffset(207, 22)
                        }):Play()

                        TweenService:Create(Arrow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Rotation = 0
                        }):Play()
                    end
                end

                if #settings.options > 0 then
                    DropdownManager._size = 3

                    for index, value in settings.options do
                        local Option = Instance.new('TextButton')
                        Option.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                        Option.Active = false
                        Option.TextTransparency = 0.6000000238418579
                        Option.AnchorPoint = Vector2.new(0, 0.5)
                        Option.TextSize = 10
                        Option.Size = UDim2.new(0, 186, 0, 16)
                        Option.TextColor3 = CurrentTheme.TextPrimary
                        Option.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        Option.Text = (typeof(value) == "string" and value) or value.Name;
                        Option.AutoButtonColor = false
                        Option.Name = 'Option'
                        Option.BackgroundTransparency = 1
                        Option.TextXAlignment = Enum.TextXAlignment.Left
                        Option.Selectable = false
                        Option.Position = UDim2.new(0.04999988153576851, 0, 0.34210526943206787, 0)
                        Option.BorderSizePixel = 0
                        Option.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        Option.Parent = Options
                        
                        local UIGradient = Instance.new('UIGradient')
                        UIGradient.Transparency = NumberSequence.new{
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.704, 0),
                            NumberSequenceKeypoint.new(0.872, 0.36250001192092896),
                            NumberSequenceKeypoint.new(1, 1)
                        }
                        UIGradient.Parent = Option

                        Option.MouseButton1Click:Connect(function()
                            if not Library._config._flags[settings.flag] then
                                Library._config._flags[settings.flag] = {};
                            end;

                            if settings.multi_dropdown then
                                if table.find(Library._config._flags[settings.flag], value) then
                                    Library:remove_table_value(Library._config._flags[settings.flag], value)
                                else
                                    table.insert(Library._config._flags[settings.flag], value)
                                end
                            end

                            DropdownManager:update(value)
                        end)
    
                        if index > settings.maximum_options then
                            continue
                        end
    
                        DropdownManager._size += 16
                        Options.Size = UDim2.fromOffset(207, DropdownManager._size)
                    end
                end

                function DropdownManager:New(value)
                    Dropdown:Destroy(true);
                    value.OrderValue = Dropdown.LayoutOrder
                    ModuleManager._multiplier -= CurrentDropSizeState
                    return ModuleManager:create_dropdown(value)
                end;

                if Library:flag_type(settings.flag, 'string') then
                    DropdownManager:update(Library._config._flags[settings.flag])
                else
                    DropdownManager:update(settings.options[1])
                end
    
                Dropdown.MouseButton1Click:Connect(function()
                    DropdownManager:unfold_settings()
                end)

                registerControl(settings.flag, function()
                    local saved = Library._config._flags[settings.flag]
                    if settings.multi_dropdown then
                        local list = type(saved) == 'table' and saved or {}
                        Library._config._flags[settings.flag] = list
                        CurrentOption.Text = table.concat(list, ', ')
                        for _, object in Options:GetChildren() do
                            if object.Name == 'Option' then
                                object.TextTransparency = table.find(list, object.Text) and 0.2 or 0.6
                            end
                        end
                        if settings.callback then
                            settings.callback(list[#list])
                        end
                    else
                        local option = settings.options[1]
                        for _, candidate in ipairs(settings.options) do
                            if ((typeof(candidate) == 'string' and candidate) or candidate.Name) == saved then
                                option = candidate
                            end
                        end
                        DropdownManager:update(option)
                    end
                end, false)

                return DropdownManager
            end

            function ModuleManager:create_feature(settings)

                local checked = false;
                
                LayoutOrderModule = LayoutOrderModule + 1
            
                if self._size == 0 then
                    self._size = 11
                end
            
                self._size += 20
            
                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size);
                end
            
                Options.Size = UDim2.fromOffset(241, self._size);
            
                local FeatureContainer = Instance.new("Frame")
                FeatureContainer.Size = UDim2.new(0, 207, 0, 16)
                FeatureContainer.BackgroundTransparency = 1
                FeatureContainer.Parent = Options
                FeatureContainer.LayoutOrder = LayoutOrderModule
            
                local UIListLayout = Instance.new("UIListLayout")
                UIListLayout.FillDirection = Enum.FillDirection.Horizontal
                UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                UIListLayout.Parent = FeatureContainer
            
                local FeatureButton = Instance.new("TextButton")
                FeatureButton.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                FeatureButton.TextSize = 11;
                FeatureButton.Size = UDim2.new(1, -35, 0, 16)
                FeatureButton.BackgroundColor3 = CurrentTheme.Card
                FeatureButton.TextColor3 = CurrentTheme.TextPrimary
                FeatureButton.Text = "    " .. settings.title or "    " .. "Feature"
                FeatureButton.AutoButtonColor = false
                FeatureButton.TextXAlignment = Enum.TextXAlignment.Left
                FeatureButton.TextTransparency = 0.2
                FeatureButton.Parent = FeatureContainer
            
                local RightContainer = Instance.new("Frame")
                RightContainer.Size = UDim2.new(0, 45, 0, 16)
                RightContainer.BackgroundTransparency = 1
                RightContainer.Parent = FeatureContainer
            
                local RightLayout = Instance.new("UIListLayout")
                RightLayout.Padding = UDim.new(0.1, 0)
                RightLayout.FillDirection = Enum.FillDirection.Horizontal
                RightLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                RightLayout.SortOrder = Enum.SortOrder.LayoutOrder
                RightLayout.Parent = RightContainer
            
                local KeybindBox = Instance.new("TextLabel")
                KeybindBox.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                KeybindBox.Size = UDim2.new(0, 15, 0, 15)
                KeybindBox.BackgroundColor3 = CurrentTheme.Accent
                KeybindBox.TextColor3 = CurrentTheme.TextPrimary
                KeybindBox.TextSize = 11
                KeybindBox.BackgroundTransparency = 1
                KeybindBox.LayoutOrder = 2;
                KeybindBox.Parent = RightContainer
            
                local KeybindButton = Instance.new("TextButton")
                KeybindButton.Size = UDim2.new(1, 0, 1, 0)
                KeybindButton.BackgroundTransparency = 1
                KeybindButton.TextTransparency = 1
                KeybindButton.Parent = KeybindBox

                local CheckboxCorner = Instance.new("UICorner", KeybindBox)
                CheckboxCorner.CornerRadius = UDim.new(0, 3)

                local UIStroke = Instance.new("UIStroke", KeybindBox)
                UIStroke.Color = CurrentTheme.Accent
                UIStroke.Thickness = 1
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            
                if not Library._config._flags then
                    Library._config._flags = {}
                end
            
                if not Library._config._flags[settings.flag] then
                    Library._config._flags[settings.flag] = {
                        checked = false,
                        BIND = settings.default or "Unknown"
                    }
                end
            
                checked = Library._config._flags[settings.flag].checked
                KeybindBox.Text = Library._config._flags[settings.flag].BIND

                if KeybindBox.Text == "Unknown" then
                    KeybindBox.Text = "...";
                end;

                local UseF_Var = nil;
            
                if not settings.disablecheck then
                    local Checkbox = Instance.new("TextButton")
                    Checkbox.Size = UDim2.new(0, 15, 0, 15)
                    Checkbox.BackgroundColor3 = checked and CurrentTheme.Accent or CurrentTheme.Card
                    Checkbox.Text = ""
                    Checkbox.Parent = RightContainer
                    Checkbox.LayoutOrder = 1;

                    local UIStroke = Instance.new("UIStroke", Checkbox)
                    UIStroke.Color = CurrentTheme.Accent
                    UIStroke.Thickness = 1
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                
                    local CheckboxCorner = Instance.new("UICorner")
                    CheckboxCorner.CornerRadius = UDim.new(0, 3)
                    CheckboxCorner.Parent = Checkbox
            
                    local function toggleState()
                        checked = not checked
                        Checkbox.BackgroundColor3 = checked and CurrentTheme.Accent or CurrentTheme.Card
                        Library._config._flags[settings.flag].checked = checked
                        Config:save(game.GameId, Library._config)
                        if settings.callback then
                            settings.callback(checked)
                        end
                    end

                    UseF_Var = toggleState
                
                    Checkbox.MouseButton1Click:Connect(toggleState)

                else

                    UseF_Var = function()
                        settings.button_callback();
                    end;

                end;
            
                KeybindButton.MouseButton1Click:Connect(function()
                    KeybindBox.Text = "..."
                    local inputConnection
                    inputConnection = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                        if gameProcessed then return end
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            local newKey = input.KeyCode.Name
                            Library._config._flags[settings.flag].BIND = newKey
                            if newKey ~= "Unknown" then
                                KeybindBox.Text = newKey;
                            end;
                            Config:save(game.GameId, Library._config) -- Save new keybind
                            inputConnection:Disconnect()
                        elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
                            Library._config._flags[settings.flag].BIND = "Unknown"
                            KeybindBox.Text = "..."
                            Config:save(game.GameId, Library._config)
                            inputConnection:Disconnect()
                        end
                    end)
                    Connections["keybind_input_" .. settings.flag] = inputConnection
                end)
            
                local keyPressConnection
                keyPressConnection = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                    if gameProcessed then return end
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode.Name == Library._config._flags[settings.flag].BIND then
                            UseF_Var();
                        end
                    end
                end)
                Connections["keybind_press_" .. settings.flag] = keyPressConnection
                trackKey("keybind_press_" .. settings.flag)
                trackKey("keybind_input_" .. settings.flag)
            
                FeatureButton.MouseButton1Click:Connect(function()
                    if settings.button_callback then
                        settings.button_callback()
                    end
                end)

                if not settings.disablecheck then
                    settings.callback(checked);
                end;
            
                return FeatureContainer
            end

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

            -- ===================== Button =====================
            function ModuleManager:create_button(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1

                if self._size == 0 then self._size = 11 end
                self._size += 28

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Button = Instance.new("TextButton")
                Button.Size = UDim2.new(0, 207, 0, 26)
                Button.BackgroundColor3 = CurrentTheme.Accent
                Button.BackgroundTransparency = 0.15
                Button.AutoButtonColor = false
                Button.Font = Enum.Font.GothamBold
                Button.TextSize = 12
                Button.TextColor3 = Color3.fromRGB(255, 255, 255)
                Button.Text = settings.title or "Button"
                Button.BorderSizePixel = 0
                Button.LayoutOrder = LayoutOrderModule
                Button.Parent = Options

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 6)
                corner.Parent = Button

                local stroke = Instance.new("UIStroke")
                stroke.Color = CurrentTheme.Accent
                stroke.Transparency = 0.4
                stroke.Parent = Button

                Button.MouseEnter:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0
                    }):Play()
                end)
                Button.MouseLeave:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0.15
                    }):Play()
                end)

                Button.MouseButton1Click:Connect(function()
                    if settings.callback then
                        settings.callback()
                    end
                end)

                return Button
            end

            -- ===================== Color Picker =====================
            -- A row with the name, a chevron and a swatch. Clicking it expands the color picker under the row
            -- (UI v2 design): a saturation/value area and a hue bar. The color applies while you drag
            -- and is saved when you let go. Only one picker is open at a time.
            -- settings: { title, flag, default = Color3, callback = function(color) end }
            function ModuleManager:create_colorpicker(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1

                if self._size == 0 then self._size = 11 end
                self._size += 26

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                -- Start from the saved color (stored as {R,G,B}), otherwise the default
                local current = settings.default or Color3.fromRGB(99, 102, 241)
                local restored = false
                if Library:flag_type(settings.flag, "table") then
                    local saved = Library._config._flags[settings.flag]
                    if saved and saved.R then
                        current = Color3.new(saved.R, saved.G, saved.B)
                        restored = true
                    end
                end

                local hue, saturation, value = current:ToHSV()

                -- Alpha bar: alpha = true on this picker, or GG.ColorPickerAlpha = true for all of them (alpha = false opts out).
                -- The callback then receives the alpha as its second argument.
                local useAlpha = settings.alpha == true or (settings.alpha == nil and GG.ColorPickerAlpha == true)
                local alpha = 1
                if useAlpha and Library:flag_type(settings.flag, "table") then
                    local savedAlpha = Library._config._flags[settings.flag].A
                    if type(savedAlpha) == "number" then
                        alpha = math.clamp(savedAlpha, 0, 1)
                    end
                end
                local ColorManager = {}

                local Row = mk("Frame", {
                    Name = "ColorPickerRow",
                    Size = UDim2.new(0, 207, 0, 22),
                    BackgroundTransparency = 1,
                    LayoutOrder = LayoutOrderModule,
                }, Options)
                mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Row)

                local Header = mk("TextButton", {
                    Name = "ColorHeader",
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 22),
                    LayoutOrder = 1,
                }, Row)

                local Title = mk("TextLabel", {
                    Name = "ColorTitle",
                    Size = UDim2.new(1, -86, 1, 0),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamSemibold,
                    TextSize = 11,
                    TextColor3 = CurrentTheme.TextPrimary,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = settings.title or "Color",
                }, Header)

                local Chevron = mk("TextLabel", {
                    Name = "Value",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -64, 0.5, 0),
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamBold,
                    TextSize = 10,
                    TextColor3 = CurrentTheme.TextSecondary,
                    Text = "v",
                }, Header)

                local Swatch = mk("Frame", {
                    Name = "Swatch",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.fromOffset(56, 18),
                    BackgroundColor3 = current,
                    BackgroundTransparency = useAlpha and (1 - alpha) or 0,
                    BorderSizePixel = 0,
                }, Header)
                mk("UICorner", { CornerRadius = UDim.new(0, 5) }, Swatch)
                local SwatchStroke = mk("UIStroke", {
                    Color = CurrentTheme.Stroke,
                    Transparency = 0.3,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }, Swatch)

                local Body = mk("Frame", {
                    Name = "ColorBody",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = false,
                    LayoutOrder = 2,
                }, Row)
                mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Body)

                -- Saturation / value area
                local Area = mk("Frame", {
                    Name = "ColorArea",
                    Size = UDim2.new(1, 0, 0, 110),
                    BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                }, Body)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, Area)

                local WhiteLayer = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, WhiteLayer)
                mk("UIGradient", {
                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
                }, WhiteLayer)

                local BlackLayer = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 8) }, BlackLayer)
                mk("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
                }, BlackLayer)

                local AreaKnob = mk("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                }, Area)
                mk("UICorner", { CornerRadius = UDim.new(0, 6) }, AreaKnob)
                mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5 }, AreaKnob)

                -- Hue bar
                local HueBar = mk("Frame", {
                    Name = "ColorHue",
                    Size = UDim2.new(1, 0, 0, 14),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                }, Body)
                mk("UICorner", { CornerRadius = UDim.new(0, 7) }, HueBar)
                mk("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(1 / 6, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(2 / 6, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(3 / 6, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(4 / 6, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(5 / 6, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
                    }),
                }, HueBar)

                local HueKnob = mk("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(6, 20),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                }, HueBar)
                mk("UICorner", { CornerRadius = UDim.new(0, 3) }, HueKnob)
                mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }, HueKnob)

                -- Alpha bar: see through on the left, opaque on the right
                local AlphaBar, AlphaFill, AlphaKnob
                if useAlpha then
                    AlphaBar = mk("Frame", {
                        Name = "ColorAlpha",
                        Size = UDim2.new(1, 0, 0, 14),
                        BackgroundColor3 = Color3.fromRGB(38, 38, 44),
                        BorderSizePixel = 0,
                        LayoutOrder = 3,
                    }, Body)
                    mk("UICorner", { CornerRadius = UDim.new(0, 7) }, AlphaBar)

                    AlphaFill = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = current, BorderSizePixel = 0 }, AlphaBar)
                    mk("UICorner", { CornerRadius = UDim.new(0, 7) }, AlphaFill)
                    mk("UIGradient", {
                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
                    }, AlphaFill)

                    AlphaKnob = mk("Frame", {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromOffset(6, 20),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 3,
                    }, AlphaBar)
                    mk("UICorner", { CornerRadius = UDim.new(0, 3) }, AlphaKnob)
                    mk("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }, AlphaKnob)
                end

                local function render()
                    Area.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                    AreaKnob.Position = UDim2.fromScale(saturation, 1 - value)
                    HueKnob.Position = UDim2.fromScale(hue, 0.5)
                    if useAlpha then
                        AlphaKnob.Position = UDim2.fromScale(alpha, 0.5)
                        AlphaFill.BackgroundColor3 = Color3.fromHSV(hue, saturation, value)
                    end
                end
                render()

                -- Remember the color, show it on the swatch and tell the script. The file is written when the drag ends.
                local function apply(color, saveNow)
                    current = color
                    Swatch.BackgroundColor3 = color
                    Swatch.BackgroundTransparency = useAlpha and (1 - alpha) or 0
                    Library._config._flags[settings.flag] = { R = color.R, G = color.G, B = color.B, A = useAlpha and alpha or nil }
                    if saveNow then
                        Config:save(game.GameId, Library._config)
                    end
                    if settings.callback then
                        settings.callback(color, alpha)
                    end
                end

                local dragMode = nil
                local function isPress(input)
                    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
                end

                local function update(position)
                    if dragMode == "area" then
                        saturation = math.clamp((position.X - Area.AbsolutePosition.X) / math.max(Area.AbsoluteSize.X, 1), 0, 1)
                        value = 1 - math.clamp((position.Y - Area.AbsolutePosition.Y) / math.max(Area.AbsoluteSize.Y, 1), 0, 1)
                    elseif dragMode == "hue" then
                        hue = math.clamp((position.X - HueBar.AbsolutePosition.X) / math.max(HueBar.AbsoluteSize.X, 1), 0, 1)
                    elseif dragMode == "alpha" then
                        alpha = math.clamp((position.X - AlphaBar.AbsolutePosition.X) / math.max(AlphaBar.AbsoluteSize.X, 1), 0, 1)
                    else
                        return
                    end
                    render()
                    apply(Color3.fromHSV(hue, saturation, value), false)
                end

                Area.InputBegan:Connect(function(input)
                    if isPress(input) then
                        dragMode = "area"
                        update(input.Position)
                    end
                end)
                HueBar.InputBegan:Connect(function(input)
                    if isPress(input) then
                        dragMode = "hue"
                        update(input.Position)
                    end
                end)
                if AlphaBar then
                    AlphaBar.InputBegan:Connect(function(input)
                        if isPress(input) then
                            dragMode = "alpha"
                            update(input.Position)
                        end
                    end)
                end
                trackedConnect(UserInputService.InputChanged, function(input)
                    if dragMode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        update(input.Position)
                    end
                end)
                trackedConnect(UserInputService.InputEnded, function(input)
                    if dragMode and isPress(input) then
                        dragMode = nil
                        Config:save(game.GameId, Library._config)
                    end
                end)

                -- The row has fixed heights (header 22, picker 140 more: gap 8 + area 110 + gap 8 + hue bar 14), and the
                -- module is told about them, so the frame always has room for the whole picker
                local pickerExtra = useAlpha and 162 or 140  -- the alpha bar adds a gap (8) and a bar (14)
                local isOpen = false
                local function setOpen(open)
                    if open == isOpen then
                        return
                    end
                    isOpen = open
                    Body.Visible = open
                    Chevron.Text = open and "^" or "v"
                    Row.Size = UDim2.new(0, 207, 0, open and 22 + pickerExtra or 22)
                    ModuleManager._size += open and pickerExtra or -pickerExtra
                    ModuleManager:refresh_size()
                end
                local function closeSelf()
                    setOpen(false)
                end

                Header.MouseButton1Click:Connect(function()
                    local opening = not isOpen
                    if opening and Library._close_picker and Library._close_picker ~= closeSelf then
                        Library._close_picker()
                    end
                    setOpen(opening)
                    Library._close_picker = opening and closeSelf or nil
                    if opening then
                        ModuleManager:reveal(Body, 0.1)
                    end
                end)

                -- Keep the row in sync with theme changes (called by Library_SetTheme)
                table.insert(Library._color_popups, function()
                    Title.TextColor3 = CurrentTheme.TextPrimary
                    Chevron.TextColor3 = CurrentTheme.TextSecondary
                    SwatchStroke.Color = CurrentTheme.Stroke
                end)

                function ColorManager:Set(color, newAlpha)
                    hue, saturation, value = color:ToHSV()
                    if useAlpha and type(newAlpha) == "number" then
                        alpha = math.clamp(newAlpha, 0, 1)
                    end
                    render()
                    apply(color, true)
                end

                function ColorManager:Get()
                    return current
                end

                -- 1 is opaque. Always 1 when the picker has no alpha bar.
                function ColorManager:GetAlpha()
                    return alpha
                end

                -- Show a color without saving it or calling the callback (the theme editor uses it to follow the theme)
                function ColorManager:SetSilent(color, newAlpha)
                    current = color
                    hue, saturation, value = color:ToHSV()
                    if useAlpha and type(newAlpha) == "number" then
                        alpha = math.clamp(newAlpha, 0, 1)
                    end
                    render()
                    Swatch.BackgroundColor3 = color
                    Swatch.BackgroundTransparency = useAlpha and (1 - alpha) or 0
                end

                registerControl(settings.flag, function()
                    local saved = Library._config._flags[settings.flag]
                    local color = settings.default or Color3.fromRGB(99, 102, 241)
                    local savedAlpha = 1
                    if type(saved) == 'table' and saved.R then
                        color = Color3.new(saved.R, saved.G, saved.B)
                        savedAlpha = type(saved.A) == 'number' and saved.A or 1
                    end
                    ColorManager:Set(color, savedAlpha)
                end, false)

                -- A saved color is given to the callback when the picker is made, like the other controls do with their saved
                -- value. Without it the script keeps its own default (red) while the picker shows the saved color (green).
                -- It runs once the script has finished loading (task.defer), so the callback may use variables that are
                -- declared after the picker.
                if restored and settings.callback then
                    task.defer(function()
                        settings.callback(current, alpha)
                    end)
                end

                return ColorManager
            end

            -- ===================== Section / Group =====================
            function ModuleManager:create_section(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
                if self._size == 0 then self._size = 11 end
                self._size += 22

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local section = Instance.new("Frame")
                section.Size = UDim2.new(0, 207, 0, 18)
                section.BackgroundTransparency = 1
                section.LayoutOrder = LayoutOrderModule
                section.Parent = Options

                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamBold
                label.TextSize = 11
                label.TextColor3 = CurrentTheme.Accent
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Text = settings.title or "Section"
                label.Parent = section

                local line = Instance.new("Frame")
                line.Size = UDim2.new(1, 0, 0, 1)
                line.Position = UDim2.new(0, 0, 1, 0)
                line.BackgroundColor3 = CurrentTheme.Stroke
                line.BackgroundTransparency = 0.4
                line.BorderSizePixel = 0
                line.Parent = section

                return section
            end

            -- ===================== Player List =====================
            function ModuleManager:create_playerlist(settings: any)
                local players = {}
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer then
                        table.insert(players, plr.Name)
                    end
                end
                if #players == 0 then
                    players = {"(no players)"}
                end

                local dd = ModuleManager:create_dropdown({
                    title = settings.title or "Player",
                    flag = settings.flag or "playerlist",
                    options = players,
                    multi_dropdown = settings.multi_dropdown or false,
                    maximum_options = settings.maximum_options or 8,
                    callback = settings.callback or function() end
                })

                -- refresh khi có người vào/ra
                trackedConnect(Players.PlayerAdded, function()
                    -- dropdown không rebuild dễ, chỉ notify
                end)

                return dd
            end

            -- ===================== Tooltip helper =====================
            function ModuleManager:create_tooltip(guiObject, text)
                local tip = Instance.new("TextLabel")
                tip.BackgroundColor3 = Color3.fromRGB(25, 27, 35)
                tip.BackgroundTransparency = 0.05
                tip.TextColor3 = Color3.fromRGB(230, 230, 240)
                tip.Font = Enum.Font.Gotham
                tip.TextSize = 11
                tip.Text = text or ""
                tip.Visible = false
                tip.ZIndex = 300
                tip.Size = UDim2.new(0, 0, 0, 22)
                tip.AutomaticSize = Enum.AutomaticSize.X
                tip.Parent = Library._ui or CoreGui

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 5)
                corner.Parent = tip

                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, 8)
                pad.PaddingRight = UDim.new(0, 8)
                pad.Parent = tip

                local stroke = Instance.new("UIStroke")
                stroke.Color = CurrentTheme.Stroke
                stroke.Transparency = 0.4
                stroke.Parent = tip

                guiObject.MouseEnter:Connect(function()
                    tip.Visible = true
                end)
                guiObject.MouseLeave:Connect(function()
                    tip.Visible = false
                end)
                trackedConnect(RunService.RenderStepped, function()
                    if tip.Visible then
                        tip.Position = UDim2.fromOffset(mouse.X + 14, mouse.Y + 12)
                    end
                end)

                return tip
            end

            -- ===================== Preview =====================
            -- Module:create_preview({ height = 150, rotate = true, outlineThickness = 1, rig = "Auto", flag = "esp_rig" })
            -- rig: "R6", "R15" or "Auto" (the rig of your character). The two buttons in the corner switch it, the lit one is
            -- the avatar on screen. With a flag, the rig you pick is saved.
            -- Shows your avatar with the effects of an ESP, so you can see the values you set:
            --   local preview = Module:create_preview({ height = 160 })
            --   preview:Bind({
            --       Highlight = "esp_highlight",                         -- boolean flag: the highlight is shown while it is true
            --       HighlightFill = "esp_fill",                          -- color picker flag
            --       HighlightFillTransparency = { Flag = "esp_fill_t", Max = 100 },   -- slider flag (a percent here)
            --       HighlightOutline = "esp_outline",
            --       Box = "esp_box", BoxColor = "esp_box_color",
            --       Name = "esp_name", Health = "esp_health",
            --   })
            -- or without flags: preview:SetHighlight({ Enabled = true, FillColor = Color3, FillTransparency = 0.4, ... }),
            -- :SetBox({ Enabled, Color }), :SetName({ Enabled, Color }), :SetHealth({ Enabled, Value = 0..1 }).
            -- Drag the avatar to turn it. :SetRotation(false) stops the turning, :Refresh() loads the avatar again.
            -- :SetRig("R6" | "R15" | "Auto") changes the rig, :GetRig() tells which one is on screen.
            function ModuleManager:create_preview(settings: any)
                settings = settings or {}
                LayoutOrderModule = LayoutOrderModule + 1
                local height = math.clamp(settings.height or 150, 90, 260)

                if self._size == 0 then self._size = 11 end
                self._size += height + 5

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Row = mk('Frame', {
                    Name = 'PreviewRow',
                    Size = UDim2.new(0, 207, 0, height),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    LayoutOrder = LayoutOrderModule,
                }, Options)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Row)
                local RowStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Row)

                local themeCallbacks = {}
                local function repaint()
                    Row.BackgroundColor3 = CurrentTheme.Card
                    RowStroke.Color = CurrentTheme.Stroke
                    for _, callback in ipairs(themeCallbacks) do
                        callback()
                    end
                end
                table.insert(Library._theme_hooks, repaint)
                table.insert(extraHooks, repaint)

                return createAvatarPreview(Row, settings, {
                    -- only while the module is open: the preview costs nothing when it is closed
                    isActive = function()
                        return ModuleManager._state
                    end,
                    connect = trackedConnect,
                    onTheme = function(callback)
                        table.insert(themeCallbacks, callback)
                    end,
                })
            end

            return ModuleManager
        end

        return TabManager
    end

    Connections['library_visiblity'] = UserInputService.InputBegan:Connect(function(input: InputObject, process: boolean)
        -- not while you choose a new key, and not while you type in a box (RightShift is a key you type with)
        if Library._capturing_toggle_key or os.clock() < (Library._toggle_key_block or 0) or UserInputService:GetFocusedTextBox() then
            return
        end
        if not Library.IsToggleKey(input.KeyCode) then
            return
        end

        self._ui_open = not self._ui_open
        self:change_visiblity(self._ui_open)
    end)

    self._ui.Container.Handler.Minimize.MouseButton1Click:Connect(function()
        self._ui_open = not self._ui_open
        self:change_visiblity(self._ui_open)
    end)

    return self
end

return Library
