-- Asterium | BloxStrike UI
local base = "https://raw.githubusercontent.com/cupakabrik/asteroid/main/"

local Gui = loadstring(game:HttpGet(base .. "ui/gui.luau"))()
local Window = Gui.newWindow({ Name = "Asterium" })

local Tabs = {
    Combat = Window:Tab("Combat"),
    Movement = Window:Tab("Movement"),
    Visuals = Window:Tab("Visuals"),
    Inventory = Window:Tab("Inventory"),
    Misc = Window:Tab("Misc"),
    Settings = Window:Tab("Settings"),
}

local function loadTab(name, obj)
    pcall(function()
        local src = game:HttpGet(base .. "tabs/" .. name .. ".luau")
        local fn = loadstring(src)
        if fn then fn(obj) end
    end)
end

loadTab("combat", Tabs.Combat)
loadTab("movement", Tabs.Movement)
loadTab("visuals", Tabs.Visuals)
loadTab("inventory", Tabs.Inventory)
loadTab("misc", Tabs.Misc)
loadTab("settings", Tabs.Settings)

Window:SelectFirst()
