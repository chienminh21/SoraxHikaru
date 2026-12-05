--@part controls/button
            -- ===================== Button =====================
            function ModuleManager:create_button(settings: any)
                LayoutOrderModule = LayoutOrderModule + 1

                if self._size == 0 then self._size = 11 end
                self._size += 28

                if ModuleManager._state then
                    Module.Size = UDim2.fromOffset(241, 93 + self._size)
                end
                Options.Size = UDim2.fromOffset(241, self._size)

                local Button = Instance.new("TextButton")
                Button.Size = UDim2.new(0, 207, 0, 26)
                Button.BackgroundColor3 = CurrentTheme.Accent
                Button.BackgroundTransparency = 0.15
                Button.AutoButtonColor = false
                Button.Font = Enum.Font.GothamBold
                Button.TextSize = 12
                Button.TextColor3 = Color3.fromRGB(255, 255, 255)
                Button.Text = settings.title or "Button"
                Button.BorderSizePixel = 0
                Button.LayoutOrder = LayoutOrderModule
                Button.Parent = Options

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 6)
                corner.Parent = Button

                local stroke = Instance.new("UIStroke")
                stroke.Color = CurrentTheme.Accent
                stroke.Transparency = 0.4
                stroke.Parent = Button

                Button.MouseEnter:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0
                    }):Play()
                end)
                Button.MouseLeave:Connect(function()
                    TweenService:Create(Button, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0.15
                    }):Play()
                end)

                Button.MouseButton1Click:Connect(function()
                    if settings.callback then
                        settings.callback()
                    end
                end)

                return Button
            end

