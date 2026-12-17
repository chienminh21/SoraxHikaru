--@part features/commands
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

