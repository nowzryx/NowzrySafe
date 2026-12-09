--[[ 
    NOWZRY PANEL - ULTRA REDESIGN
    Fix: Botões Invisíveis | Estética: Dark Neon
]]

local UserInputService = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

-- INTERFACE
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NowzryUltra"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (CoreGui or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"))

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -110)
MainFrame.Size = UDim2.new(0, 300, 0, 220)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.BorderSizePixel = 0

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Borda Neon (Stroke)
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(130, 0, 255) -- Roxo Neon
UIStroke.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BorderSizePixel = 0

local TCorner = Instance.new("UICorner")
TCorner.CornerRadius = UDim.new(0, 15)
TCorner.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.Size = UDim2.new(0, 200, 1, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "NOWZRY | ULTRA EDITION"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.Position = UDim2.new(1, -35, 0, 10)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
CloseBtn.Font = Enum.Font.GothamBold
local CCorner = Instance.new("UICorner")
CCorner.CornerRadius = UDim.new(0, 5)
CCorner.Parent = CloseBtn
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Container de Botões (Sem UIListLayout para evitar bugs de posição)
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = MainFrame
ButtonContainer.Position = UDim2.new(0, 0, 0, 55)
ButtonContainer.Size = UDim2.new(1, 0, 0, 150)
ButtonContainer.BackgroundTransparency = 1

local function CreateBtn(text, posY)
    local b = Instance.new("TextButton")
    b.Parent = ButtonContainer
    b.Position = UDim2.new(0.1, 0, 0, posY)
    b.Size = UDim2.new(0.8, 0, 0, 45)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(200, 200, 200)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 14
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    
    local s = Instance.new("UIStroke")
    s.Thickness = 1
    s.Color = Color3.fromRGB(60, 60, 80)
    s.Parent = b
    
    return b
end

local ParryBtn = CreateBtn("Auto Parry: OFF", 10)
local FlyBtn = CreateBtn("Fly: OFF", 65)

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
                
                local directionToPlayer = (root.Position - enemyRoot.Position).Unit
                local lookDir = enemyRoot.CFrame.LookVector
                local dot = directionToPlayer:Dot(lookDir)
                
                -- Aumentado o range para 20 e ajustado o dot para ser mais responsivo
                if dist < 20 and dot > 0.4 then
                    -- Simula clique rápido e preciso
                    VIM:SendMouseButtonEvent(0, 0, 2, true, game, 0)
                    task.wait(0.01)
                    VIM:SendMouseButtonEvent(0, 0, 2, false, game, 0)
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

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
        ToggleFly()
    end
end)
