--@part features/profiles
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

