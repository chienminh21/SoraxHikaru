--@part controls/player-list
            -- ===================== Player List =====================
            function ModuleManager:create_playerlist(settings: any)
                local players = {}
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer then
                        table.insert(players, plr.Name)
                    end
                end
                if #players == 0 then
                    players = {"(no players)"}
                end

                local dd = ModuleManager:create_dropdown({
                    title = settings.title or "Player",
                    flag = settings.flag or "playerlist",
                    options = players,
                    multi_dropdown = settings.multi_dropdown or false,
                    maximum_options = settings.maximum_options or 8,
                    callback = settings.callback or function() end
                })

                -- refresh khi có người vào/ra
                trackedConnect(Players.PlayerAdded, function()
                    -- dropdown không rebuild dễ, chỉ notify
                end)

                return dd
            end

