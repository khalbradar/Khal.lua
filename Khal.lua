-- Khal Hub Universal Hitbox Expander
-- Repository: KhalHub
-- Owner: Khal

local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua'))()
end)

if not success then
    warn("Rayfield Failed to Load")
    return
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Window = Rayfield:CreateWindow({
    Name = "Khal Hub",
    LoadingTitle = "Khal Hub",
    LoadingSubtitle = "by Khal",
    Theme = "Default",
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
})

local Tab1 = Window:CreateTab("Hitbox", "crosshair")
local Tab2 = Window:CreateTab("Player", "user")
local Tab3 = Window:CreateTab("Visuals", "eye")

getgenv().Khal = {
    Size = 15,
    Enabled = false,
    TeamCheck = false,
    Speed = 16
}

Tab1:CreateSlider({
    Name = "Hitbox Size",
    Range = {2, 50},
    Increment = 1,
    CurrentValue = 15,
    Callback = function(v) getgenv().Khal.Size = v end
})

Tab1:CreateToggle({
    Name = "Enable Hitbox",
    CurrentValue = false,
    Callback = function(v) 
        getgenv().Khal.Enabled = v
        if v then
            Rayfield:Notify({Title="Khal Hub", Content="Hitbox On", Duration=3})
        end
    end
})

Tab1:CreateToggle({
    Name = "Team Check",
    CurrentValue = false,
    Callback = function(v) getgenv().Khal.TeamCheck = v end
})

Tab2:CreateInput({
    Name = "WalkSpeed",
    PlaceholderText = "16",
    Callback = function(v)
        local n = tonumber(v)
        if n then getgenv().Khal.Speed = n end
    end
})

Tab2:CreateToggle({
    Name = "Loop Speed",
    CurrentValue = false,
    Callback = function(v)
        spawn(function()
            while v and task.wait(0.1) do
                pcall(function()
                    LocalPlayer.Character.Humanoid.WalkSpeed = getgenv().Khal.Speed
                end)
            end
        end)
    end
})

RunService.RenderStepped:Connect(function()
    if getgenv().Khal.Enabled then
        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local check = true
                if getgenv().Khal.TeamCheck and LocalPlayer.Team == plr.Team then
                    check = false
                end
                if check then
                    pcall(function()
                        local hrp = plr.Character.HumanoidRootPart
                        hrp.Size = Vector3.new(getgenv().Khal.Size, getgenv().Khal.Size, getgenv().Khal.Size)
                        hrp.Transparency = 0.9
                        hrp.Material = Enum.Material.Neon
                        hrp.CanCollide = false
                    end)
                end
            end
        end
    end
end)

Rayfield:Notify({
    Title = "Khal Hub",
    Content = "Successfully Loaded!",
    Duration = 5
})

