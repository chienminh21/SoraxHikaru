--@part controls/section
            -- ===================== Section / Group =====================
            function ModuleManager:create_section(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1
                if self._size == 0 then self._size = 11 end
                self._size += 22

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local section = Instance.new("Frame")
                section.Size = UDim2.new(0, 207, 0, 18)
                section.BackgroundTransparency = 1
                section.LayoutOrder = LayoutOrderModule
                section.Parent = Options

                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamBold
                label.TextSize = 11
                label.TextColor3 = CurrentTheme.Accent
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Text = settings.title or "Section"
                label.Parent = section

                local line = Instance.new("Frame")
                line.Size = UDim2.new(1, 0, 0, 1)
                line.Position = UDim2.new(0, 0, 1, 0)
                line.BackgroundColor3 = CurrentTheme.Stroke
                line.BackgroundTransparency = 0.4
                line.BorderSizePixel = 0
                line.Parent = section

                return section
            end

