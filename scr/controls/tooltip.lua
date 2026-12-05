--@part controls/tooltip
            -- ===================== Tooltip helper =====================
            function ModuleManager:create_tooltip(guiObject, text)
                local tip = Instance.new("TextLabel")
                tip.BackgroundColor3 = Color3.fromRGB(25, 27, 35)
                tip.BackgroundTransparency = 0.05
                tip.TextColor3 = Color3.fromRGB(230, 230, 240)
                tip.Font = Enum.Font.Gotham
                tip.TextSize = 11
                tip.Text = text or ""
                tip.Visible = false
                tip.ZIndex = 300
                tip.Size = UDim2.new(0, 0, 0, 22)
                tip.AutomaticSize = Enum.AutomaticSize.X
                tip.Parent = Library._ui or CoreGui

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 5)
                corner.Parent = tip

                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, 8)
                pad.PaddingRight = UDim.new(0, 8)
                pad.Parent = tip

                local stroke = Instance.new("UIStroke")
                stroke.Color = CurrentTheme.Stroke
                stroke.Transparency = 0.4
                stroke.Parent = tip

                guiObject.MouseEnter:Connect(function()
                    tip.Visible = true
                end)
                guiObject.MouseLeave:Connect(function()
                    tip.Visible = false
                end)
                trackedConnect(RunService.RenderStepped, function()
                    if tip.Visible then
                        tip.Position = UDim2.fromOffset(mouse.X + 14, mouse.Y + 12)
                    end
                end)

                return tip
            end

