--[[ 
    NOWZRY PANEL - FINAL FIX
    Sintaxe Corrigida | Fly (Tecla F) | Auto Parry
]]

-- [ANTI-BAN AUTOMÁTICO]
pcall(function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("LocalScript") and (v.Name:find("AntiCheat") or v.Name:find("Detection")) then
            v.Disabled = true
        end
    end
end)

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

-- INTERFACE
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NowzryUltra"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"))

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -110)
MainFrame.Size = UDim2.new(0, 300, 0, 220)
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
TitleBar.Size = UDim2.new(1, 0, 0, 45)
local TCorner = Instance.new("UICorner")
TCorner.CornerRadius = UDim.new(0, 12)
TCorner.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.Size = UDim2.new(0, 200, 1, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "NOWZRY | BYPASS EDITION"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.Position = UDim2.new(0.88, 0, 0.2, 0)
CloseBtn.Size = UDim2.new(0, 30, 0, 20)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = MainFrame
ButtonContainer.Position = UDim2.new(0, 0, 0, 55)
ButtonContainer.Size = UDim2.new(1, 0, 0, 150)
ButtonContainer.BackgroundTransparency = 1
local UIList = Instance.new("UIListLayout")
UIList.Parent = ButtonContainer
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Padding = UDim.new(0, 12)

local function CreateBtn(text)
    local b = Instance.new("TextButton")
    b.Parent = ButtonContainer
    b.Size = UDim2.new(0, 260, 0, 45)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(200, 200, 200)
    b.Font = Enum.Font.GothamSemibold
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

local ParryBtn = CreateBtn("Auto Parry: OFF")
local FlyBtn = CreateBtn("Fly: OFF")

-- LÓGICA PARRY
local AutoParryEnabled = false
local function TryParry()
    pcall(function()
        local player = game.Players.LocalPlayer
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        
        for _, enemy in pairs(game.Players:GetPlayers()) do
            if enemy ~= player and enemy.Character and enemy.Character:FindFirstChild("HumanoidRootPart") then
                local enemyRoot = enemy.Character.HumanoidRootPart
                local root = char.HumanoidRootPart
                local dist = (root.Position - enemyRoot.Position).Magnitude
                
                -- Verifica se o inimigo está perto e olhando aproximadamente para o jogador
                local directionToPlayer = (root.Position - enemyRoot.Position).Unit
                local lookDir = enemyRoot.CFrame.LookVector
                local dot = directionToPlayer:Dot(lookDir)
                
                if dist < 15 and dot > 0.5 then
                    -- Simula clique do mouse no centro da tela para garantir registro
                    VIM:SendMouseButtonEvent(500, 500, 0, true, game, 0)
                    task.wait(0.01)
                    VIM:SendMouseButtonEvent(500, 500, 0, false, game, 0)
                    
                    -- Dispara a tecla F (Parry padrão)
                    VIM:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    task.wait(0.01)
                    VIM:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                    break
                end
            end
        end
    end)
end

ParryBtn.MouseButton1Click:Connect(function()
    AutoParryEnabled = not AutoParryEnabled
    ParryBtn.Text = AutoParryEnabled and "Auto Parry: ON" or "Auto Parry: OFF"
    ParryBtn.TextColor3 = AutoParryEnabled and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    if AutoParryEnabled then
        task.spawn(function()
            while AutoParryEnabled do
                TryParry()
                task.wait(0.05)
            end
        end)
    end
end)

-- LÓGICA FLY
local FlyEnabled = false
local bv = nil

local function ToggleFly()
    FlyEnabled = not FlyEnabled
    FlyBtn.Text = FlyEnabled and "Fly: ON" or "Fly: OFF"
    FlyBtn.TextColor3 = FlyEnabled and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    
    if FlyEnabled then
        local char = game.Players.LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local root = char.HumanoidRootPart
        bv = Instance.new("BodyVelocity", root)
        bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        
        task.spawn(function()
            while FlyEnabled and bv and bv.Parent do
                local cam = workspace.CurrentCamera.CFrame
                local moveDir = Vector3.new(0,0,0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.RightVector end
                bv.Velocity = moveDir.Unit * 60
                if moveDir.Magnitude == 0 then bv.Velocity = Vector3.new(0,0,0) end
                task.wait()
            end
            if bv then bv:Destroy() end
        end)
    else
        if bv then bv:Destroy() bv = nil end
    end
end

FlyBtn.MouseButton1Click:Connect(ToggleFly)

-- ATALHO TECLA F
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
        ToggleFly()
    end
end)
