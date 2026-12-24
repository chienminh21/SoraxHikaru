-- Sora x Hikaru | Complete V1 Example
--
-- Controls on a module:  create_checkbox, create_mini_toggle, create_slider, create_range_slider, create_dropdown,
--                        create_textbox, create_text, create_paragraph, create_button, create_feature, create_colorpicker,
--                        create_playerlist, create_section, create_divider, create_tooltip
-- Module options:        setting = true (gear: keybind, Hold mode, startup state, floating button, reset)
--                        notification = true (bell: when and how long to notify, sound)
-- On a tab:              create_theme_editor (live colors, save and share themes)
--                        create_profile_module (named configurations that apply to the open window)
-- Notifications:         Library:Notify({ Title, Content, Type, Duration })  works in old, new and dynamic style
-- Optional visuals:      TabHighlight, ModuleGlow, SliderBubble, ColorPickerAlpha, NotificationHistory, ArrayList,
--                        CommandPalette, ResizableWindow. ALL OF THEM ARE OFF unless you set them to true in GG.
-- Preview:               Module:create_preview (your avatar with highlight, box, name and health bar). It exists only
--                        where you call it, so it needs no config.

-- Configuration

getgenv().GG = {
    UIName = "Sora x Hikaru",
    Version = "v1.0",

    -- The info card at the bottom left of the sidebar
    InfoText = "Have a good day! ♡",                 -- the line under the title
    InfoLink = "https://discord.gg/yourserver",       -- optional: a link (Discord invite...), shown instead of InfoText
    InfoCopyLink = true,                              -- true: clicking the card copies the link (off unless true)

    Theme = "PureBlack",

    ToggleKey = Enum.KeyCode.Insert,    -- a KeyCode, its name ("RightShift") or a list: { Enum.KeyCode.Insert, Enum.KeyCode.RightShift }
    ToggleKeyRebind = true,             -- true (default): click the key in the sidebar and press another one. false: locked
    NotifyMode = "new",                 -- "new" | "old" | "dynamic" (Dynamic Island: d.lua for dark themes, n.lua for light)

    Search = true,
    SearchKey = Enum.KeyCode.F,

    Transparency = 0.15,
    NotificationSoundId = nil,          -- "rbxassetid://..." to hear something when a module's Sound option is on

    GalacticText = true,
    GalacticColor1 = Color3.fromRGB(225, 225, 230),
    GalacticColor2 = Color3.fromRGB(120, 120, 130),
    GalacticSpeed = 1.2,

    -- Do not set TextColor / TextSecondaryColor / AccentColor here: they override the colors of EVERY theme
    -- (the Light theme would keep light gray text). Put the colors in the theme instead, like PureBlack below.

    -- Dynamic Island from your device (optional). The files go in the workspace folder too:
    -- d.lua is used with dark themes, n.lua (the glass one) with light themes.
    -- DynamicIslandModules = {
    --     Dark = function() return loadstring(readfile("d.lua"))() end,
    --     Light = function() return loadstring(readfile("n.lua") .. "\nreturn Notify")() end,  -- n.lua has no return of its own
    -- },

    -- Optional visual features. Each one is OFF unless it is set to true (remove a line or write false to keep it off).
    TabHighlight = true,                -- a box slides to the selected tab
    ModuleGlow = true,                  -- the border of an enabled module takes the accent color
    SliderBubble = true,                -- a bubble with the value while you drag a slider
    ColorPickerAlpha = true,            -- an alpha bar in the color pickers (alpha = false on a picker opts out)
    NotificationHistory = true,         -- a bell button with the list of past notifications and a badge
    ArrayList = true,                   -- the enabled modules, listed in a corner of the screen
    ArrayListPosition = "TopRight",     -- TopLeft | TopRight | BottomLeft | BottomRight
    CommandPalette = true,              -- Ctrl + K: jump to any feature or run a command
    CommandPaletteKey = Enum.KeyCode.K,
    ResizableWindow = true,             -- a handle in the bottom right corner (the window is scaled)
    WindowMinScale = 0.6,
    WindowMaxScale = 1.6,

    Watermark = false,                  -- false: no watermark and no "Show watermark" button
    WatermarkIcon = "rbxassetid://76051962811019",
    WatermarkSize = 40,
    WatermarkPosition = "TopLeft",
    WatermarkTransparency = 0,
    WatermarkColor = Color3.fromRGB(220, 220, 230),
    WatermarkText = "{fps}",

    ImageBackground = "",
    ImageBackgroundStyle = "Crop",
    ImageBackgroundTransparency = 0.7,

    Themes = {
        PureBlack = {
            Base = "Dark",

            Background = Color3.fromRGB(3, 3, 3),
            BackgroundSecondary = Color3.fromRGB(12, 12, 12),
            ModuleBackground = Color3.fromRGB(19, 19, 19),

            TextPrimary = Color3.fromRGB(245, 245, 245),
            TextSecondary = Color3.fromRGB(155, 155, 165),

            Accent = Color3.fromRGB(205, 205, 215),
            AccentHover = Color3.fromRGB(235, 235, 240),

            Stroke = Color3.fromRGB(48, 48, 52),
            Divider = Color3.fromRGB(38, 38, 42),

            ToggleOff = Color3.fromRGB(65, 65, 70),
            Card = Color3.fromRGB(16, 16, 18),
        },
    },
}

-- Library

local BASE = "https://raw.githubusercontent.com/chienminh21/SoraxHikaru/main/"

-- The UI is read from a file on your device when it exists (put UI.lua in the executor's workspace folder),
-- otherwise it is downloaded from GitHub. Set LOCAL_UI to nil to always download.
local LOCAL_UI = "UI.lua"

local source
if LOCAL_UI and isfile and isfile(LOCAL_UI) then
    source = readfile(LOCAL_UI)
    print("[Example] UI loaded from the file " .. LOCAL_UI)
else
    source = game:HttpGet(BASE .. "Lib/UI.lua")
    print("[Example] UI downloaded from GitHub")
end

local Library = loadstring(source)()
local Window = Library.new()

local flags = Library._config._flags    -- saved values by flag (the same table is kept when a profile loads)
local ready = false                     -- dropdowns call their callback when they are created: wait until the UI is loaded

-- Main tab

local Main = Window:create_tab("Main", "home")

-- Click the gear for: Keybind, Activation Mode (Toggle / Hold), Startup State, Show Status, Show Button, Reset.
-- Click the bell for: Enabled, On Enabled, On Disabled, Sound, Duration.
local AutoParry = Main:create_module({
    title = "Auto Parry",
    description = "Example module with settings and notifications",
    flag = "auto_parry",
    section = "left",
    setting = true,
    notification = true,

    callback = function(state)
        print("Auto Parry:", state)
    end,
})

AutoParry:create_slider({
    title = "Accuracy",
    flag = "parry_accuracy",

    minimum_value = 0,
    maximum_value = 100,
    value = 70,

    round_number = true,

    -- the fill is left_color on the left and moves towards max_color as the slider nears its maximum
    left_color = Color3.fromRGB(255, 255, 255),
    max_color = Color3.fromRGB(0, 0, 0),

    callback = function(value)
        print("Accuracy:", value)
    end,
})

AutoParry:create_range_slider({
    title = "Parry Distance",
    flag = "parry_distance",

    minimum_value = 0,
    maximum_value = 50,
    min_value = 5,
    max_value = 30,

    round_number = true,

    left_color = Color3.fromRGB(255, 255, 255),
    max_color = Color3.fromRGB(0, 0, 0),

    callback = function(minValue, maxValue)
        print("Distance:", minValue, maxValue)
    end,
})

AutoParry:create_dropdown({
    title = "Parry Mode",
    flag = "parry_mode",

    options = {
        "Remote",
        "Keypress",
        "Hybrid",
    },

    maximum_options = 3,

    callback = function(option)
        print("Parry Mode:", option)
    end,
})

AutoParry:create_checkbox({
    title = "Randomize Accuracy",
    flag = "parry_random",

    callback = function(state)
        print("Randomize:", state)
    end,
})

-- Mini toggle: a secondary toggle under the module, like a checkbox but drawn as a small switch.
-- Middle click the row to give it a key (Backspace removes it).
AutoParry:create_mini_toggle({
    title = "Only When Target Is Near",
    flag = "parry_near",
    default = false,

    callback = function(state)
        print("Near Only:", state)
    end,
})

Main:create_module({
    title = "Kill Aura",
    description = "Module with settings (try Hold mode)",
    flag = "kill_aura",
    section = "right",
    setting = true,

    callback = function(state)
        print("Kill Aura:", state)
    end,
})

Main:create_module({
    title = "Auto Farm",
    description = "Module with notifications",
    flag = "auto_farm",
    section = "right",
    notification = true,

    callback = function(state)
        print("Auto Farm:", state)
    end,
})

Main:create_module({
    title = "Fullbright",
    description = "Standard module example",
    flag = "fullbright",
    icon = "sun",
    section = "left",

    callback = function(state)
        local Lighting = game:GetService("Lighting")
        Lighting.Brightness = state and 3 or 1
    end,
})

Main:create_module({
    title = "Example Module",
    description = "Basic toggle module",
    flag = "example_module",
    section = "right",

    callback = function(state)
        print("Example Module:", state)
    end,
})

-- Exp tab

local Exp = Window:create_tab("Exp", "sliders-horizontal")

-- Slider examples

local Sliders = Exp:create_module({
    title = "Sliders",
    description = "Standard and custom sliders",
    flag = "exp_sliders",
    section = "left",

    callback = function(state) end,
})

Sliders:create_slider({
    title = "Standard Slider",
    flag = "exp_slider",

    minimum_value = 0,
    maximum_value = 200,
    value = 50,

    round_number = true,

    callback = function(value)
        print("Slider:", value)
    end,
})

Sliders:create_slider({
    title = "Custom Color Slider",
    flag = "exp_slider_color",

    minimum_value = 0,
    maximum_value = 100,
    value = 30,

    round_number = true,

    left_color = Color3.fromRGB(255, 220, 80),
    max_color = Color3.fromRGB(255, 60, 60),

    callback = function(value)
        print("Custom Slider:", value)
    end,
})

Sliders:create_paragraph({
    title = "Slider Information",
    text = "Slider colors can be customized using left_color and max_color.",
})

-- Range slider examples

local RangeSliders = Exp:create_module({
    title = "Range Sliders",
    description = "Two-handle slider controls",
    flag = "exp_range_sliders",
    section = "right",

    callback = function(state) end,
})

RangeSliders:create_range_slider({
    title = "Standard Range",
    flag = "exp_range",

    minimum_value = 0,
    maximum_value = 100,
    min_value = 20,
    max_value = 80,

    round_number = true,

    callback = function(minValue, maxValue)
        print("Range:", minValue, maxValue)
    end,
})

RangeSliders:create_range_slider({
    title = "Custom Range",
    flag = "exp_range_custom",

    minimum_value = 0,
    maximum_value = 50,
    min_value = 5,
    max_value = 30,

    round_number = true,

    left_color = Color3.fromRGB(255, 255, 255),
    max_color = Color3.fromRGB(0, 0, 0),

    callback = function(minValue, maxValue)
        print("Custom Range:", minValue, maxValue)
    end,
})

-- Toggle and checkbox examples

local Toggles = Exp:create_module({
    title = "Toggles",
    description = "Checkbox and mini toggle examples",
    flag = "exp_toggles",
    section = "left",

    callback = function(state) end,
})

Toggles:create_checkbox({
    title = "Checkbox",
    flag = "exp_checkbox",

    callback = function(state)
        print("Checkbox:", state)
    end,
})

-- create_mini_toggle returns a controller: :Set(state)  :Get()  :Toggle()  :SetTitle(text)
local miniToggle = Toggles:create_mini_toggle({
    title = "Mini Toggle",
    flag = "exp_mini_toggle",
    default = false,

    callback = function(state)
        print("Mini Toggle:", state)
    end,
})

Toggles:create_button({
    title = "Toggle Mini Toggle",

    callback = function()
        miniToggle:Toggle()
    end,
})

-- Dropdown examples. Put dropdowns and color pickers last in a module: they open downwards and the
-- frame grows to fit them.

local Dropdowns = Exp:create_module({
    title = "Dropdowns",
    description = "Single and multiple selection",
    flag = "exp_dropdowns",
    section = "right",

    callback = function(state) end,
})

Dropdowns:create_dropdown({
    title = "Single Selection",
    flag = "exp_dropdown_single",

    options = {
        "TP",
        "Tween",
        "Walk",
    },

    maximum_options = 6,

    callback = function(option)
        print("Selected:", option)
    end,
})

Dropdowns:create_dropdown({
    title = "Multiple Selection",
    flag = "exp_dropdown_multi",

    options = {
        "Coin",
        "Gem",
        "Key",
        "Chest",
    },

    maximum_options = 6,
    multi_dropdown = true,

    callback = function(option)
        local selected = flags["exp_dropdown_multi"] or {}

        print("Last Selected:", option)
        print("All Selected:", table.concat(selected, ", "))
    end,
})

-- Player list

local PlayersModule = Exp:create_module({
    title = "Player List",
    description = "Select a player from the server",
    flag = "exp_players",
    section = "left",

    callback = function(state) end,
})

PlayersModule:create_playerlist({
    title = "Target Player",
    flag = "exp_target_player",

    callback = function(name)
        print("Target Player:", name)
    end,
})

-- Text input examples

local Inputs = Exp:create_module({
    title = "Text Inputs",
    description = "Textbox and text examples",
    flag = "exp_inputs",
    section = "right",

    callback = function(state) end,
})

Inputs:create_textbox({
    title = "Textbox",
    placeholder = "Enter text...",
    flag = "exp_textbox",

    callback = function(value)
        print("Textbox:", value)
    end,
})

local infoText = Inputs:create_text({
    text = "Status: Ready",
    CustomYSize = 30,
})

Inputs:create_button({
    title = "Update Text",

    callback = function()
        infoText:Set({
            text = "Status: Updated",
        })
    end,
})

Inputs:create_paragraph({
    title = "Paragraph",
    text = "This is an example paragraph. It can be used to display information or instructions.",
})

Inputs:create_divider({
    showtopic = true,
    title = "Text Components",
})

-- Button and feature examples

local Buttons = Exp:create_module({
    title = "Buttons and Features",
    description = "Buttons, keybinds and tooltips",
    flag = "exp_buttons",
    section = "left",

    callback = function(state) end,
})

local exampleButton = Buttons:create_button({
    title = "Example Button",

    callback = function()
        print("Button Clicked")
        Library.Notify.Info("Button", "You clicked the example button.", 2)
    end,
})

Buttons:create_tooltip(
    exampleButton,
    "Click to execute this example action."
)

Buttons:create_feature({
    title = "Feature Example",
    flag = "exp_feature",
    default = "G",

    callback = function(checked)
        print("Feature Checked:", checked)
    end,

    button_callback = function()
        print("Feature Key Pressed")
    end,
})

Buttons:create_section({
    title = "Additional Controls",
})

Buttons:create_button({
    title = "Second Button",

    callback = function()
        Library.Notify.Success("Success", "Second button clicked.", 2)
    end,
})

-- Color picker examples: click a row and the picker opens right under it (saturation / brightness area and hue bar).
-- The callback runs while you drag. :Set(color) changes it from code, :Get() reads it.

local ColorPickers = Exp:create_module({
    title = "Color Pickers",
    description = "Custom color selection",
    flag = "exp_color_pickers",
    section = "right",

    callback = function(state) end,
})

local expColor

ColorPickers:create_button({
    title = "Reset First Color",

    callback = function()
        expColor:Set(Color3.fromRGB(205, 205, 215))
    end,
})

expColor = ColorPickers:create_colorpicker({
    title = "Default Color",
    flag = "exp_color_default",

    default = Color3.fromRGB(205, 205, 215),

    callback = function(color)
        print("Selected Color:", color)
    end,
})

-- With alpha (GG.ColorPickerAlpha, or alpha = true on one picker) the callback gets the alpha as its second argument.
-- :GetAlpha() reads it and :Set(color, alpha) changes both.
ColorPickers:create_colorpicker({
    title = "Color With Alpha",
    flag = "exp_color_alpha",

    default = Color3.fromRGB(80, 160, 255),
    alpha = true,

    callback = function(color, alpha)
        print("Color:", color, "Alpha:", alpha)
    end,
})

ColorPickers:create_colorpicker({
    title = "Red Color (no alpha)",
    flag = "exp_color_red",

    default = Color3.fromRGB(255, 70, 70),
    alpha = false,

    callback = function(color)
        print("Red Picker:", color)
    end,
})

-- ESP tab: a preview of your own avatar that shows the effects while you change the values

local Esp = Window:create_tab("ESP", "eye")

local esp -- the ESP of the game (made further down)

local EspModule = Esp:create_module({
    title = "Player ESP",
    description = "With a live preview of your avatar",
    flag = "esp_module",
    section = "left",

    callback = function(state)
        if esp then
            esp:SetEnabled(state)
        end
    end,
})

EspModule:create_checkbox({ title = "Highlight", flag = "esp_highlight", callback = function(state) end })
EspModule:create_checkbox({ title = "Box", flag = "esp_box", callback = function(state) end })
EspModule:create_checkbox({ title = "Name", flag = "esp_name", callback = function(state) end })
EspModule:create_checkbox({ title = "Health Bar", flag = "esp_health", callback = function(state) end })
EspModule:create_checkbox({ title = "Tracer", flag = "esp_tracer", callback = function(state) end })

EspModule:create_slider({
    title = "Health (preview)",
    flag = "esp_health_value",

    minimum_value = 0,
    maximum_value = 100,
    value = 100,

    round_number = true,

    callback = function(value) end,
})

-- The ESP is written ONCE, and the same code runs in the game and in the preview, so the preview looks like the ESP
-- your script really draws.   { Create(env), Update(object, target, settings), Remove(object) }
--   env.Drawing   the real Drawing library in the game, a stand-in in the preview (Square, Line, Text, Circle)
--   env.Highlight a function: Instance.new("Highlight") in the game, a stand-in in the preview
--   target        where the player is on the screen: Position and Size (the rectangle), Top, Bottom, Center, Origin
--                 (where a tracer starts), Head, Root, Name, DisplayName, Health, MaxHealth, Distance, OnScreen, Character
local function flagColor(flag, default)
    local value = flags[flag]
    if type(value) == "table" and value.R then
        return Color3.new(value.R, value.G, value.B), value.A or 1
    end
    return default, 1
end

local ESP = {}

function ESP.Create(env)
    local drawing = env.Drawing
    local object = {
        boxFill = drawing.new("Square"),
        boxOutline = drawing.new("Square"),
        box = drawing.new("Square"),
        name = drawing.new("Text"),
        healthBack = drawing.new("Square"),
        health = drawing.new("Square"),
        tracer = drawing.new("Line"),
        highlight = env.Highlight(),
    }
    object.boxFill.Filled = true
    object.boxOutline.Color = Color3.new(0, 0, 0)
    object.boxOutline.Thickness = 3
    object.boxOutline.ZIndex = 1
    object.box.Thickness = 1
    object.box.ZIndex = 2
    object.name.Center = true
    object.name.Outline = true
    object.name.Size = 13
    object.healthBack.Filled = true
    object.healthBack.Color = Color3.new(0, 0, 0)
    object.health.Filled = true
    object.health.ZIndex = 2
    object.highlight.Parent = gethui and gethui() or game:GetService("CoreGui")
    return object
end

function ESP.Update(object, target, settings)
    local shown = target.OnScreen
    local boxOn = shown and settings.box
    local fill = boxOn and settings.boxFillOn

    object.box.Visible = boxOn
    object.boxOutline.Visible = boxOn
    object.boxFill.Visible = fill
    object.name.Visible = shown and settings.name
    object.healthBack.Visible = shown and settings.health
    object.health.Visible = shown and settings.health
    object.tracer.Visible = shown and settings.tracer
    object.highlight.Enabled = shown and settings.highlight
    if not shown then
        return
    end

    object.box.Position, object.box.Size, object.box.Color = target.Position, target.Size, settings.boxColor
    object.boxOutline.Position, object.boxOutline.Size = target.Position, target.Size
    object.boxFill.Position, object.boxFill.Size = target.Position, target.Size
    object.boxFill.Color, object.boxFill.Transparency = settings.boxFillColor, settings.boxFillAlpha

    object.name.Text = target.DisplayName
    object.name.Color = settings.boxColor
    object.name.Position = target.Top - Vector2.new(0, 17)

    local ratio = math.clamp(target.Health / target.MaxHealth, 0, 1)
    object.healthBack.Position = target.Position - Vector2.new(7, 1)
    object.healthBack.Size = Vector2.new(4, target.Size.Y + 2)
    object.health.Position = Vector2.new(target.Position.X - 6, target.Position.Y + target.Size.Y * (1 - ratio))
    object.health.Size = Vector2.new(2, target.Size.Y * ratio)
    object.health.Color = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 110), ratio)

    object.tracer.From, object.tracer.To, object.tracer.Color = target.Origin, target.Bottom, settings.boxColor

    object.highlight.Adornee = target.Character -- (ignored in the preview)
    object.highlight.FillColor = settings.highlightFill
    object.highlight.FillTransparency = 1 - settings.highlightFillAlpha
    object.highlight.OutlineColor = settings.highlightOutline
end

function ESP.Remove(object)
    for _, drawn in pairs(object) do
        if typeof(drawn) == "Instance" then
            drawn:Destroy()
        else
            drawn:Remove()
        end
    end
end

-- The settings are read on every frame, so they follow the controls (the flags of the controls below).
local function espSettings()
    local boxColor = flagColor("esp_box_color", Color3.new(1, 1, 1))
    local boxFillColor, boxFillAlpha = flagColor("esp_box_fill", Color3.new(1, 1, 1))
    local highlightFill, highlightFillAlpha = flagColor("esp_fill", Color3.fromRGB(255, 70, 70))
    return {
        box = flags.esp_box == true,
        boxColor = boxColor,
        boxFillOn = flags.esp_box == true and flags.esp_box_fill ~= nil,
        boxFillColor = boxFillColor,
        boxFillAlpha = boxFillAlpha * 0.5,
        name = flags.esp_name == true,
        health = flags.esp_health == true,
        tracer = flags.esp_tracer == true,
        highlight = flags.esp_highlight == true,
        highlightFill = highlightFill,
        highlightFillAlpha = highlightFillAlpha,
        highlightOutline = flagColor("esp_outline", Color3.new(1, 1, 1)),
    }
end

-- The game: the same ESP on every other player (needs the Drawing library of your executor).
-- It follows the toggle of the module, so it is only drawn while "Player ESP" is on.
esp = Library.CreateESP(ESP, espSettings)
if esp then
    esp:SetEnabled(flags.esp_module == true) -- the module may have been saved as on
end

-- The preview: a big panel for the right column of the tab, with your avatar looking at you in a framed box.
-- It works only while this tab is open. Drag the avatar to turn it, or pass rotate = true to make it turn by itself.
-- rig: "R6", "R15" or "Auto" (the rig of the character you play). The R6 / R15 buttons in its corner switch it and the
-- lit one is the avatar on screen. With a flag, the rig you pick is saved.
local preview = Esp:create_preview_panel({
    title = "ESP Preview",
    section = "right",
    height = 400,
    rig = "Auto",
    flag = "esp_preview_rig",
})

-- SetESP runs YOUR ESP in the preview. Nothing else to write: no second drawing code for the preview.
preview:SetESP(ESP, espSettings)

-- Without an ESP of your own, Bind makes the preview draw a box, a name and a health bar by itself from your flags:
--   preview:Bind({ Highlight = "esp_highlight", HighlightFill = "esp_fill", Box = "esp_box", BoxStyle = "esp_box_style", ... })
-- (see the notes of Preview:Bind). Other things you can call: preview:SetRotation(false), preview:SetRig("R6"),
-- preview:GetRig(), preview:Refresh(), preview:ClearESP().

-- color pickers last: they open downwards
EspModule:create_colorpicker({
    title = "Fill Color",
    flag = "esp_fill",

    default = Color3.fromRGB(255, 70, 70),
    alpha = true, -- the alpha bar is the transparency of the fill (0 = nothing, 1 = solid)

    callback = function(color, alpha) end,
})

EspModule:create_colorpicker({
    title = "Outline Color",
    flag = "esp_outline",

    default = Color3.fromRGB(255, 255, 255),
    alpha = false,

    callback = function(color) end,
})

EspModule:create_colorpicker({
    title = "Box Color",
    flag = "esp_box_color",

    default = Color3.fromRGB(255, 255, 255),
    alpha = false,

    callback = function(color) end,
})

EspModule:create_colorpicker({
    title = "Box Fill",
    flag = "esp_box_fill",

    default = Color3.fromRGB(255, 255, 255),
    alpha = true,

    callback = function(color, alpha) end,
})



-- Themes tab

local Themes = Window:create_tab("Themes", "palette")

-- The theme editor adds two modules:
--   Colors  (section): every color of the UI, repainted live while you drag
--   Themes  (themes_section): pick a theme, save your colors as a theme, delete, copy / paste a theme code
-- Saved themes load again at start-up and show up in Library.GetThemes().
Themes:create_theme_editor({
    title = "Theme Editor",
    section = "right",
    themes_section = "left",
})

local Appearance = Themes:create_module({
    title = "Appearance",
    description = "Transparency and background",
    flag = "theme_appearance",
    section = "left",

    callback = function(state) end,
})

Appearance:create_slider({
    title = "Window Transparency",
    flag = "theme_transparency",

    minimum_value = 0,
    maximum_value = 90,
    value = 15,

    round_number = true,

    left_color = Color3.fromRGB(255, 255, 255),
    max_color = Color3.fromRGB(0, 0, 0),

    callback = function(value)
        if ready then
            Library.SetTransparency(value / 100)
        end
    end,
})

Appearance:create_button({
    title = "Set Image Background",

    callback = function()
        Window:SetImageBackground(
            "rbxassetid://76051962811019",
            "Crop",
            0.7
        )
    end,
})

-- Settings tab

local Settings = Window:create_tab("Settings", "settings")

-- Notification examples

local Notifications = Settings:create_module({
    title = "Notifications",
    description = "Test notification types and styles",
    flag = "settings_notifications",
    section = "left",

    callback = function(state) end,
})

-- The main API: any script can call it, whatever the style (old, new or dynamic) is
Notifications:create_button({
    title = "Library:Notify({...})",

    callback = function()
        Library:Notify({
            Title = "Sora x Hikaru",
            Content = "Configuration loaded.",
            Type = "Success",           -- Success | Error | Warning | Info
            Duration = 4,
        })
    end,
})

Notifications:create_button({
    title = "Info Notification",

    callback = function()
        Library.Notify.Info(
            "Information",
            "This is an information notification.",
            3
        )
    end,
})

Notifications:create_button({
    title = "Success Notification",

    callback = function()
        Library.Notify.Success(
            "Success",
            "Your action was completed.",
            3
        )
    end,
})

Notifications:create_button({
    title = "Warning Notification",

    callback = function()
        Library.Notify.Warn(
            "Warning",
            "Please check this message.",
            3
        )
    end,
})

Notifications:create_button({
    title = "Error Notification",

    callback = function()
        Library.Notify.Error(
            "Error",
            "Something went wrong.",
            3
        )
    end,
})

Notifications:create_button({
    title = "Dynamic Island Live Activity",

    callback = function()
        if Library.GetNotifyMode() ~= "dynamic" then
            Library.Notify.Info(
                "Dynamic Island",
                "Select the dynamic notification style first.",
                3
            )
            return
        end

        -- GetDynamicIsland returns the island itself: LiveActivity, Update, Dismiss, SetSound...
        local island = Library.GetDynamicIsland()

        if island then
            island:LiveActivity(
                "Downloading",
                "Fetching data...",
                5,
                "download"
            )
        end
    end,
})

Notifications:create_button({
    title = "Notification With Icon",

    callback = function()
        Library.Notify.Send({
            title = "Sora x Hikaru",
            text = "This notification uses a Lucide icon.",
            duration = 4,
            type = "info",
            icon = "rocket",
        })
    end,
})

-- keep the dropdown last: it opens downwards
Notifications:create_dropdown({
    title = "Notification Style",
    flag = "settings_notify_style",

    options = {
        "new",
        "old",
        "dynamic",
    },

    maximum_options = 3,

    callback = function(mode)
        if ready then
            Library.SetNotifyMode(mode)
        end
    end,
})

-- Dialog examples

local Dialogs = Settings:create_module({
    title = "Dialogs",
    description = "Confirmation dialog examples",
    flag = "settings_dialogs",
    section = "right",

    callback = function(state) end,
})

Dialogs:create_button({
    title = "Open Confirmation Dialog",

    callback = function()
        Window:Dialog({
            Icon = "triangle-alert",
            IconThemed = true,

            Title = "Reset Configuration?",
            Content = "This action cannot be undone.",

            Dismissible = true,

            Buttons = {
                {
                    Title = "Cancel",
                    Variant = "Secondary",
                },

                {
                    Title = "Reset",
                    Variant = "Destructive",
                    Icon = "trash-2",

                    Callback = function()
                        Library.Notify.Success(
                            "Configuration",
                            "Reset confirmed.",
                            2
                        )
                    end,
                },
            },
        })
    end,
})

-- Progress bar

local Loading = Settings:ProgressBar({
    Title = "Loading",
    Desc = "Loading data...",
    Icon = "loader",

    Value = {
        Min = 0,
        Max = 100,
        Default = 0,
    },

    Visible = false,
    AutoHide = true,

    OnComplete = function()
        Library.Notify.Success(
            "Completed",
            "Loading finished.",
            2
        )
    end,
})

local Progress = Settings:create_module({
    title = "Progress Bar",
    description = "Progress bar controls",
    flag = "settings_progress",
    section = "left",

    callback = function(state) end,
})

Progress:create_button({
    title = "Run Progress Bar",

    callback = function()
        Loading:Reset()
        Loading:Run(5)
    end,
})

-- General settings

local General = Settings:create_module({
    title = "General",
    description = "Watermark and search settings",
    flag = "settings_general",
    section = "right",

    callback = function(state) end,
})

General:create_checkbox({
    title = "Show Watermark",
    flag = "settings_watermark",

    callback = function(state)
        Library.SetWatermark(state)
    end,
})

General:create_button({
    title = "Search For Speed",

    callback = function()
        Window:Search("speed")
    end,
})

General:create_paragraph({
    title = "Keyboard Shortcuts",
    text = "Insert: Show or hide the UI. Ctrl + F: Open search.",
})

-- Profiles: save the state of your features under a name and load it again at any time, without rebuilding the UI.
-- A profile holds every control value, the keybinds and the module settings. The theme, the notification style
-- and the window position are not part of a profile.
-- Without UI:  Library.SaveProfile("Legit")  Library.LoadProfile("Legit")  Library.GetProfiles()
--              Library.DeleteProfile("Legit")  Library.ExportProfile("Legit")  Library.ImportProfile("Copy", code)
Settings:create_profile_module({
    title = "Profiles",
    section = "right",
})

-- Visual features (they need the matching GG option set to true, see the top of this file)

local Visual = Settings:create_module({
    title = "Visual",
    description = "Palette, history, array list, window size",
    flag = "settings_visual",
    section = "right",

    callback = function(state) end,
})

Visual:create_button({
    title = "Command Palette (Ctrl + K)",

    callback = function()
        Library.OpenCommandPalette()
    end,
})

Visual:create_button({
    title = "Notification History",

    callback = function()
        Library.OpenNotificationHistory()
    end,
})

-- Your own commands show up in the palette. Name and Callback are required.
Library.AddCommand({
    Name = "Say hello",
    Description = "Shows a notification",
    Keywords = "greet test",
    Callback = function()
        Library:Notify({ Title = "Sora x Hikaru", Content = "Hello from the command palette.", Type = "Info", Duration = 3 })
    end,
})

Visual:create_checkbox({
    title = "Array List",
    flag = "settings_arraylist",

    callback = function(state)
        if ready then
            Library.SetArrayList(state)
        end
    end,
})

Visual:create_button({
    title = "Window Size: Smaller",

    callback = function()
        Library.SetWindowScale(Library.GetWindowScale() - 0.1)
    end,
})

Visual:create_button({
    title = "Window Size: Bigger",

    callback = function()
        Library.SetWindowScale(Library.GetWindowScale() + 0.1)
    end,
})

-- keep the dropdown last: it opens downwards
Visual:create_dropdown({
    title = "Array List Position",
    flag = "settings_arraylist_position",

    options = {
        "TopRight",
        "TopLeft",
        "BottomRight",
        "BottomLeft",
    },

    maximum_options = 4,

    callback = function(position)
        if ready then
            Library.SetArrayListPosition(position)
        end
    end,
})

-- Configuration settings

local Config = Settings:create_module({
    title = "Configuration",
    description = "Save, load, export and reset settings",
    flag = "settings_config",
    section = "left",

    callback = function(state) end,
})

Config:create_button({
    title = "Save Configuration",

    callback = function()
        Library.SaveConfig()
    end,
})

Config:create_button({
    title = "Load Configuration",

    callback = function()
        Library.LoadConfig()
    end,
})

Config:create_button({
    title = "Export Configuration",

    callback = function()
        Library.ExportConfig()
    end,
})

Config:create_button({
    title = "Reset Configuration",

    callback = function()
        Library.ResetConfig()
    end,
})

-- Load UI

Window:load()

Main:Select()

ready = true

Library:Notify({
    Title = "Sora x Hikaru",
    Content = "PureBlack loaded successfully. Press Insert to hide or show the UI.",
    Type = "Success",
    Duration = 4,
})
