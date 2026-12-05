--@part notifications/core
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

