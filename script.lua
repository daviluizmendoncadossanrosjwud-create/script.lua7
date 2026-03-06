-- Serviços necessários
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- Remove a GUI anterior se já existir (para evitar duplicatas ao executar de novo)
if CoreGui:FindFirstChild("LuckHubGui") then
    CoreGui.LuckHubGui:Destroy()
end

-- Variável para salvar a posição
local savedPosition = nil

-- Criando a Interface Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LuckHubGui"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- Preto/Cinza escuro
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -125)
MainFrame.Size = UDim2.new(0, 200, 0, 250)
MainFrame.ClipsDescendants = true
MainFrame.BorderSizePixel = 0

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Barra Superior (Para mover a UI)
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BorderSizePixel = 0

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 10)
TopBarCorner.Parent = TopBar

-- Consertar o canto inferior da TopBar para colar com o resto do frame
local TopBarFix = Instance.new("Frame")
TopBarFix.Parent = TopBar
TopBarFix.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TopBarFix.Position = UDim2.new(0, 0, 0.5, 0)
TopBarFix.Size = UDim2.new(1, 0, 0.5, 0)
TopBarFix.BorderSizePixel = 0

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "luck hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Botão de Minimizar (Seta)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = TopBar
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Position = UDim2.new(1, -35, 0, 0)
ToggleBtn.Size = UDim2.new(0, 35, 1, 0)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "▼"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 16

-- Área de Conteúdo e Scroll
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = MainFrame
ScrollFrame.Active = true
ScrollFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0, 0, 0, 35)
ScrollFrame.Size = UDim2.new(1, 0, 1, -35)
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 260) -- Tamanho do scroll

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local UIPadding = Instance.new("UIPadding")
UIPadding.Parent = ScrollFrame
UIPadding.PaddingTop = UDim.new(0, 10)

-- Função para criar botões
local function CreateButton(text)
    local btn = Instance.new("TextButton")
    btn.Parent = ScrollFrame
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.AutoButtonColor = true
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    return btn
end

-- Criando os 5 botões
local btnSalvar = CreateButton("salvar posição")
local btnTp = CreateButton("tp")
local btnTp10 = CreateButton("tp 10")
local btnTpCima = CreateButton("tp pra cima")
local btnTpBaixo = CreateButton("tp pra baixo")

-- Funções dos Botões de Teleporte
local function getHRP()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        return player.Character.HumanoidRootPart
    end
    return nil
end

btnSalvar.MouseButton1Click:Connect(function()
    local hrp = getHRP()
    if hrp then
        savedPosition = hrp.CFrame
        btnSalvar.Text = "posição salva!"
        task.wait(1)
        btnSalvar.Text = "salvar posição"
    end
end)

btnTp.MouseButton1Click:Connect(function()
    local hrp = getHRP()
    if hrp and savedPosition then
        hrp.CFrame = savedPosition
    end
end)

btnTp10.MouseButton1Click:Connect(function()
    local hrp = getHRP()
    if hrp then
        -- Teleporta 10 studs pra frente de onde o jogador está olhando
        hrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -10)
    end
end)

btnTpCima.MouseButton1Click:Connect(function()
    local hrp = getHRP()
    if hrp then
        -- Teleporta 20 studs pra cima (Vector3)
        hrp.CFrame = hrp.CFrame + Vector3.new(0, 20, 0)
    end
end)

btnTpBaixo.MouseButton1Click:Connect(function()
    local hrp = getHRP()
    if hrp then
        -- Teleporta 15 studs pra baixo (Vector3)
        hrp.CFrame = hrp.CFrame + Vector3.new(0, -15, 0)
    end
end)

-- Sistema de Minimizar/Maximizar com Animação
local isMinimized = false
local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

ToggleBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    
    if isMinimized then
        -- Animação subindo (fica só a barra superior de 35 pixels)
        ToggleBtn.Text = "<"
        local tween = TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 200, 0, 35)})
        tween:Play()
    else
        -- Animação descendo (volta pro tamanho original de 250 pixels)
        ToggleBtn.Text = "▼"
        local tween = TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 200, 0, 250)})
        tween:Play()
    end
end)

-- Sistema de Arrastar a Interface (Movível)
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)
