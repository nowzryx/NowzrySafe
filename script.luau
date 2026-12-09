--[[ 
    NOWZRY PANEL - BALTAZHAR FINAL EDITION (V2)
    Anti-Ban Automático | Auto Parry via BlockResult
]]

-- [ANTI-BAN AUTOMÁTICO]
pcall(function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("LocalScript") and (v.Name:find("AntiCheat") or v.Name:find("Detection")) then
            v.Disabled = true
        end
    end
end)

-- INTERFACE
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ParryBtn = Instance.new("TextButton")

ScreenGui.Name = "NowzrySafe"
ScreenGui.Parent = game:GetService("CoreGui")

MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 200, 0, 120)
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "nowzry | Baltazhar"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

ParryBtn.Parent = MainFrame
ParryBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
ParryBtn.Size = UDim2.new(0.8, 0, 0, 40)
ParryBtn.Text = "Auto Parry: OFF"
ParryBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ParryBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)

local AutoParryEnabled = false

local function ExecuteParry()
    pcall(function()
        local player = game.Players.LocalPlayer
        local character = player.Character
        if not character then return end
        
        -- Busca a bola no workspace por nome parcial
        local ball = nil
        for _, v in pairs(workspace:GetChildren()) do
            if v.Name:lower():find("ball") or v.Name:lower():find("sphere") then
                ball = v
                break
            end
        end
        
        ```lua
if ball and AutoParryEnabled then
local dist = (character.HumanoidRootPart.Position - ball.Position).Magnitude
if dist < 25 then
-- Tenta disparar o BlockResult que foi identificado no diagnóstico
local remote = game:GetService("ReplicatedStorage"):FindFirstChild("BlockResult")
if remote then
remote:FireServer()
end
end
end
end)
end

ParryBtn.MouseButton1Click:Connect(function()
AutoParryEnabled = not AutoParryEnabled
ParryBtn.Text = AutoParryEnabled and "Auto Parry: ON" or "Auto Parry: OFF"
ParryBtn.BackgroundColor3 = AutoParryEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(60,60,60)

if AutoParryEnabled then
task.spawn(function()
while AutoParryEnabled do
ExecuteParry()
task.wait(0.05)
end
end)
end
end)
``````lua
if ball and AutoParryEnabled then
local dist = (character.HumanoidRootPart.Position - ball.Position).Magnitude
if dist < 25 then
-- Tenta disparar o BlockResult que foi identificado no diagnóstico
local remote = game:GetService("ReplicatedStorage"):FindFirstChild("BlockResult")
if remote then
remote:FireServer()
end
end
end
end)
end

ParryBtn.MouseButton1Click:Connect(function()
AutoParryEnabled = not AutoParryEnabled
ParryBtn.Text = AutoParryEnabled and "Auto Parry: ON" or "Auto Parry: OFF"
ParryBtn.BackgroundColor3 = AutoParryEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(60,60,60)

if AutoParryEnabled then
task.spawn(function()
while AutoParryEnabled do
ExecuteParry()
task.wait(0.05)
end
end)
end
end)
``````lua
if ball and AutoParryEnabled then
local dist = (character.HumanoidRootPart.Position - ball.Position).Magnitude
if dist < 25 then
-- Tenta disparar o BlockResult que foi identificado no diagnóstico
local remote = game:GetService("ReplicatedStorage"):FindFirstChild("BlockResult")
if remote then
remote:FireServer()
end
end
end
end)
end

ParryBtn.MouseButton1Click:Connect(function()
AutoParryEnabled = not AutoParryEnabled
ParryBtn.Text = AutoParryEnabled and "Auto Parry: ON" or "Auto Parry: OFF"
ParryBtn.BackgroundColor3 = AutoParryEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(60,60,60)

if AutoParryEnabled then
task.spawn(function()
while AutoParryEnabled do
ExecuteParry()
task.wait(0.05)
end
end)
end
end)
