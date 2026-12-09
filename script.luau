--[[ 
    NOWZRY PANEL - BALTAZHAR FIGHT SAFE EDITION
    Anti-Ban Automático | Auto Parry Estabilizado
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
Title.Text = "nowzry | Baltazhar Safe"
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
    -- Usando pcall para evitar que qualquer erro feche o jogo
    pcall(function()
        local player = game.Players.LocalPlayer
        local character = player.Character
        if not character or not character:FindFirstChild("HumanoidRootPart") then return end
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local enemyRoot = otherPlayer.Character.HumanoidRootPart
                local dist = (character.HumanoidRootPart.Position - enemyRoot.Position).Magnitude
                
                if dist < 15 then 
                    local rs = game:GetService("ReplicatedStorage")
                    
                    -- Escolhi apenas os dois eventos mais prováveis para evitar o crash
                    -- Prioridade: MeleeRemote (Geralmente é o de ação)
                    local remote = rs:FindFirstChild("MeleeRemote") or rs:FindFirstChild("remote")
                    if remote and remote:IsA("RemoteEvent") then
                        remote:FireServer()
                    end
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
                task.wait(0.2) -- Aumentei o tempo para 0.2s para evitar o Crash/Kick
            end
        end)
    end
end)
