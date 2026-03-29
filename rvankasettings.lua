local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local walkflinging = false
local walkflingMultiplier = 10000

-- Создаем GUI (увеличил высоту окна до 200)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WalkFlingGUI"
ScreenGui.ResetOnSpawn = false -- Чтобы GUI не пропадало при респавне
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 250, 0, 200) -- Увеличил высоту
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -100) -- Подвинул вниз
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "WalkFling GUI"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = TitleBar

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 14
MinimizeButton.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 14
CloseButton.Parent = TitleBar

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ContentFrame.BorderSizePixel = 0
ContentFrame.ClipsDescendants = true
ContentFrame.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 200, 0, 40)
ToggleButton.Position = UDim2.new(0.5, -100, 0, 20)
ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
ToggleButton.BorderSizePixel = 0
ToggleButton.Text = "Enable WalkFling"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.Gotham
ToggleButton.TextSize = 14
ToggleButton.Parent = ContentFrame

local StatusIndicator = Instance.new("Frame")
StatusIndicator.Name = "StatusIndicator"
StatusIndicator.Size = UDim2.new(0, 20, 0, 20)
StatusIndicator.Position = UDim2.new(0.5, -10, 0, 70)
StatusIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
StatusIndicator.BorderSizePixel = 0
StatusIndicator.Parent = ContentFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(0, 200, 0, 20)
StatusLabel.Position = UDim2.new(0.5, -100, 0, 95)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: Disabled"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 14
StatusLabel.Parent = ContentFrame

local MultiplierLabel = Instance.new("TextLabel")
MultiplierLabel.Name = "MultiplierLabel"
MultiplierLabel.Size = UDim2.new(0, 200, 0, 20)
MultiplierLabel.Position = UDim2.new(0.5, -100, 0, 120)
MultiplierLabel.BackgroundTransparency = 1
MultiplierLabel.Text = "Multiplier: " .. walkflingMultiplier
MultiplierLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiplierLabel.Font = Enum.Font.Gotham
MultiplierLabel.TextSize = 14
MultiplierLabel.Parent = ContentFrame

local MultiplierBox = Instance.new("TextBox")
MultiplierBox.Name = "MultiplierBox"
MultiplierBox.Size = UDim2.new(0, 100, 0, 25)
MultiplierBox.Position = UDim2.new(0.5, -50, 0, 150) -- Подвинул вниз
MultiplierBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
MultiplierBox.BorderSizePixel = 0
MultiplierBox.Text = tostring(walkflingMultiplier)
MultiplierBox.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiplierBox.Font = Enum.Font.Gotham
MultiplierBox.TextSize = 14
MultiplierBox.Parent = ContentFrame

-- Функция для перетаскивания окна
local dragging
local dragInput
local dragStart
local startPos

local function updateInput(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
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

TitleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateInput(input)
    end
end)

-- Сворачивание/разворачивание окна
local minimized = false
local originalSize = MainFrame.Size

MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(ContentFrame, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play()
        TweenService:Create(MainFrame, TweenInfo.new(0.2), {Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset, 0, 30)}):Play()
    else
        TweenService:Create(ContentFrame, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 1, -30)}):Play()
        TweenService:Create(MainFrame, TweenInfo.new(0.2), {Size = originalSize}):Play()
    end
end)

-- Закрытие GUI
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Основная логика WalkFling
local function getRoot(character)
    return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
end

local function unwalkfling()
    walkflinging = false
    StatusIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    StatusLabel.Text = "Status: Disabled"
    ToggleButton.Text = "Enable WalkFling"
end

local function walkfling()
    local humanoid = player.Character and player.Character:FindFirstChildWhichIsA("Humanoid")
    if humanoid then
        humanoid.Died:Connect(unwalkfling)
    end
    
    walkflinging = true
    StatusIndicator.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
    StatusLabel.Text = "Status: Enabled"
    ToggleButton.Text = "Disable WalkFling"
    
    repeat
        RunService.Heartbeat:Wait()
        local character = player.Character
        local root = character and getRoot(character)
        local vel, movel = nil, 0.1
        
        if character and root then
            vel = root.Velocity
            root.Velocity = vel * walkflingMultiplier + Vector3.new(0, walkflingMultiplier, 0)
            RunService.RenderStepped:Wait()
            if character and root then
                root.Velocity = vel
            end
            RunService.Stepped:Wait()
            if character and root then
                root.Velocity = vel + Vector3.new(0, movel, 0)
                movel = movel * -1
            end
        end
    until not walkflinging
end

-- Кнопка включения/выключения
ToggleButton.MouseButton1Click:Connect(function()
    if walkflinging then
        unwalkfling()
    elseif player.Character then
        walkfling()
    end
end)

-- Обработка изменения множителя
MultiplierBox.FocusLost:Connect(function()
    local newMultiplier = tonumber(MultiplierBox.Text)
    if newMultiplier and newMultiplier > 0 then
        walkflingMultiplier = newMultiplier
        MultiplierLabel.Text = "Multiplier: " .. walkflingMultiplier
    else
        MultiplierBox.Text = tostring(walkflingMultiplier)
    end
end)

-- Фильтрация ввода (только числа)
MultiplierBox:GetPropertyChangedSignal("Text"):Connect(function()
    local text = MultiplierBox.Text
    if not tonumber(text) and text ~= "" then
        MultiplierBox.Text = text:gsub("[^%d]", "")
    end
end)

-- Восстановление GUI при респавне персонажа
player.CharacterAdded:Connect(function()
    if not ScreenGui.Parent then
        ScreenGui.Parent = player:WaitForChild("PlayerGui")
    end
end)