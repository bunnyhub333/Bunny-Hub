
local UI = {}

local TweenService = game:GetService("TweenService")

function UI.Create(config, pages)
    local theme = config.Theme

    local gui = Instance.new("ScreenGui")
    gui.Name = "BunnyHub"
    gui.ResetOnSpawn = false
    gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

    local main = Instance.new("Frame")
    main.Size = UDim2.fromOffset(900, 570)
    main.Position = UDim2.new(0.5, -450, 0.5, -285)
    main.BackgroundColor3 = theme.Background
    main.BorderSizePixel = 0
    main.Parent = gui

    Instance.new("UICorner", main).CornerRadius =
        UDim.new(0, 15)

    local outline = Instance.new("UIStroke")
    outline.Color = theme.Blue
    outline.Thickness = 2
    outline.Parent = main

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 65)
    header.BackgroundColor3 = theme.Panel
    header.BorderSizePixel = 0
    header.Parent = main

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -100, 1, 0)
    title.Position = UDim2.fromOffset(18, 0)
    title.BackgroundTransparency = 1
    title.Text = "🐰  " .. config.Name
    title.TextColor3 = theme.White
    title.Font = Enum.Font.GothamBold
    title.TextSize = 22
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = header

    local sidebar = Instance.new("ScrollingFrame")
    sidebar.Position = UDim2.fromOffset(8, 73)
    sidebar.Size = UDim2.new(0, 205, 1, -81)
    sidebar.BackgroundColor3 = theme.Panel
    sidebar.BorderSizePixel = 0
    sidebar.ScrollBarThickness = 3
    sidebar.Parent = main

    local sideLayout = Instance.new("UIListLayout")
    sideLayout.Padding = UDim.new(0, 6)
    sideLayout.Parent = sidebar

    local content = Instance.new("ScrollingFrame")
    content.Position = UDim2.fromOffset(220, 73)
    content.Size = UDim2.new(1, -228, 1, -81)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 3
    content.Parent = main

    local contentLayout = Instance.new("UIListLayout")
    contentLayout.Padding = UDim.new(0, 8)
    contentLayout.Parent = content

    local function clear()
        for _, child in ipairs(content:GetChildren()) do
            if child:IsA("GuiObject")
                and child ~= contentLayout then
                child:Destroy()
            end
        end
    end

    local function openPage(name)
        clear()

        local heading = Instance.new("TextLabel")
        heading.Size = UDim2.new(1, -10, 0, 42)
        heading.BackgroundTransparency = 1
        heading.Text = name
        heading.TextColor3 = theme.White
        heading.Font = Enum.Font.GothamBold
        heading.TextSize = 22
        heading.TextXAlignment = Enum.TextXAlignment.Left
        heading.Parent = content

        for _, feature in ipairs(pages[name] or {}) do
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, -10, 0, 62)
            card.BackgroundColor3 = theme.Item
            card.BorderSizePixel = 0
            card.Parent = content

            Instance.new("UICorner", card).CornerRadius =
                UDim.new(0, 9)

            local label = Instance.new("TextLabel")
            label.Position = UDim2.fromOffset(12, 5)
            label.Size = UDim2.new(1, -20, 0, 25)
            label.BackgroundTransparency = 1
            label.Text = feature[1]
            label.TextColor3 = theme.White
            label.Font = Enum.Font.GothamBold
            label.TextSize = 14
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Parent = card

            local description = Instance.new("TextLabel")
            description.Position = UDim2.fromOffset(12, 31)
            description.Size = UDim2.new(1, -20, 0, 20)
            description.BackgroundTransparency = 1
            description.Text = feature[2]
            description.TextColor3 = theme.Gray
            description.Font = Enum.Font.Gotham
            description.TextSize = 11
            description.TextXAlignment = Enum.TextXAlignment.Left
            description.Parent = card
        end

        content.CanvasSize = UDim2.new(
            0, 0, 0,
            contentLayout.AbsoluteContentSize.Y + 15
        )
    end

    for _, name in ipairs(config.Categories) do
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -10, 0, 38)
        button.BackgroundColor3 = theme.Item
        button.Text = "   " .. name
        button.TextColor3 = theme.White
        button.TextSize = 13
        button.Font = Enum.Font.GothamMedium
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.Parent = sidebar

        Instance.new("UICorner", button).CornerRadius =
            UDim.new(0, 8)

        button.Activated:Connect(function()
            local pageName = name == "Quests/Items"
                and "Quests"
                or name == "Fruit/Raid"
                and "FruitRaid"
                or name == "Player Hunting"
                and "PlayerHunting"
                or name

            openPage(pageName)

            for _, item in ipairs(sidebar:GetChildren()) do
                if item:IsA("TextButton") then
                    item.BackgroundColor3 = theme.Item
                end
            end

            button.BackgroundColor3 = theme.Blue
        end)
    end

    openPage("Home")

    return gui
end

return UI
