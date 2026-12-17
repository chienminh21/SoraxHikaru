--@part notifications/dispatcher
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

