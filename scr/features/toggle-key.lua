--@part features/toggle-key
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

