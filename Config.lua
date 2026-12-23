
local Config = {}

Config.Name = "BUNNY HUB"
Config.Game = "Blox Fruits"
Config.Version = "1.1"

Config.Theme = {
    Background = Color3.fromRGB(5, 8, 18),
    Panel = Color3.fromRGB(9, 15, 31),
    Item = Color3.fromRGB(13, 22, 43),
    Blue = Color3.fromRGB(0, 125, 255),
    Neon = Color3.fromRGB(0, 190, 255),
    White = Color3.fromRGB(245, 250, 255),
    Gray = Color3.fromRGB(155, 170, 195),
    Green = Color3.fromRGB(50, 230, 110)
}

Config.Settings = {
    NoServerHop = true,
    Notifications = true,
    ShowFPS = true,
    ShowPing = true,
    Animations = true
}

Config.Categories = {
    "Home",
    "Farm",
    "Sea",
    "Race",
    "Islands",
    "Quests/Items",
    "Fruit/Raid",
    "Fishing",
    "Player Hunting",
    "Teleport",
    "Visual",
    "Shop",
    "Misc",
    "Status",
    "Discord",
    "Webhook"
}

return Config
