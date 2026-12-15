--@part core/options
getgenv().GG = getgenv().GG or {}

-- Defaults 
GG.SelectedLanguage = GG.SelectedLanguage or "en"
GG.Theme = GG.Theme or "Dark"
GG.UIName = GG.UIName or "Sora x Hikaru"
GG.FolderName = GG.FolderName or "SoraHikaru"
GG.GuiName = GG.GuiName or "SoraHikaru"
GG.Transparency = GG.Transparency or 0.15
GG.Watermark = GG.Watermark ~= false
GG.ToggleKey = GG.ToggleKey or Enum.KeyCode.Insert  -- phím mở/đóng UI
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

