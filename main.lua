--========================================
-- BUNNY HUB | BLOX FRUITS
-- Version 1.1
--========================================

local Players = game:GetService("Players")

local Player = Players.LocalPlayer

local Root = script.Parent
local Modules = Root:WaitForChild("Modules")

local Config = require(Root:WaitForChild("Config"))
local Pages = require(Modules:WaitForChild("Pages"))
local UI = require(Modules:WaitForChild("UI"))

-- Prevent duplicate interface
local PlayerGui = Player:WaitForChild("PlayerGui")

local Existing = PlayerGui:FindFirstChild("BunnyHub")

if Existing then
    Existing:Destroy()
end

-- Load interface
local Success, Result = pcall(function()
    return UI.Create(Config, Pages)
end)

if Success then
    print("🐰 Bunny Hub loaded successfully!")
    print("Version: " .. Config.Version)
else
    warn("Bunny Hub loading error: " .. tostring(Result))
end
