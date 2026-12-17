--@part window/window-api
    function self:Update1Run(a)
        if a == "nil" then
            Container.BackgroundTransparency = 0.05
        else
            pcall(function()
                Container.BackgroundTransparency = tonumber(a)
            end)
        end
    end

    function self:SetTransparency(value)
        value = math.clamp(tonumber(value) or 0.15, 0, 0.9)
        GG.Transparency = value
        Container.BackgroundTransparency = value
    end

    Library.SetTransparency = function(value)
        if Library._ui then
            local container = Library._ui:FindFirstChild("Container")
            if container then
                value = math.clamp(tonumber(value) or 0.15, 0, 0.9)
                GG.Transparency = value
                container.BackgroundTransparency = value
            end
        end
    end

    function self:UIVisiblity()
        MainGui.Enabled = not MainGui.Enabled;
    end;

    function self:change_visiblity(state: boolean)
        if state then
            TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(698, 479)
            }):Play()
        else
            TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(104.5, 52)
            }):Play()
        end
    end
    

    function self:load()
        local content = {}
    
        for _, object in MainGui:GetDescendants() do
            if not object:IsA('ImageLabel') then
                continue
            end
    
            table.insert(content, object)
        end
    
        ContentProvider:PreloadAsync(content)
        self:get_device()

        if self._device == 'Mobile' or self._device == 'Unknown' then
            self:get_screen_scale()
            self._apply_window_scale()
    
            Connections['ui_scale'] = workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(function()
                self:get_screen_scale()
                self._apply_window_scale()
            end)
        end
    
        TweenService:Create(Container, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(698, 479)
        }):Play()

        AcrylicBlur.new(Container)

        -- Watermark: GG.Watermark = false turns it off for good (and the button is hidden);
        -- otherwise the saved choice wins, then GG.Watermark decides
        local savedWatermark = Library._config._library.watermark
        if GG.Watermark == false then
            savedWatermark = false
        elseif savedWatermark == nil then
            savedWatermark = true
        end
        Library.SetWatermark(savedWatermark, true)

        self._ui_loaded = true
    end

    function self:update_tabs(tab: TextButton)
        local highlight = GG.TabHighlight == true  -- the box slides, so the buttons themselves stay transparent

        for index, object in Tabs:GetChildren() do
            if object.Name ~= 'Tab' then
                continue
            end

            if object == tab then
                if not object:GetAttribute('TabSelected') then
                    object:SetAttribute('TabSelected', true)

                    if highlight then
                        self:move_tab_highlight(object.LayoutOrder, true)
                    else
                        local offset = object.LayoutOrder * (0.113 / 1.3)

                        TweenService:Create(Pin, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Position = UDim2.fromScale(0.026, 0.135 + offset)
                        }):Play()

                        TweenService:Create(object, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.5
                        }):Play()
                    end

                    TweenService:Create(object.TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        TextTransparency = 0.2,
                        TextColor3 = CurrentTheme.Accent
                    }):Play()

                    TweenService:Create(object.TextLabel.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Offset = Vector2.new(1, 0)
                    }):Play()

                    TweenService:Create(object.Icon, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        ImageTransparency = 0.2,
                        ImageColor3 = CurrentTheme.Accent
                    }):Play()
                end

                continue
            end

            if object:GetAttribute('TabSelected') then
                object:SetAttribute('TabSelected', false)

                TweenService:Create(object, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play()
                
                TweenService:Create(object.TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    TextTransparency = 0.7,
                    TextColor3 = CurrentTheme.TextPrimary
                }):Play()

                TweenService:Create(object.TextLabel.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Offset = Vector2.new(0, 0)
                }):Play()

                TweenService:Create(object.Icon, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    ImageTransparency = 0.8,
                    ImageColor3 = Color3.fromRGB(255, 255, 255)
                }):Play()
            end
        end
    end

    function self:update_sections(left_section: ScrollingFrame, right_section: ScrollingFrame)
        for _, object in Sections:GetChildren() do
            if object == left_section or object == right_section then
                object.Visible = true

                continue
            end

            object.Visible = false
        end
    end

    -- After a tab is destroyed: keep LayoutOrder contiguous, move the pin and select a fallback tab
    function self:renumber_tabs(selectFallback)
        local tabs = self._tabs or {}

        for index, tabManager in ipairs(tabs) do
            tabManager.Frame.LayoutOrder = index - 1
        end
        self._tab = #tabs

        local selected = nil
        for _, tabManager in ipairs(tabs) do
            if tabManager.LeftSection.Visible or tabManager.RightSection.Visible then
                selected = tabManager
            end
        end

        if not selected and selectFallback and tabs[1] then
            selected = tabs[1]
            self:update_tabs(selected.Frame)
            self:update_sections(selected.LeftSection, selected.RightSection)
        end

        if selected then
            if GG.TabHighlight then
                self:move_tab_highlight(selected.Frame.LayoutOrder, true)
            else
                TweenService:Create(Pin, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.fromScale(0.026, 0.135 + selected.Frame.LayoutOrder * (0.113 / 1.3))
                }):Play()
            end
        end
    end

