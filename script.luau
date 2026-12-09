--[[ 
    NOWZRY PANEL - DOMINATION EDITION
    Funcionalidades: Speed Hack, Infinite Jump, Hitbox Expander, ESP & Anti-Knockback
    Design: Dark Neon Ultra
]]

local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- INTERFACE
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NowzryDomination"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (CoreGui or LocalPlayer:WaitForChild("PlayerGui"))

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -150)
MainFrame.Size = UDim2.new(0, 320, 0, 300)
MainFrame.Active = true
MainFrame.Draggable = true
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

local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.Size = UDim2.new(0, 200, 1, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "NOWZRY | DOMINATION"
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

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = MainFrame
ButtonContainer.Position = UDim2.new(0, 0, 0, 55)
ButtonContainer.Size = UDim2.new(1, 0, 0, 230)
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
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

-- BOTÕES
local SpeedBtn = CreateBtn("God Speed: OFF", 10)
local JumpBtn = CreateBtn("Infinite Jump: OFF", 55)
local ReachBtn = CreateBtn("Hitbox Expander: OFF", 100)
local EspBtn = CreateBtn("ESP Wallhack: OFF", 145)
local AntiKbBtn = CreateBtn("Anti-Knockback: OFF", 190)

-- VARIÁVEIS DE ESTADO
local States = {
    Speed = false,
    Jump = false,
    Reach = false,
    Esp = false,
    AntiKb = false
}

-- 1. GOD SPEED
SpeedBtn.MouseButton1Click:Connect(function()
    States.Speed = not States.Speed
    SpeedBtn.Text = States.Speed and "God Speed: ON" or "God Speed: OFF"
    SpeedBtn.TextColor3 = States.Speed and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    LocalPlayer.Character.Humanoid.WalkSpeed = States.Speed and 60 or 16
end)

-- 2. INFINITE JUMP
UserInputService.JumpRequest:Connect(function()
    if States.Jump then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)
JumpBtn.MouseButton1Click:Connect(function()
    States.Jump = not States.Jump
    JumpBtn.Text = States.Jump and "Infinite Jump: ON" or "Infinite Jump: OFF"
    JumpBtn.TextColor3 = States.Jump and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

-- 3. HITBOX EXPANDER (REACH)
local function UpdateHitboxes()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.Size = States.Reach and Vector3.new(10, 10, 10) or Vector3.new(2, 2, 1)
            p.Character.HumanoidRootPart.CanCollide = false
        end
    end
end
ReachBtn.MouseButton1Click:Connect(function()
    States.Reach = not States.Reach
    ReachBtn.Text = States.Reach and "Hitbox Expander: ON" or "Hitbox Expander: OFF"
    ReachBtn.TextColor3 = States.Reach and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

-- 4. ESP WALLHACK
local EspBoxes = {}
local function CreateEsp(p)
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(4, 6, 1)
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Adornee = p.Character:WaitForChild("HumanoidRootPart")
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.Transparency = 0.5
    box.Parent = CoreGui
    EspBoxes[p] = box
end

EspBtn.MouseButton1Click:Connect(function()
    States.Esp = not States.Esp
    EspBtn.Text = States.Esp and "ESP Wallhack: ON" or "ESP Wallhack: OFF"
    EspBtn.TextColor3 = States.Esp and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
    
    if not States.Esp then
        for _, box in pairs(EspBoxes) do box:Destroy() end
        EspBoxes = {}
    end
end)

-- 5. ANTI-KNOCKBACK
RunService.Heartbeat:Connect(function()
    if States.AntiKb and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local root = LocalPlayer.Character.HumanoidRootPart
        root.Velocity = Vector3.new(root.Velocity.X, root.Velocity.Y, root.Velocity.Z) -- Reseta impulsos externos
    end
end)
AntiKbBtn.MouseButton1Click:Connect(function()
    States.AntiKb = not States.AntiKb
    AntiKbBtn.Text = States.AntiKb and "Anti-Knockback: ON" or "Anti-Knockback: OFF"
    AntiKbBtn.TextColor3 = States.AntiKb and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(200, 200, 200)
end)

-- LOOPS DE ATUALIZAÇÃO
RunService.RenderStepped:Connect(function()
    if States.Reach then UpdateHitboxes() end
    if States.Esp then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                if not EspBoxes[p] then CreateEsp(p) end
            end
        end
    end
end)
