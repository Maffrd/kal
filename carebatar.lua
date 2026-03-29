-- Создание GUI
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Создание основного GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VehicleControlGUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Главное окно
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 450) -- Немного увеличил высоту для новых настроек
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -225)
MainFrame.BackgroundColor3 = Color3.fromRGB(61, 60, 124)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Скругление углов
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(55, 52, 90)
Title.BackgroundTransparency = 0.3
Title.Text = "Vehicle Control"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.BorderSizePixel = 0
Title.Parent = MainFrame

-- Кнопка закрытия
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 14
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Title

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 4)
CloseCorner.Parent = CloseButton

-- Кнопка сворачивания
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -70, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 14
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Parent = Title

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 4)
MinimizeCorner.Parent = MinimizeButton

-- Скроллинг фрейм для контента
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, 0, 1, -40)
ScrollFrame.Position = UDim2.new(0, 0, 0, 40)
ScrollFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
ScrollFrame.BackgroundTransparency = 0.2
ScrollFrame.BorderSizePixel = 0
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.Parent = MainFrame

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 8)
ScrollCorner.Parent = ScrollFrame

-- Функция создания секции
local function CreateSection(parent, title, yPosition, height)
    local SectionFrame = Instance.new("Frame")
    SectionFrame.Size = UDim2.new(1, -20, 0, height or 120)
    SectionFrame.Position = UDim2.new(0, 10, 0, yPosition)
    SectionFrame.BackgroundColor3 = Color3.fromRGB(55, 52, 90)
    SectionFrame.BackgroundTransparency = 0.5
    SectionFrame.BorderSizePixel = 0
    SectionFrame.Parent = parent
    
    local SectionCorner = Instance.new("UICorner")
    SectionCorner.CornerRadius = UDim.new(0, 6)
    SectionCorner.Parent = SectionFrame
    
    local SectionTitle = Instance.new("TextLabel")
    SectionTitle.Size = UDim2.new(1, -20, 0, 30)
    SectionTitle.Position = UDim2.new(0, 10, 0, 5)
    SectionTitle.BackgroundTransparency = 1
    SectionTitle.Text = title
    SectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    SectionTitle.TextSize = 16
    SectionTitle.Font = Enum.Font.GothamBold
    SectionTitle.TextXAlignment = Enum.TextXAlignment.Left
    SectionTitle.Parent = SectionFrame
    
    return SectionFrame, SectionTitle
end

-- Функция создания переключателя
local function CreateToggle(parent, text, yPosition, defaultValue, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, -20, 0, 35)
    ToggleFrame.Position = UDim2.new(0, 10, 0, yPosition)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
    ToggleFrame.BackgroundTransparency = 0.3
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = parent
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 4)
    ToggleCorner.Parent = ToggleFrame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = ToggleFrame
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 50, 0, 25)
    ToggleButton.Position = UDim2.new(1, -60, 0, 5)
    ToggleButton.BackgroundColor3 = defaultValue and Color3.fromRGB(76, 175, 80) or Color3.fromRGB(244, 67, 54)
    ToggleButton.Text = defaultValue and "ON" or "OFF"
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.TextSize = 12
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Parent = ToggleFrame
    
    local ToggleCorner2 = Instance.new("UICorner")
    ToggleCorner2.CornerRadius = UDim.new(0, 4)
    ToggleCorner2.Parent = ToggleButton
    
    local enabled = defaultValue
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        ToggleButton.BackgroundColor3 = enabled and Color3.fromRGB(76, 175, 80) or Color3.fromRGB(244, 67, 54)
        ToggleButton.Text = enabled and "ON" or "OFF"
        callback(enabled)
    end)
    
    return function() return enabled end
end

-- Функция создания слайдера
local function CreateSlider(parent, text, yPosition, minValue, maxValue, defaultValue, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(1, -20, 0, 50)
    SliderFrame.Position = UDim2.new(0, 10, 0, yPosition)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
    SliderFrame.BackgroundTransparency = 0.3
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = parent
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 4)
    SliderCorner.Parent = SliderFrame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -20, 0, 20)
    Label.Position = UDim2.new(0, 10, 0, 5)
    Label.BackgroundTransparency = 1
    Label.Text = text .. ": " .. defaultValue
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Size = UDim2.new(0, 50, 0, 20)
    ValueLabel.Position = UDim2.new(1, -60, 0, 5)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(defaultValue)
    ValueLabel.TextColor3 = Color3.fromRGB(76, 175, 80)
    ValueLabel.TextSize = 14
    ValueLabel.Font = Enum.Font.GothamBold
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Parent = SliderFrame
    
    local Slider = Instance.new("Frame")
    Slider.Size = UDim2.new(1, -20, 0, 3)
    Slider.Position = UDim2.new(0, 10, 0, 35)
    Slider.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    Slider.BorderSizePixel = 0
    Slider.Parent = SliderFrame
    
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((defaultValue - minValue) / (maxValue - minValue), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
    Fill.BorderSizePixel = 0
    Fill.Parent = Slider
    
    local SliderButton = Instance.new("TextButton")
    SliderButton.Size = UDim2.new(0, 15, 0, 15)
    SliderButton.Position = UDim2.new((defaultValue - minValue) / (maxValue - minValue), -7.5, 0, -6)
    SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderButton.Text = ""
    SliderButton.BorderSizePixel = 0
    SliderButton.Parent = Slider
    
    local SliderCorner2 = Instance.new("UICorner")
    SliderCorner2.CornerRadius = UDim.new(1, 0)
    SliderCorner2.Parent = SliderButton
    
    local value = defaultValue
    local dragging = false
    
    SliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local mousePos = input.Position.X
            local sliderPos = Slider.AbsolutePosition.X
            local sliderWidth = Slider.AbsoluteSize.X
            local newPos = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
            value = minValue + (maxValue - minValue) * newPos
            value = math.round(value * 1000) / 1000
            Fill.Size = UDim2.new(newPos, 0, 1, 0)
            SliderButton.Position = UDim2.new(newPos, -7.5, 0, -6)
            Label.Text = text .. ": " .. math.floor(value * 1000) / 1000
            ValueLabel.Text = tostring(math.floor(value * 1000) / 1000)
            callback(value)
        end
    end)
    
    return function() return value end
end

-- Функция создания кнопки с клавишей
local function CreateKeybind(parent, text, yPosition, defaultKey, callback)
    local KeybindFrame = Instance.new("Frame")
    KeybindFrame.Size = UDim2.new(1, -20, 0, 45)
    KeybindFrame.Position = UDim2.new(0, 10, 0, yPosition)
    KeybindFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
    KeybindFrame.BackgroundTransparency = 0.3
    KeybindFrame.BorderSizePixel = 0
    KeybindFrame.Parent = parent
    
    local KeybindCorner = Instance.new("UICorner")
    KeybindCorner.CornerRadius = UDim.new(0, 4)
    KeybindCorner.Parent = KeybindFrame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -20, 0, 20)
    Label.Position = UDim2.new(0, 10, 0, 5)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = KeybindFrame
    
    local KeyButton = Instance.new("TextButton")
    KeyButton.Size = UDim2.new(0, 80, 0, 25)
    KeyButton.Position = UDim2.new(1, -90, 0, 10)
    KeyButton.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
    KeyButton.Text = defaultKey.Name
    KeyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    KeyButton.TextSize = 12
    KeyButton.Font = Enum.Font.GothamBold
    KeyButton.BorderSizePixel = 0
    KeyButton.Parent = KeybindFrame
    
    local KeyCorner = Instance.new("UICorner")
    KeyCorner.CornerRadius = UDim.new(0, 4)
    KeyCorner.Parent = KeyButton
    
    local currentKey = defaultKey
    local listening = false
    
    KeyButton.MouseButton1Click:Connect(function()
        listening = true
        KeyButton.Text = "..."
        KeyButton.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
        
        local connection
        connection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if listening and not gameProcessed and input.KeyCode ~= Enum.KeyCode.Unknown then
                currentKey = input.KeyCode
                KeyButton.Text = currentKey.Name
                KeyButton.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
                listening = false
                callback(currentKey)
                connection:Disconnect()
            end
        end)
        
        task.wait(3)
        if listening then
            listening = false
            KeyButton.Text = currentKey.Name
            KeyButton.BackgroundColor3 = Color3.fromRGB(32, 33, 64)
            if connection then connection:Disconnect() end
        end
    end)
    
    return function() return currentKey end
end

-- === Основной функционал ===
local accelerationEnabled = true
local accelerationMultiplier = 0.025
local accelerationKey = Enum.KeyCode.W

local brakeEnabled = true
local brakePower = 0.15
local brakeKey = Enum.KeyCode.S

local fullStopEnabled = true -- ВКЛ/ВЫКЛ Full Stop
local fullStopKey = Enum.KeyCode.P    -- Клавиша Full Stop

-- Обработка нажатий клавиш
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    -- Разгон
    if accelerationEnabled and input.KeyCode == accelerationKey then
        task.spawn(function()
            while UserInputService:IsKeyDown(accelerationKey) and accelerationEnabled do
                local Character = LocalPlayer.Character
                if Character then
                    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
                    if Humanoid and Humanoid.SeatPart and Humanoid.SeatPart:IsA("VehicleSeat") then
                        Humanoid.SeatPart.AssemblyLinearVelocity = Humanoid.SeatPart.AssemblyLinearVelocity * Vector3.new(1 + accelerationMultiplier, 1, 1 + accelerationMultiplier)
                    end
                end
                task.wait()
            end
        end)
    end
    
    -- Торможение (плавное)
    if brakeEnabled and input.KeyCode == brakeKey then
        task.spawn(function()
            while UserInputService:IsKeyDown(brakeKey) and brakeEnabled do
                local Character = LocalPlayer.Character
                if Character then
                    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
                    if Humanoid and Humanoid.SeatPart and Humanoid.SeatPart:IsA("VehicleSeat") then
                        Humanoid.SeatPart.AssemblyLinearVelocity = Humanoid.SeatPart.AssemblyLinearVelocity * Vector3.new(1 - brakePower, 1, 1 - brakePower)
                    end
                end
                task.wait()
            end
        end)
    end
    
    -- Полная остановка
    if fullStopEnabled and input.KeyCode == fullStopKey then
        local Character = LocalPlayer.Character
        if Character then
            local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
            if Humanoid and Humanoid.SeatPart and Humanoid.SeatPart:IsA("VehicleSeat") then
                Humanoid.SeatPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                Humanoid.SeatPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            end
        end
    end
end)

-- === Создание GUI элементов ===
local currentY = 10
local sections = {}

-- Секция разгона
local accelSection, _ = CreateSection(ScrollFrame, "Acceleration", currentY, 170)
sections[#sections + 1] = accelSection
currentY = currentY + 180

CreateToggle(accelSection, "Enable Acceleration", 40, true, function(v)
    accelerationEnabled = v
end)

CreateSlider(accelSection, "Acceleration Power", 80, 0, 100, 25, function(v)
    accelerationMultiplier = v / 1000
end)

CreateKeybind(accelSection, "Acceleration Key", 115, accelerationKey, function(v)
    accelerationKey = v
end)

-- Секция торможения (ОБНОВЛЕННАЯ)
local brakeSection, _ = CreateSection(ScrollFrame, "Braking & Stop", currentY, 260)
sections[#sections + 1] = brakeSection
currentY = currentY + 270

CreateToggle(brakeSection, "Enable Braking", 40, true, function(v)
    brakeEnabled = v
end)

CreateSlider(brakeSection, "Brake Power", 80, 0, 300, 150, function(v)
    brakePower = v / 1000
end)

CreateKeybind(brakeSection, "Brake Key", 115, brakeKey, function(v)
    brakeKey = v
end)

-- НОВЫЕ ПЕРЕКЛЮЧАТЕЛИ ДЛЯ FULL STOP
CreateToggle(brakeSection, "Enable Full Stop", 170, true, function(v)
    fullStopEnabled = v
end)

CreateKeybind(brakeSection, "Full Stop Key", 205, fullStopKey, function(v)
    fullStopKey = v
end)

-- Информационная секция
local infoSection, _ = CreateSection(ScrollFrame, "Information", currentY, 80)
sections[#sections + 1] = infoSection

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(1, -20, 0, 40)
InfoLabel.Position = UDim2.new(0, 10, 0, 35)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "Press ] to toggle GUI\nDefault stop key: P"
InfoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
InfoLabel.TextSize = 12
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.TextYAlignment = Enum.TextYAlignment.Top
InfoLabel.Parent = infoSection

-- Настройка CanvasSize
local function UpdateCanvas()
    local totalHeight = 0
    for _, section in pairs(sections) do
        totalHeight = totalHeight + section.Size.Y.Offset + 10
    end
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight + 20)
end

task.wait(0.1)
UpdateCanvas()

-- Управление окном
local minimized = false
local originalSize = MainFrame.Size

MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        MainFrame:TweenSize(UDim2.new(0, 300, 0, 40), "Out", "Quad", 0.2, true)
        ScrollFrame.Visible = false
        MinimizeButton.Text = "□"
    else
        MainFrame:TweenSize(originalSize, "Out", "Quad", 0.2, true)
        ScrollFrame.Visible = true
        MinimizeButton.Text = "_"
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Перетаскивание окна
local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Открытие/закрытие GUI по клавише ]
local guiVisible = true
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightBracket then
        guiVisible = not guiVisible
        ScreenGui.Enabled = guiVisible
    end
end)
