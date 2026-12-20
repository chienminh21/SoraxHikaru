--@part controls/preview
  function ModuleManager:create_preview(settings: any)
                settings = settings or {}
                LayoutOrderModule = LayoutOrderModule + 1
                local height = math.clamp(settings.height or 150, 90, 260)

                if self._size == 0 then self._size = 11 end
                self._size += height + 5

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Row = mk('Frame', {
                    Name = 'PreviewRow',
                    Size = UDim2.new(0, 207, 0, height),
                    BackgroundColor3 = CurrentTheme.Card,
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    LayoutOrder = LayoutOrderModule,
                }, Options)
                mk('UICorner', { CornerRadius = UDim.new(0, 8) }, Row)
                local RowStroke = mk('UIStroke', { Color = CurrentTheme.Stroke, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Row)

                local themeCallbacks = {}
                local function repaint()
                    Row.BackgroundColor3 = CurrentTheme.Card
                    RowStroke.Color = CurrentTheme.Stroke
                    for _, callback in ipairs(themeCallbacks) do
                        callback()
                    end
                end
                table.insert(Library._theme_hooks, repaint)
                table.insert(extraHooks, repaint)

                return createAvatarPreview(Row, settings, {
                    -- only while the module is open: the preview costs nothing when it is closed
                    isActive = function()
                        return ModuleManager._state
                    end,
                    connect = trackedConnect,
                    onTheme = function(callback)
                        table.insert(themeCallbacks, callback)
                    end,
                })
            end

