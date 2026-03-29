local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

-- Настройки
local saveFileName = "JJsploitServerData.json"

-- Создаем основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ServerSaverGUI"
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 250)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "Server Saver GUI"
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18
Title.Parent = MainFrame

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Text = "X"
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 18
CloseButton.Parent = MainFrame

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(50, 50, 255)
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Text = "_"
MinimizeButton.Font = Enum.Font.SourceSansBold
MinimizeButton.TextSize = 18
MinimizeButton.Parent = MainFrame

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -20, 1, -50)
ContentFrame.Position = UDim2.new(0, 10, 0, 40)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Информация о сервере
local InfoLabel = Instance.new("TextLabel")
InfoLabel.Name = "InfoLabel"
InfoLabel.Size = UDim2.new(1, 0, 0, 80)
InfoLabel.Position = UDim2.new(0, 0, 0, 0)
InfoLabel.BackgroundTransparency = 1
InfoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
InfoLabel.Text = "Status: No server saved"
InfoLabel.Font = Enum.Font.SourceSans
InfoLabel.TextSize = 16
InfoLabel.TextWrapped = true
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.TextYAlignment = Enum.TextYAlignment.Top
InfoLabel.Parent = ContentFrame

-- Кнопка сохранения сервера
local SaveButton = Instance.new("TextButton")
SaveButton.Name = "SaveButton"
SaveButton.Size = UDim2.new(1, 0, 0, 40)
SaveButton.Position = UDim2.new(0, 0, 0, 90)
SaveButton.BackgroundColor3 = Color3.fromRGB(60, 60, 255)
SaveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveButton.Text = "Save Current Server"
SaveButton.Font = Enum.Font.SourceSansBold
SaveButton.TextSize = 16
SaveButton.Parent = ContentFrame

-- Кнопка телепорта
local TeleportButton = Instance.new("TextButton")
TeleportButton.Name = "TeleportButton"
TeleportButton.Size = UDim2.new(1, 0, 0, 40)
TeleportButton.Position = UDim2.new(0, 0, 0, 140)
TeleportButton.BackgroundColor3 = Color3.fromRGB(60, 255, 60)
TeleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportButton.Text = "Teleport to Saved Server"
TeleportButton.Font = Enum.Font.SourceSansBold
TeleportButton.TextSize = 16
TeleportButton.Parent = ContentFrame

-- Функция для чтения сохраненных данных
local function readServerData()
    local success, data = pcall(function()
        return readfile(saveFileName)
    end)
    
    if success and data then
        return HttpService:JSONDecode(data)
    end
    return nil
end

-- Функция для записи данных сервера
local function saveServerData()
    local placeId = game.PlaceId
    local jobId = game.JobId
    local dateTime = os.date("%Y-%m-%d %H:%M:%S")
    
    local serverData = {
        placeId = placeId,
        jobId = jobId,
        dateTime = dateTime,
        gameName = game:GetService("MarketplaceService"):GetProductInfo(placeId).Name
    }
    
    local jsonData = HttpService:JSONEncode(serverData)
    
    pcall(function()
        writefile(saveFileName, jsonData)
    end)
    
    return serverData
end

-- Функция для обновления информации в GUI
local function updateInfo()
    local serverData = readServerData()
    
    if serverData then
        InfoLabel.Text = string.format("Status: Server saved\nGame: %s\nPlace ID: %d\nDate: %s", 
            serverData.gameName or "Unknown", serverData.placeId, serverData.dateTime)
    else
        InfoLabel.Text = "Status: No server saved"
    end
end

-- Обработчик кнопки сохранения
SaveButton.MouseButton1Click:Connect(function()
    local serverData = saveServerData()
    updateInfo()
    
    -- Визуальная обратная связь
    SaveButton.Text = "Saved!"
    task.wait(1)
    SaveButton.Text = "Save Current Server"
end)

-- Обработчик кнопки телепорта
TeleportButton.MouseButton1Click:Connect(function()
    local serverData = readServerData()
    
    if not serverData then
        InfoLabel.Text = "Error: No server data found"
        return
    end
    
    TeleportButton.Text = "Teleporting..."
    
    pcall(function()
        TeleportService:TeleportToPlaceInstance(serverData.placeId, serverData.jobId)
    end)
    
    task.wait(3)
    TeleportButton.Text = "Teleport to Saved Server"
end)

-- Сворачивание/разворачивание GUI
local minimized = false
local originalSize = MainFrame.Size
local minimizedSize = UDim2.new(originalSize.X.Scale, originalSize.X.Offset, 0, 30)

MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    
    if minimized then
        MainFrame.Size = minimizedSize
        MinimizeButton.Text = "+"
        for _, child in ipairs(MainFrame:GetChildren()) do
            if child ~= Title and child ~= CloseButton and child ~= MinimizeButton then
                child.Visible = false
            end
        end
    else
        MainFrame.Size = originalSize
        MinimizeButton.Text = "_"
        for _, child in ipairs(MainFrame:GetChildren()) do
            child.Visible = true
        end
    end
end)

-- Закрытие GUI
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Первоначальное обновление информации
updateInfo()

-- Делаем окно видимым/невидимым по нажатию клавиши (например, F5)
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.F5 then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)