--[[ 
    NOWZRY PANEL - BALTAZHAR FIGHT FINAL
    Simulação de Input (Deflect/Parry)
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
local CloseBtn = Instance.new("TextButton")

ScreenGui.Name = "NowzrySafe"
ScreenGui.Parent = game:GetService("CoreGui")

MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 200, 0, 120)
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "nowzry | Baltazhar Deflect"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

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
ParryBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
ParryBtn.Size = UDim2.new(0.8, 0, 0, 40)
ParryBtn.Text = "Auto Parry: OFF"
ParryBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ParryBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)

local AutoParryEnabled = false
local VIM = game:GetService("VirtualInputManager") -- Serviço para simular cliques

local function ExecuteParry()
    pcall(function()
        local player = game.Players.LocalPlayer
        local character = player.Character
        if not character or not character:FindFirstChild("HumanoidRootPart") then return end
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local enemyRoot = otherPlayer.Character.HumanoidRootPart
                local dist = (character.HumanoidRootPart.Position - enemyRoot.Position).Magnitude
                
                -- Se o inimigo estiver perto o suficiente para atacar
                if dist < 12 then 
                    -- SIMULA O CLIQUE DO BOTÃO DIREITO DO MOUSE (Deflect)
                    VIM:SendMouseButtonEvent(0, 0, 2, true, game, 0) -- Pressiona Botão 2 (Direito)
                    task.wait(0.05)
                    VIM:SendMouseButtonEvent(0, 0, 2, false, game, 0) -- Solta Botão 2
                    
                    -- Para evitar crash por spam, paramos a verificação de outros players neste frame
                    break 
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
                task.wait(0.2) -- Tempo seguro para evitar crash e detecção
            end
        end)
    end
end)
