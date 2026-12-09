--[[ 
    NOWZRY PANEL - BALTAZHAR SOULS-EDITION
    Detecção de Ataque + Simulação de Deflect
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
local ParryBtn = Instance.new("TextButton")
local FlyBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
ScreenGui.Name = "NowzrySafe"
ScreenGui.Parent = game:GetService("CoreGui")

MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 200, 0, 160)
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "nowzry | Baltazhar Souls"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

CloseBtn.Parent = MainFrame
CloseBtn.Position = UDim2.new(0.85, 0, 0, 5)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseBtn.Parent = MainFrame
CloseBtn.Position = UDim2.new(0.85, 0, 0, 5)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
ParryBtn.Parent = MainFrame
ParryBtn.Position = UDim2.new(0.1, 0, 0.35, 0)
ParryBtn.Size = UDim2.new(0.8, 0, 0, 35)
ParryBtn.Text = "Auto Parry: OFF"
ParryBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ParryBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)

FlyBtn.Parent = MainFrame
FlyBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
FlyBtn.Size = UDim2.new(0.8, 0, 0, 35)
FlyBtn.Text = "Fly: OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
local AutoParryEnabled = false
local VIM = game:GetService("VirtualInputManager")

local function ExecuteParry()
    pcall(function()
        local player = game.Players.LocalPlayer
        local character = player.Character
        if not character or not character:FindFirstChild("HumanoidRootPart") then return end
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local enemyChar = otherPlayer.Character
                local enemyRoot = enemyChar.HumanoidRootPart
                local dist = (character.HumanoidRootPart.Position - enemyRoot.Position).Magnitude
                
                -- Se o inimigo estiver perto e tiver alguma animação de ataque ativa
                if dist < 15 then 
                    local humanoid = enemyChar:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        -- Verifica se o inimigo está executando qualquer animação (indicador de ataque)
                        local animator = humanoid:FindFirstChildOfClass("Animator")
                        if animator and #animator:GetPlayingAnimationTracks() > 0 then
                            -- Dispara o Deflect (Botão Direito)
                            VIM:SendMouseButtonEvent(0, 0, 2, true, game, 0)
                            task.wait(0.03)
                            VIM:SendMouseButtonEvent(0, 0, 2, false, game, 0)
                            break 
                        end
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
                task.wait(0.1) -- Timing mais rápido para reagir ao ataque
            end
        end)
    end
local FlyEnabled = false
local FlySpeed = 50

FlyBtn.MouseButton1Click:Connect(function()
    FlyEnabled = not FlyEnabled
    FlyBtn.Text = FlyEnabled and "Fly: ON" or "Fly: OFF"
    FlyBtn.BackgroundColor3 = FlyEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(60,60,60)
    
    if FlyEnabled then
        local player = game.Players.LocalPlayer
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        
        local root = char.HumanoidRootPart
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = root
        
        task.spawn(function()
            while FlyEnabled and bv.Parent do
                local cam = workspace.CurrentCamera.CFrame
                local moveDir = Vector3.new(0,0,0)
                
                -- Simples controle de direção baseado na câmera
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                    moveDir = moveDir + cam.LookVector
                end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                    moveDir = moveDir - cam.LookVector
                end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
                    moveDir = moveDir - cam.RightVector
                end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
                    moveDir = moveDir + cam.RightVector
                end
                
                bv.Velocity = moveDir.Unit * FlySpeed
                if moveDir.Magnitude == 0 then bv.Velocity = Vector3.new(0,0,0) end
                task.wait()
            end
            bv:Destroy()
        end)
    end
end)
