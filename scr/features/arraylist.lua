--@part features/arraylist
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

