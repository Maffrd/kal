local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Создаем основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PlayerCarEditor"
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 450)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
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
Title.Text = "Player Car Editor"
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

-- Поисковая строка
local SearchFrame = Instance.new("Frame")
SearchFrame.Name = "SearchFrame"
SearchFrame.Size = UDim2.new(1, -20, 0, 30)
SearchFrame.Position = UDim2.new(0, 10, 0, 40)
SearchFrame.BackgroundTransparency = 1
SearchFrame.Parent = MainFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Size = UDim2.new(1, 0, 1, 0)
SearchBox.Position = UDim2.new(0, 0, 0, 0)
SearchBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.PlaceholderText = "Search by name or display name..."
SearchBox.Font = Enum.Font.SourceSans
SearchBox.TextSize = 16
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.Parent = SearchFrame

local PlayerList = Instance.new("ScrollingFrame")
PlayerList.Name = "PlayerList"
PlayerList.Size = UDim2.new(1, -20, 0, 150)
PlayerList.Position = UDim2.new(0, 10, 0, 80)
PlayerList.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
PlayerList.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerList.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayerList.ScrollBarThickness = 5
PlayerList.Parent = MainFrame

-- Кнопки действий
local ButtonFrame = Instance.new("Frame")
ButtonFrame.Name = "ButtonFrame"
ButtonFrame.Size = UDim2.new(1, -20, 0, 80)
ButtonFrame.Position = UDim2.new(0, 10, 0, 240)
ButtonFrame.BackgroundTransparency = 1
ButtonFrame.Parent = MainFrame

-- Кнопка отключения коллизии
local DisableCollisionButton = Instance.new("TextButton")
DisableCollisionButton.Name = "DisableCollisionButton"
DisableCollisionButton.Size = UDim2.new(1, 0, 0, 30)
DisableCollisionButton.Position = UDim2.new(0, 0, 0, 0)
DisableCollisionButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
DisableCollisionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DisableCollisionButton.Text = "DISABLE CAR COLLISION"
DisableCollisionButton.Font = Enum.Font.SourceSansBold
DisableCollisionButton.TextSize = 16
DisableCollisionButton.Parent = ButtonFrame

-- Кнопка удаления моделей
local DeleteModelsButton = Instance.new("TextButton")
DeleteModelsButton.Name = "DeleteModelsButton"
DeleteModelsButton.Size = UDim2.new(1, 0, 0, 30)
DeleteModelsButton.Position = UDim2.new(0, 0, 0, 40)
DeleteModelsButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
DeleteModelsButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DeleteModelsButton.Text = "DELETE TRAILER MODELS"
DeleteModelsButton.Font = Enum.Font.SourceSansBold
DeleteModelsButton.TextSize = 16
DeleteModelsButton.Parent = ButtonFrame

-- Статус бар
local StatusBar = Instance.new("TextLabel")
StatusBar.Name = "StatusBar"
StatusBar.Size = UDim2.new(1, -20, 0, 30)
StatusBar.Position = UDim2.new(0, 10, 1, -40)
StatusBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
StatusBar.TextColor3 = Color3.fromRGB(255, 255, 255)
StatusBar.Text = "Ready"
StatusBar.Font = Enum.Font.SourceSans
StatusBar.TextSize = 14
StatusBar.TextXAlignment = Enum.TextXAlignment.Left
StatusBar.Parent = MainFrame

-- Переменные
local selectedPlayerName = nil
local allPlayers = {}

-- Функция для обновления списка игроков
local function UpdatePlayerList(searchText)
    local previouslySelected = selectedPlayerName
    
    for _, child in ipairs(PlayerList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local players = Players:GetPlayers()
    allPlayers = players
    
    local filteredPlayers = {}
    searchText = searchText and string.lower(searchText) or ""
    
    for _, player in ipairs(players) do
        local nameMatch = string.find(string.lower(player.Name), searchText)
        local displayNameMatch = player.DisplayName and string.find(string.lower(player.DisplayName), searchText)
        
        if searchText == "" or nameMatch or displayNameMatch then
            table.insert(filteredPlayers, player)
        end
    end
    
    table.sort(filteredPlayers, function(a, b)
        return a.Name < b.Name
    end)
    
    for i, player in ipairs(filteredPlayers) do
        local playerButton = Instance.new("TextButton")
        playerButton.Name = player.Name
        playerButton.Size = UDim2.new(1, 0, 0, 30)
        playerButton.Position = UDim2.new(0, 0, 0, (i-1)*35)
        
        local buttonText = player.Name
        if player.DisplayName and player.DisplayName ~= player.Name then
            buttonText = buttonText .. " (@" .. player.DisplayName .. ")"
        end
        
        if player.Name == previouslySelected then
            playerButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
            selectedPlayerName = player.Name
        else
            playerButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        end
        
        playerButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        playerButton.Text = buttonText
        playerButton.Font = Enum.Font.SourceSans
        playerButton.TextSize = 16
        playerButton.TextXAlignment = Enum.TextXAlignment.Left
        playerButton.Parent = PlayerList
        
        playerButton.MouseButton1Click:Connect(function()
            for _, btn in ipairs(PlayerList:GetChildren()) do
                if btn:IsA("TextButton") then
                    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                end
            end
            
            playerButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
            selectedPlayerName = player.Name
            StatusBar.Text = "Selected: " .. player.Name
        end)
    end
    
    PlayerList.CanvasSize = UDim2.new(0, 0, 0, #filteredPlayers * 35)
end

-- Функция для получения выбранного игрока
local function GetSelectedPlayer()
    if not selectedPlayerName then return nil end
    
    for _, player in ipairs(allPlayers) do
        if player.Name == selectedPlayerName then
            return player
        end
    end
    
    return nil
end

-- Функция отключения коллизии
local function DisableCarCollision(playerName)
    local workspace = game:GetService("Workspace")
    
    -- Проверяем существование папки SessionVehicles
    local sessionVehicles = workspace:FindFirstChild("SessionVehicles")
    if not sessionVehicles then
        warn("Папка 'SessionVehicles' не найдена в Workspace")
        return false
    end
    
    -- Ищем машину конкретного игрока (ник-Car)
    local playerCar = sessionVehicles:FindFirstChild(playerName .. "-Car")
    if not playerCar then
        warn("Машина игрока '" .. playerName .. "' не найдена")
        return false
    end
    
    -- Проверяем наличие первого Body
    local body1 = playerCar:FindFirstChild("Body")
    if not body1 then
        warn("Не найден первый 'Body' в: " .. playerCar:GetFullName())
        return false
    end
    
    -- Проверяем наличие второго Body
    local body2 = body1:FindFirstChild("Body")
    if not body2 then
        warn("Не найден второй 'Body' в: " .. playerCar:GetFullName())
        return false
    end
    
    -- Перебираем все MeshPart с именем "Color" и отключаем коллизию
    for _, meshPart in ipairs(body2:GetDescendants()) do
        if meshPart:IsA("MeshPart") and meshPart.Name == "Color" then
            meshPart.CanCollide = false
            print("Отключен Collision для: " .. meshPart:GetFullName())
        end
    end
    
    return true
end

-- Функция удаления моделей трейлера
local function DeleteTrailerModels(playerName)
    local workspace = game:GetService("Workspace")
    
    -- Проверяем существование папки _SessionTrailers
    local sessionTrailers = workspace:FindFirstChild("_SessionTrailers")
    if not sessionTrailers then
        warn("Папка '_SessionTrailers' не найдена в Workspace")
        return false
    end
    
    -- Ищем трейлер конкретного игрока
    local playerTrailer = sessionTrailers:FindFirstChild(playerName)
    if not playerTrailer then
        warn("Трейлер игрока '" .. playerName .. "' не найден")
        return false
    end
    
    -- Удаляем модель Misc
    local misc = playerTrailer:FindFirstChild("Misc")
    if misc then
        misc:Destroy()
        print("Удалена модель Misc для: " .. playerName)
    end
    
    -- Проверяем наличие Body
    local body = playerTrailer:FindFirstChild("Body")
    if not body then
        warn("Не найден 'Body' в: " .. playerTrailer:GetFullName())
        return false
    end
    
    -- Удаляем модель Trailer
    local trailer = body:FindFirstChild("Trailer")
    if trailer then
        trailer:Destroy()
        print("Удалена модель Trailer для: " .. playerName)
    end
    
    -- Удаляем модель Lights
    local lights = body:FindFirstChild("Lights")
    if lights then
        lights:Destroy()
        print("Удалена модель Lights для: " .. playerName)
    end
    
    return true
end

-- Обработчики кнопок
DisableCollisionButton.MouseButton1Click:Connect(function()
    if selectedPlayerName then
        StatusBar.Text = "Processing..."
        local success = DisableCarCollision(selectedPlayerName)
        if success then
            StatusBar.Text = "Collision disabled for: " .. selectedPlayerName
            print("Готово! Обработана машина игрока: " .. selectedPlayerName)
        else
            StatusBar.Text = "Error processing car for: " .. selectedPlayerName
        end
    else
        StatusBar.Text = "Please select a player first!"
    end
end)

DeleteModelsButton.MouseButton1Click:Connect(function()
    if selectedPlayerName then
        StatusBar.Text = "Processing..."
        local success = DeleteTrailerModels(selectedPlayerName)
        if success then
            StatusBar.Text = "Trailer models deleted for: " .. selectedPlayerName
            print("Готово! Удалены модели трейлера игрока: " .. selectedPlayerName)
        else
            StatusBar.Text = "Error deleting models for: " .. selectedPlayerName
        end
    else
        StatusBar.Text = "Please select a player first!"
    end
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

-- Обновление списка игроков при изменениях
Players.PlayerAdded:Connect(function()
    UpdatePlayerList(SearchBox.Text)
end)

Players.PlayerRemoving:Connect(function(player)
    if selectedPlayerName == player.Name then
        selectedPlayerName = nil
    end
    UpdatePlayerList(SearchBox.Text)
end)

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    UpdatePlayerList(SearchBox.Text)
end)

-- Первоначальное заполнение списка
UpdatePlayerList()