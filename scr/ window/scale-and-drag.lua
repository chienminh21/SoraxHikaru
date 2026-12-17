--@part window/scale-and-drag
    local UIScale = Instance.new('UIScale')
    UIScale.Parent = Container    
    
    self._ui = MainGui
    Library._ui = MainGui  --  colorpicker 

    local function on_drag(input: InputObject, process: boolean)
        local handle = Library._resize_handle
        if handle and handle.Parent then
            local corner, size = handle.AbsolutePosition, handle.AbsoluteSize
            if input.Position.X >= corner.X and input.Position.X <= corner.X + size.X
                and input.Position.Y >= corner.Y and input.Position.Y <= corner.Y + size.Y then
                return
            end
        end

        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
            self._dragging = true
            self._drag_start = input.Position
            self._container_position = Container.Position

            Connections['container_input_ended'] = input.Changed:Connect(function()
                if input.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                Connections:disconnect('container_input_ended')
                self._dragging = false
            end)
        end
    end

    local function update_drag(input: any)
        local delta = input.Position - self._drag_start
        local position = UDim2.new(self._container_position.X.Scale, self._container_position.X.Offset + delta.X, self._container_position.Y.Scale, self._container_position.Y.Offset + delta.Y)

        TweenService:Create(Container, TweenInfo.new(0.2), {
            Position = position
        }):Play()
    end

    local function drag(input: InputObject, process: boolean)
        if not self._dragging then
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            update_drag(input)
        end
    end

    Connections['container_input_began'] = Container.InputBegan:Connect(on_drag)
    Connections['input_changed'] = UserInputService.InputChanged:Connect(drag)

    self:removed(function()
        self._ui = nil
        Connections:disconnect_all()
        if Library._floating_gui then
            Library._floating_gui:Destroy()
            Library._floating_gui = nil
        end
        Notify.ResetDynamic()
        Library.DestroyArrayList()
    end)

