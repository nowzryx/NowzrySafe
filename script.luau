--[[ 
    NOWZRY PANEL - DOMINATION FIX
    Estabilidade Máxima para Xeno Executor
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

-- Garantir que o personagem exista para funções de jogo, mas não travar a UI
task.spawn(function()
    if not LocalPlayer.Character then
        LocalPlayer.CharacterAdded:Wait()
    end
end)

-- INTERFACE COM FALLBACK DE SEGURANÇA
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Nowzry_" .. math.random(1000, 9999)
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false

local function SetParent()
    local success, err = pcall(function()
        ScreenGui.Parent = CoreGui
    end)
    if not success then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end
SetParent()

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -150)
MainFrame.Size = UDim2.new(0, 320, 0, 300)
MainFrame.Active = true

MainFrame.BorderSizePixel = 0

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(130, 0, 255)
UIStroke.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BorderSizePixel = 0

local TCorner = Instance.new("UICorner")
TCorner.CornerRadius = UDim.new(0, 15)
TCorner.Parent = TitleBar

-- Sistema de Arrastar (Drag)
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragging then update(input) end
    end
end)
local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.Size = UDim2.new(0, 200, 1, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "NOWZRY | DOMINATION FIX"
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
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = MainFrame
ButtonContainer.Position = UDim2.new(0, 0, 0, 55)
ButtonContainer.Size = UDim2.new(1, 0, 0, 280)
ButtonContainer.BackgroundTransparency = 1

local function CreateBtn(text, posY)
    local b = Instance.new("TextButton")
    b.Parent = ButtonContainer
    b.Position = UDim2.new(0.1, 0, 0, posY)
    b.Size = UDim2.new(0.8, 0, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(200, 200, 200)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end

local SpeedBtn = CreateBtn("God Speed: OFF", 10)
local JumpBtn = CreateBtn("Infinite Jump: OFF", 55)
local ReachBtn = CreateBtn("Hitbox Expander: OFF", 100)
local EspBtn = CreateBtn("ESP Skeleton: OFF", 145)
local AntiKbBtn = CreateBtn("Anti-Knockback: OFF", 190)
local FlyBtn = CreateBtn("Fly: OFF", 235)

local States = { Speed = false, Jump = false, Reach = false, Esp = false, AntiKb = false, Fly = false }

-- 1. SPEED
SpeedBtn.MouseButton1Click:Connect(function()
    States.Speed = not States.Speed
    SpeedBtn.Text = States.Speed and "God Speed: ON" or "God Speed: OFF"
    SpeedBtn.TextColor3 = States.Speed and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

task.spawn(function()
    while task.wait() do
        if States.Speed and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 60
        end
    end
end)

-- 2. INF JUMP
UserInputService.JumpRequest:Connect(function()
    if States.Jump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)
JumpBtn.MouseButton1Click:Connect(function()
    States.Jump = not States.Jump
    JumpBtn.Text = States.Jump and "Infinite Jump: ON" or "Infinite Jump: OFF"
    JumpBtn.TextColor3 = States.Jump and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

-- 3. HITBOX (REACH)
task.spawn(function()
    while task.wait(0.1) do
        if States.Reach then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    p.Character.HumanoidRootPart.Size = Vector3.new(20, 20, 20)
                    p.Character.HumanoidRootPart.Transparency = 0.7
                    p.Character.HumanoidRootPart.CanCollide = false
                end
            end
        end
    end
end)
ReachBtn.MouseButton1Click:Connect(function()
    States.Reach = not States.Reach
    ReachBtn.Text = States.Reach and "Hitbox Expander: ON" or "Hitbox Expander: OFF"
    ReachBtn.TextColor3 = States.Reach and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

-- 4. ESP
local EspObjects = {}
local function CreateEsp(p)
    if not p.Character then return end
    local highlight = Instance.new("Highlight")
    highlight.Parent = p.Character
    highlight.FillColor = Color3.fromRGB(255, 255, 255)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.8
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.Adornee = p.Character:FindFirstChild("Head")
    billboard.AlwaysOnTop = true
    billboard.Parent = p.Character
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = p.Name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.Parent = billboard
    
    EspObjects[p] = {highlight, billboard}
end

EspBtn.MouseButton1Click:Connect(function()
    States.Esp = not States.Esp
    EspBtn.Text = States.Esp and "ESP Skeleton: ON" or "ESP Skeleton: OFF"
    EspBtn.TextColor3 = States.Esp and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    if not States.Esp then
        for _, objs in pairs(EspObjects) do for _, o in pairs(objs) do o:Destroy() end end
        EspObjects = {}
    end
end)
-- 5. ANTI-KNOCKBACK
RunService.Heartbeat:Connect(function()
    if States.AntiKb and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local root = LocalPlayer.Character.HumanoidRootPart
        root.Velocity = Vector3.new(root.Velocity.X, root.Velocity.Y, root.Velocity.Z)
    end
end)
AntiKbBtn.MouseButton1Click:Connect(function()
    States.AntiKb = not States.AntiKb
    AntiKbBtn.Text = States.AntiKb and "Anti-Knockback: ON" or "Anti-Knockback: OFF"
    AntiKbBtn.TextColor3 = States.AntiKb and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

task.spawn(function()
    while task.wait(1) do
        if States.Esp then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and not EspObjects[p] then
                    CreateEsp(p)
                end
            end
        end
    end
end)

-- FLY LOGIC
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(0, 0, 0)

FlyBtn.MouseButton1Click:Connect(function()
    States.Fly = not States.Fly
    FlyBtn.Text = States.Fly and "Fly: ON" or "Fly: OFF"
    FlyBtn.TextColor3 = States.Fly and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    if not States.Fly then bv.MaxForce = Vector3.new(0, 0, 0) end
end)

RunService.Heartbeat:Connect(function()
    if States.Fly and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local root = LocalPlayer.Character.HumanoidRootPart
        bv.Parent = root
        bv.Velocity = Vector3.new(0, 0.1, 0) -- Basic hover
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        
        local cam = workspace.CurrentCamera.CFrame
        local moveDir = Vector3.new(0,0,0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.RightVector end
        bv.Velocity = moveDir * 50
    end
end)
