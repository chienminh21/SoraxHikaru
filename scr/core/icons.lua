--@part core/icons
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

