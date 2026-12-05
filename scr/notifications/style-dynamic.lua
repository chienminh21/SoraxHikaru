--@part notifications/style-dynamic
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

