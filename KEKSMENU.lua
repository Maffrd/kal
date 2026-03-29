local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Вспомогательные функции
local function r15(player)
    return player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.RigType == Enum.HumanoidRigType.R15
end

local function getPlr(name)
    name = name:lower()
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and (v.Name:lower():find(name) or (v.DisplayName:lower():find(name) and v.DisplayName ~= v.Name)) then
            return v
        end
    end
end

local function getRoot(character)
    return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
end

-- Создаем основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnimationGUI"
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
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
Title.Text = "Animation GUI"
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

-- Добавляем поисковую строку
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
PlayerList.Size = UDim2.new(1, -20, 0, 100)
PlayerList.Position = UDim2.new(0, 10, 0, 80)
PlayerList.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
PlayerList.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerList.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayerList.ScrollBarThickness = 5
PlayerList.Parent = MainFrame

-- Добавляем поле для ввода скорости (только для headbang и bang)
local SpeedFrame = Instance.new("Frame")
SpeedFrame.Name = "SpeedFrame"
SpeedFrame.Size = UDim2.new(1, -20, 0, 30)
SpeedFrame.Position = UDim2.new(0, 10, 0, 190)
SpeedFrame.BackgroundTransparency = 1
SpeedFrame.Parent = MainFrame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Size = UDim2.new(0.4, 0, 1, 0)
SpeedLabel.Position = UDim2.new(0, 0, 0, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Text = "Speed (HB/Bang):"
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.TextSize = 16
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = SpeedFrame

local SpeedInput = Instance.new("TextBox")
SpeedInput.Name = "SpeedInput"
SpeedInput.Size = UDim2.new(0.5, 0, 1, 0)
SpeedInput.Position = UDim2.new(0.45, 0, 0, 0)
SpeedInput.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.Text = "3"
SpeedInput.Font = Enum.Font.SourceSans
SpeedInput.TextSize = 16
SpeedInput.Parent = SpeedFrame

local ButtonFrame = Instance.new("Frame")
ButtonFrame.Name = "ButtonFrame"
ButtonFrame.Size = UDim2.new(1, -20, 0, 130)
ButtonFrame.Position = UDim2.new(0, 10, 1, -130)
ButtonFrame.BackgroundTransparency = 1
ButtonFrame.Parent = MainFrame

-- Кнопка Headbang
local HeadbangButton = Instance.new("TextButton")
HeadbangButton.Name = "HeadbangButton"
HeadbangButton.Size = UDim2.new(1, 0, 0, 30)
HeadbangButton.Position = UDim2.new(0, 0, 0, 0)
HeadbangButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
HeadbangButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HeadbangButton.Text = "HEADBANG"
HeadbangButton.Font = Enum.Font.SourceSansBold
HeadbangButton.TextSize = 16
HeadbangButton.Parent = ButtonFrame

-- Кнопка Bang
local BangButton = Instance.new("TextButton")
BangButton.Name = "BangButton"
BangButton.Size = UDim2.new(1, 0, 0, 30)
BangButton.Position = UDim2.new(0, 0, 0, 35)
BangButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
BangButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BangButton.Text = "BANG"
BangButton.Font = Enum.Font.SourceSansBold
BangButton.TextSize = 16
BangButton.Parent = ButtonFrame

-- Кнопка Jerk
local JerkButton = Instance.new("TextButton")
JerkButton.Name = "JerkButton"
JerkButton.Size = UDim2.new(1, 0, 0, 30)
JerkButton.Position = UDim2.new(0, 0, 0, 70)
JerkButton.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
JerkButton.TextColor3 = Color3.fromRGB(255, 255, 255)
JerkButton.Text = "JERK"
JerkButton.Font = Enum.Font.SourceSansBold
JerkButton.TextSize = 16
JerkButton.Parent = ButtonFrame

-- Кнопка Stop (только для Headbang и Bang)
local StopButton = Instance.new("TextButton")
StopButton.Name = "StopButton"
StopButton.Size = UDim2.new(1, 0, 0, 30)
StopButton.Position = UDim2.new(0, 0, 0, 105)
StopButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
StopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
StopButton.Text = "STOP HEADBANG/BANG"
StopButton.Font = Enum.Font.SourceSansBold
StopButton.TextSize = 16
StopButton.Parent = ButtonFrame

-- Переменные для анимаций
local bangAnim, bang, bangLoop, bangDied
local jerkTool, jerkTrack, jerking = false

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
        if player ~= LocalPlayer then
            local nameMatch = string.find(string.lower(player.Name), searchText)
            local displayNameMatch = player.DisplayName and string.find(string.lower(player.DisplayName), searchText)
            
            if searchText == "" or nameMatch or displayNameMatch then
                table.insert(filteredPlayers, player)
            end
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
        end)
    end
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

-- Функция Headbang
local function StartHeadbang(player, speed)
    if bangLoop then
        bangLoop:Disconnect()
        if bang then bang:Stop() end
        if bangAnim then bangAnim:Destroy() end
        if bangDied then bangDied:Disconnect() end
    end
    
    speed = speed or 3
    
    bangAnim = Instance.new("Animation")
    if not r15(LocalPlayer) then
        bangAnim.AnimationId = "rbxassetid://148840371"
    else
        bangAnim.AnimationId = "rbxassetid://5918726674"
    end
    
    bang = LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):LoadAnimation(bangAnim)
    bang:Play(.1, 1, 1)
    bang:AdjustSpeed(speed)
    
    bangDied = LocalPlayer.Character:FindFirstChildOfClass('Humanoid').Died:Connect(function()
        if bangLoop then bangLoop:Disconnect() end
        if bang then bang:Stop() end
        if bangAnim then bangAnim:Destroy() end
        if bangDied then bangDied:Disconnect() end
    end)
    
    local bangplr = player.Name
    local bangOffet = CFrame.new(0, 1, -1.1)
    
    bangLoop = RunService.Stepped:Connect(function()
        pcall(function()
            local otherRoot = Players[bangplr].Character.Head
            LocalPlayer.Character.HumanoidRootPart.CFrame = otherRoot.CFrame * bangOffet
            local CharPos = LocalPlayer.Character.PrimaryPart.Position
            local tpos = player.Character:FindFirstChild("HumanoidRootPart").Position
            local TPos = Vector3.new(tpos.X, CharPos.Y, tpos.Z)
            local NewCFrame = CFrame.new(CharPos, TPos)
            LocalPlayer.Character:SetPrimaryPartCFrame(NewCFrame)
        end)
    end)
end

-- Функция Bang
local function StartBang(player, speed)
    if bangLoop then
        bangLoop:Disconnect()
        if bang then bang:Stop() end
        if bangAnim then bangAnim:Destroy() end
        if bangDied then bangDied:Disconnect() end
    end
    
    speed = speed or 3
    
    bangAnim = Instance.new("Animation")
    if not r15(LocalPlayer) then
        bangAnim.AnimationId = "rbxassetid://148840371"
    else
        bangAnim.AnimationId = "rbxassetid://5918726674"
    end
    
    bang = LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):LoadAnimation(bangAnim)
    bang:Play(0.1, 1, 1)
    bang:AdjustSpeed(speed)
    
    bangDied = LocalPlayer.Character:FindFirstChildOfClass('Humanoid').Died:Connect(function()
        if bang then bang:Stop() end
        if bangAnim then bangAnim:Destroy() end
        if bangDied then bangDied:Disconnect() end
        if bangLoop then bangLoop:Disconnect() end
    end)
    
    local bangplr = player.Name
    local bangOffet = CFrame.new(0, 0, 1.1)
    
    bangLoop = RunService.Stepped:Connect(function()
        pcall(function()
            local otherRoot = getRoot(Players[bangplr].Character)
            getRoot(LocalPlayer.Character).CFrame = otherRoot.CFrame * bangOffet
        end)
    end)
end

-- Функция Jerk (без управления скоростью)
local function StartJerk()
    local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not humanoid or not backpack then return end

    -- Удаляем старый инструмент, если он есть
    if jerkTool then
        jerkTool:Destroy()
    end

    jerkTool = Instance.new("Tool")
    jerkTool.Name = "Jerk Off"
    jerkTool.ToolTip = "in the stripped club. straight up \"jorking it\" . and by \"it\" , haha, well. let's justr say. My peanits."
    jerkTool.RequiresHandle = false
    jerkTool.Parent = backpack

    local function stopTomfoolery()
        jerking = false
        if jerkTrack then
            jerkTrack:Stop()
            jerkTrack = nil
        end
    end

    jerkTool.Equipped:Connect(function() 
        jerking = true 
        local isR15 = r15(LocalPlayer)
        local anim = Instance.new("Animation")
        anim.AnimationId = not isR15 and "rbxassetid://72042024" or "rbxassetid://698251653"
        jerkTrack = humanoid:LoadAnimation(anim)
        jerkTrack:Play()
        jerkTrack:AdjustSpeed(isR15 and 0.7 or 0.65)
    end)
    
    jerkTool.Unequipped:Connect(stopTomfoolery)
    humanoid.Died:Connect(stopTomfoolery)
end

-- Функция Stop (только для Headbang и Bang)
local function StopAnimations()
    -- Stop Headbang/Bang
    if bangLoop then bangLoop:Disconnect() end
    if bang then bang:Stop() end
    if bangAnim then bangAnim:Destroy() end
    if bangDied then bangDied:Disconnect() end
    
    -- Не останавливаем и не удаляем инструмент Jerk
end

-- Обработчики кнопок
HeadbangButton.MouseButton1Click:Connect(function()
    local player = GetSelectedPlayer()
    if player then
        local speed = tonumber(SpeedInput.Text) or 3
        StartHeadbang(player, speed)
    else
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Error",
            Text = "No player selected!",
            Duration = 3
        })
    end
end)

BangButton.MouseButton1Click:Connect(function()
    local player = GetSelectedPlayer()
    if player then
        local speed = tonumber(SpeedInput.Text) or 3
        StartBang(player, speed)
    else
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Error",
            Text = "No player selected!",
            Duration = 3
        })
    end
end)

JerkButton.MouseButton1Click:Connect(function()
    StartJerk()
end)

StopButton.MouseButton1Click:Connect(function()
    StopAnimations()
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