-- 9ine Script Hub
-- Made for universal executors

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

-- Notify
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "9ine Script Hub ✔",
        Text = "Loaded successfully",
        Duration = 3
    })
end)

-- Simple Fly
local function Fly()
    local UIS = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")

    local flying = true
    local speed = 50

    local bv = Instance.new("BodyVelocity")
    bv.Velocity = Vector3.new(0,0,0)
    bv.MaxForce = Vector3.new(9e9,9e9,9e9)
    bv.Parent = Player.Character.HumanoidRootPart

    RunService.RenderStepped:Connect(function()
        if not flying then return end
        local cam = workspace.CurrentCamera
        bv.Velocity = cam.CFrame.LookVector * speed
    end)

    UIS.InputBegan:Connect(function(i)
        if i.KeyCode == Enum.KeyCode.X then
            flying = false
            bv:Destroy()
        end
    end)
end

-- Auto run
Fly()
