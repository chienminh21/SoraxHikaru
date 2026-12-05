--@part window/toggle-key
    Connections['library_visiblity'] = UserInputService.InputBegan:Connect(function(input: InputObject, process: boolean)
        local toggleKey = GG.ToggleKey or Enum.KeyCode.Insert
        if typeof(toggleKey) == "string" then
            toggleKey = Enum.KeyCode[toggleKey] or Enum.KeyCode.Insert
        end
        if input.KeyCode ~= toggleKey then
            return
        end

        self._ui_open = not self._ui_open
        self:change_visiblity(self._ui_open)
    end)

    self._ui.Container.Handler.Minimize.MouseButton1Click:Connect(function()
        self._ui_open = not self._ui_open
        self:change_visiblity(self._ui_open)
    end)

    return self
end

