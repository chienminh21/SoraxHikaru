--@part window/frame
function Library:create_ui()
    local old_SoraHikaru = CoreGui:FindFirstChild(GUI_NAME)

    if old_SoraHikaru then
        Debris:AddItem(old_SoraHikaru, 0)
    end

    local MainGui = Instance.new('ScreenGui')
    MainGui.ResetOnSpawn = false
    MainGui.Name = GUI_NAME
    MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    MainGui.Parent = CoreGui
    
    local Container = Instance.new('Frame')
    Container.ClipsDescendants = true
    Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Container.AnchorPoint = Vector2.new(0.5, 0.5)
    Container.Name = 'Container'
    Container.BackgroundTransparency = GG.Transparency or 0.25
    Container.BackgroundColor3 = CurrentTheme.Background
    Container.Position = UDim2.new(0.5, 0, 0.5, 0)
    Container.Size = UDim2.new(0, 0, 0, 0)
    Container.Active = true
    Container.BorderSizePixel = 0
    Container.Parent = MainGui
    
    local UICorner = Instance.new('UICorner')
    UICorner.CornerRadius = UDim.new(0, 12)
    UICorner.Parent = Container
    
    local UIStroke = Instance.new('UIStroke')
    UIStroke.Color = CurrentTheme.Stroke
    UIStroke.Transparency = 0.3
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = Container
    
    local Handler = Instance.new('Frame')
    Handler.BackgroundTransparency = 1
    Handler.Name = 'Handler'
    Handler.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Handler.Size = UDim2.new(0, 698, 0, 479)
    Handler.BorderSizePixel = 0
    Handler.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Handler.Parent = Container
    
    local Tabs = Instance.new('ScrollingFrame')
    Tabs.ScrollBarImageTransparency = 1
    Tabs.ScrollBarThickness = 0
    Tabs.Name = 'Tabs'
    Tabs.Size = UDim2.new(0, 129, 0, 330)
    Tabs.Selectable = false
    Tabs.AutomaticCanvasSize = Enum.AutomaticSize.XY
    Tabs.BackgroundTransparency = 1
    Tabs.Position = UDim2.new(0.026097271591424942, 0, 0.1111111119389534, 0)
    Tabs.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Tabs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Tabs.BorderSizePixel = 0
    Tabs.CanvasSize = UDim2.new(0, 0, 0.5, 0)
    Tabs.Parent = Handler
    
    local UIListLayout = Instance.new('UIListLayout')
    UIListLayout.Padding = UDim.new(0, 4)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Tabs
    
    local ClientName = Instance.new('TextLabel')
    ClientName.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    ClientName.TextColor3 = Color3.fromRGB(255, 255, 255)
    ClientName.TextTransparency = 0
    ClientName.Text = UI_NAME
    ClientName.Name = 'ClientName'
    ClientName.Size = UDim2.new(0, 110, 0, 16)
    ClientName.AnchorPoint = Vector2.new(0, 0.5)
    ClientName.Position = UDim2.new(0.0560000017285347, 0, 0.054999999701976776, 0)
    ClientName.BackgroundTransparency = 1
    ClientName.TextXAlignment = Enum.TextXAlignment.Left
    ClientName.BorderSizePixel = 0
    ClientName.TextSize = 14
    ClientName.Parent = Handler
    
    -- Galactic Text Effect
    if GG.GalacticText then
        local UIGradient = Instance.new('UIGradient')
        UIGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, GG.GalacticColor1),
            ColorSequenceKeypoint.new(0.5, GG.GalacticColor2),
            ColorSequenceKeypoint.new(1, GG.GalacticColor1)
        }
        UIGradient.Parent = ClientName

        --  gradient loop
        task.spawn(function()
            local offset = 0
            while ClientName and ClientName.Parent do
                offset = offset + 0.015 * (GG.GalacticSpeed or 1.5)
                if offset > 1 then offset = -1 end
                UIGradient.Offset = Vector2.new(offset, 0)
                task.wait()
            end
        end)
    else
        ClientName.TextColor3 = CurrentTheme.Accent
    end
    
    local Pin = Instance.new('Frame')
    Pin.Name = 'Pin'
    Pin.Position = UDim2.new(0.026000000536441803, 0, 0.13600000739097595, 0)
    Pin.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Pin.Size = UDim2.new(0, 2, 0, 16)
    Pin.BorderSizePixel = 0
    Pin.BackgroundColor3 = CurrentTheme.Accent
    Pin.Parent = Handler
    
    local UICorner = Instance.new('UICorner')
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Pin

    -- GG.TabHighlight: a box that slides to the selected tab. The pin becomes its left edge.
    -- The box lives in a clipping frame with the size of the tab list, so it never leaves the list.
    local TabHighlight = nil
    if GG.TabHighlight then
        local TabsClip = Instance.new('Frame')
        TabsClip.Name = 'TabsClip'
        TabsClip.BackgroundTransparency = 1
        TabsClip.BorderSizePixel = 0
        TabsClip.ClipsDescendants = true
        TabsClip.Position = Tabs.Position
        TabsClip.Size = Tabs.Size
        TabsClip.ZIndex = 1
        TabsClip.Parent = Handler
        Tabs.ZIndex = 2

        TabHighlight = Instance.new('Frame')
        TabHighlight.Name = 'TabHighlight'
        TabHighlight.Size = UDim2.fromOffset(129, 38)
        TabHighlight.BackgroundColor3 = CurrentTheme.Accent
        TabHighlight.BackgroundTransparency = 0.88
        TabHighlight.BorderSizePixel = 0
        TabHighlight.Visible = false -- until a tab is selected
        TabHighlight.Parent = TabsClip

        local HighlightCorner = Instance.new('UICorner')
        HighlightCorner.CornerRadius = UDim.new(0, 5)
        HighlightCorner.Parent = TabHighlight

        Pin.AnchorPoint = Vector2.new(0, 0.5)
        Pin.Position = UDim2.new(0, 3, 0.5, 0)
        Pin.Parent = TabHighlight

        table.insert(Library._theme_hooks, function()
            TabHighlight.BackgroundColor3 = CurrentTheme.Accent
        end)
    end

    -- Slides the box to the tab with this LayoutOrder (every tab is 38 px high with 4 px between them)
    function self:move_tab_highlight(order, animate)
        if not TabHighlight then
            return
        end
        self._highlight_order = order
        TabHighlight.Visible = true

        local position = UDim2.fromOffset(0, order * 42 - Tabs.CanvasPosition.Y)
        if animate then
            TweenService:Create(TabHighlight, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = position
            }):Play()
        else
            TabHighlight.Position = position
        end
    end

    if TabHighlight then
        Tabs:GetPropertyChangedSignal('CanvasPosition'):Connect(function()
            if self._highlight_order then
                self:move_tab_highlight(self._highlight_order, false)
            end
        end)
    end
    
    local Icon = Instance.new('ImageLabel')
    Icon.ImageColor3 = CurrentTheme.Accent
    Icon.ScaleType = Enum.ScaleType.Fit
    Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Icon.AnchorPoint = Vector2.new(0, 0.5)
    Icon.Image = 'rbxassetid://107819132007001'
    Icon.BackgroundTransparency = 1
    Icon.Position = UDim2.new(0.02500000037252903, 0, 0.054999999701976776, 0)
    Icon.Name = 'Icon'
    Icon.Size = UDim2.new(0, 18, 0, 18)
    Icon.BorderSizePixel = 0
    Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Icon.Parent = Handler
    
    local Divider = Instance.new('Frame')
    Divider.Name = 'Divider'
    Divider.BackgroundTransparency = 0.5
    Divider.Position = UDim2.new(0.23499999940395355, 0, 0, 0)
    Divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Divider.Size = UDim2.new(0, 1, 0, 479)
    Divider.BorderSizePixel = 0
    Divider.BackgroundColor3 = CurrentTheme.Stroke
    Divider.Parent = Handler
    
    local Sections = Instance.new('Folder')
    Sections.Name = 'Sections'
    Sections.Parent = Handler
    
    local Minimize = Instance.new('TextButton')
    Minimize.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Minimize.TextColor3 = Color3.fromRGB(0, 0, 0)
    Minimize.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Minimize.Text = ''
    Minimize.AutoButtonColor = false
    Minimize.Name = 'Minimize'
    Minimize.BackgroundTransparency = 1
    Minimize.Position = UDim2.new(0.020057305693626404, 0, 0.02922755666077137, 0)
    Minimize.Size = UDim2.new(0, 24, 0, 24)
    Minimize.BorderSizePixel = 0
    Minimize.TextSize = 14
    Minimize.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Minimize.Parent = Handler

