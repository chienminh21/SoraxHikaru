--@part core/config
local Config = setmetatable({
    save = function(self: any, file_name: any, config: any)
        local success_save, result = pcall(function()
            local flags = HttpService:JSONEncode(config)
            writefile(FOLDER_NAME..'/'..file_name..'.json', flags)
        end)
    
        if not success_save then
            warn('failed to save config', result)
        elseif Library and Library._profile_hook then
            Library._profile_hook()
        end
    end,
    load = function(self: any, file_name: any, config: any)
        local success_load, result = pcall(function()
            if not isfile(FOLDER_NAME..'/'..file_name..'.json') then
                self:save(file_name, config)
        
                return
            end
        
            local flags = readfile(FOLDER_NAME..'/'..file_name..'.json')
        
            if not flags then
                self:save(file_name, config)
        
                return
            end

            return HttpService:JSONDecode(flags)
        end)
    
        if not success_load then
            warn('failed to load config', result)
        end
    
        if type(result) ~= 'table' then
            result = {
                _flags = {},
                _keybinds = {},
                _library = {}
            }
        end
    
        return result
    end
}, Config)


