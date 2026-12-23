local Settings = {
    ServerHopping = false,
    Notifications = true,
    UIAnimations = true,
    ShowFPS = true,
    ShowPing = true
}

function Settings:Set(name, value)
    if self[name] ~= nil then
        self[name] = value
        return true
    end

    return false
end

function Settings:Get(name)
    return self[name]
end

return Settings
