--!strict

-- Union Scripts - Roblox Exploit Script para [FPS] One Tap

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- UI Variables
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UnionScriptsGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 250, 0, 200)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -100)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40) -- Azul Escuro
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(10, 10, 20) -- Detalhe Preto/Azul mais escuro
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Union Scripts"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- Texto Branco
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 18
CloseButton.Parent = TitleBar

local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Size = UDim2.new(0, 100, 0, 35)
OpenButton.Position = UDim2.new(0, 10, 0, 10)
OpenButton.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
OpenButton.BorderSizePixel = 0
OpenButton.Text = "Abrir Painel"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.Font = Enum.Font.SourceSansBold
OpenButton.TextSize = 16
OpenButton.Visible = true
OpenButton.Parent = ScreenGui

-- Features Toggles
local AimbotEnabled = false
local ESPEnabled = false

local AimbotToggle = Instance.new("TextButton")
AimbotToggle.Name = "AimbotToggle"
AimbotToggle.Size = UDim2.new(1, -20, 0, 40)
AimbotToggle.Position = UDim2.new(0, 10, 0, 50)
AimbotToggle.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
AimbotToggle.BorderSizePixel = 0
AimbotToggle.Text = "Aimbot: OFF"
AimbotToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AimbotToggle.Font = Enum.Font.SourceSansBold
AimbotToggle.TextSize = 16
AimbotToggle.Parent = MainFrame

local ESPToggle = Instance.new("TextButton")
ESPToggle.Name = "ESPToggle"
ESPToggle.Size = UDim2.new(1, -20, 0, 40)
ESPToggle.Position = UDim2.new(0, 10, 0, 100)
ESPToggle.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
ESPToggle.BorderSizePixel = 0
ESPToggle.Text = "ESP: OFF"
ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPToggle.Font = Enum.Font.SourceSansBold
ESPToggle.TextSize = 16
ESPToggle.Parent = MainFrame

-- Animations
local function animateUI(frame, targetSize, targetPos, visible)
    if visible then frame.Visible = true end
    local tween = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = targetSize,
        Position = targetPos
    })
    tween:Play()
    if not visible then
        tween.Completed:Connect(function() frame.Visible = false end)
    end
end

CloseButton.MouseButton1Click:Connect(function()
    animateUI(MainFrame, UDim2.new(0, 0, 0, 0), UDim2.new(0.5, 0, 0.5, 0), false)
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    OpenButton.Visible = false
    animateUI(MainFrame, UDim2.new(0, 250, 0, 200), UDim2.new(0.5, -125, 0.5, -100), true)
end)

AimbotToggle.MouseButton1Click:Connect(function()
    AimbotEnabled = not AimbotEnabled
    AimbotToggle.Text = "Aimbot: " .. (AimbotEnabled and "ON" or "OFF")
    AimbotToggle.BackgroundColor3 = AimbotEnabled and Color3.fromRGB(40, 80, 40) or Color3.fromRGB(30, 30, 50)
end)

ESPToggle.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    ESPToggle.Text = "ESP: " .. (ESPEnabled and "ON" or "OFF")
    ESPToggle.BackgroundColor3 = ESPEnabled and Color3.fromRGB(40, 80, 40) or Color3.fromRGB(30, 30, 50)
end)

-- Aimbot Logic
local function getClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    local camera = workspace.CurrentCamera

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local head = player.Character:FindFirstChild("Head")
            if head then
                local pos, onScreen = camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local distance = (Vector2.new(pos.X, pos.Y) - Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)).Magnitude
                    if distance < shortestDistance then
                        closestPlayer = player
                        shortestDistance = distance
                    end
                end
            end
        end
    end
    return closestPlayer
end

-- ESP Logic
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "UnionESP"
ESPFolder.Parent = ScreenGui

local function updateESP()
    ESPFolder:ClearAllChildren()
    if not ESPEnabled then return end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local hrp = player.Character.HumanoidRootPart
            local camera = workspace.CurrentCamera
            local pos, onScreen = camera:WorldToViewportPoint(hrp.Position)

            if onScreen then
                local distance = (camera.CFrame.Position - hrp.Position).Magnitude
                
                -- Cálculo do tamanho do retângulo baseado na distância
                local scale = 1 / (pos.Z * math.tan(math.rad(camera.FieldOfView * 0.5)) * 2) * 1000
                local width, height = scale * 1.5, scale * 2.5
                
                -- Criar o retângulo (Box)
                local box = Instance.new("Frame")
                box.Name = player.Name .. "_ESP"
                box.Size = UDim2.new(0, width, 0, height)
                box.Position = UDim2.new(0, pos.X - width / 2, 0, pos.Y - height / 2)
                box.BackgroundTransparency = 1 -- Fundo transparente
                box.BorderSizePixel = 0
                box.Parent = ESPFolder

                -- Bordas do retângulo (usando frames finos para melhor visual)
                local function createLine(pos, size)
                    local line = Instance.new("Frame")
                    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Branco
                    line.BorderSizePixel = 0
                    line.Position = pos
                    line.Size = size
                    line.Parent = box
                end

                local thickness = 2
                createLine(UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, thickness)) -- Topo
                createLine(UDim2.new(0, 0, 1, -thickness), UDim2.new(1, 0, 0, thickness)) -- Baixo
                createLine(UDim2.new(0, 0, 0, 0), UDim2.new(0, thickness, 1, 0)) -- Esquerda
                createLine(UDim2.new(1, -thickness, 0, 0), UDim2.new(0, thickness, 1, 0)) -- Direita

                -- Nome e Distância
                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(1, 0, 0, 20)
                nameLabel.Position = UDim2.new(0, 0, 0, -25)
                nameLabel.BackgroundTransparency = 1
                nameLabel.Text = player.Name .. " [" .. math.floor(distance) .. "m]"
                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameLabel.Font = Enum.Font.SourceSansBold
                nameLabel.TextSize = 14
                nameLabel.TextStrokeTransparency = 0 -- Borda preta no texto para ler melhor
                nameLabel.Parent = box
            end
        end
    end
end

-- Main Loop
RunService.RenderStepped:Connect(function()
    if AimbotEnabled then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, target.Character.Head.Position)
        end
    end
    updateESP()
end)

print("Union Scripts Carregado com Sucesso!")
