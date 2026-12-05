--@part modules/module-size
            -- Scroll the column so an expanded control (an open dropdown, a color picker) is fully visible
            function ModuleManager:reveal(target, delaySeconds)
                task.delay(delaySeconds or 0.1, function()
                    local section = settings.section
                    if not target.Parent or not section.Parent then
                        return
                    end

                    local scale = math.max(UIScale.Scale, 0.01)
                    local overflow = (target.AbsolutePosition.Y + target.AbsoluteSize.Y) - (section.AbsolutePosition.Y + section.AbsoluteSize.Y)
                    if overflow > -12 then
                        local maxScroll = math.max(section.AbsoluteCanvasSize.Y - section.AbsoluteWindowSize.Y, 0)
                        section.CanvasPosition = Vector2.new(0, math.min(section.CanvasPosition.Y + (overflow + 12) / scale, maxScroll))
                    end
                end)
            end

            function ModuleManager:refresh_size()
                if not ModuleManager._state then
                    return
                end

                local optionsHeight = get_options_height()

                Options.Size = UDim2.fromOffset(241, optionsHeight)
                Module.Size = UDim2.fromOffset(241, 93 + optionsHeight)
            end

            -- UIListLayout can update its content size one frame after a control
            -- is inserted. Recalculate after the layout has settled so the last
            -- control is not clipped by Module.ClipsDescendants.
            local function schedule_size_refresh()
                task.defer(function()
                    task.defer(function()
                        ModuleManager:refresh_size()
                    end)
                end)
            end

            Options.ChildAdded:Connect(schedule_size_refresh)
            Options.ChildRemoved:Connect(schedule_size_refresh)

