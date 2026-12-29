-- Combat
return function(Tab)
    Tab:Section("Attack Aura")
    Tab:Toggle({ Name = "Attack Aura", CurrentValue = false, Callback = function(v) print("Attack Aura", v) end })
    Tab:Toggle({ Name = "Auto Click", CurrentValue = false, Callback = function(v) print("Auto Click", v) end })
    Tab:Toggle({ Name = "No Delay", CurrentValue = false, Callback = function(v) print("No Delay", v) end })

    Tab:Section("Aimbot")
    Tab:Toggle({ Name = "Aimbot", CurrentValue = false, Callback = function(v) print("Aimbot", v) end })
    Tab:Toggle({ Name = "Silent Aim", CurrentValue = false, Callback = function(v) print("Silent Aim", v) end })
    Tab:Toggle({ Name = "Hitbox Expander", CurrentValue = false, Callback = function(v) print("Hitbox", v) end })

    Tab:Section("Target")
    Tab:Toggle({ Name = "Players", CurrentValue = true, Callback = function(v) print("Players", v) end })
    Tab:Toggle({ Name = "NPCs", CurrentValue = false, Callback = function(v) print("NPCs", v) end })
end
