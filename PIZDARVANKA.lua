-- Создаем основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FlingGUI"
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
Title.Text = "Advanced Fling GUI"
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

-- Добавляем поле для ввода времени
local TimeFrame = Instance.new("Frame")
TimeFrame.Name = "TimeFrame"
TimeFrame.Size = UDim2.new(1, -20, 0, 30)
TimeFrame.Position = UDim2.new(0, 10, 0, 190)
TimeFrame.BackgroundTransparency = 1
TimeFrame.Parent = MainFrame

local TimeLabel = Instance.new("TextLabel")
TimeLabel.Name = "TimeLabel"
TimeLabel.Size = UDim2.new(0.4, 0, 1, 0)
TimeLabel.Position = UDim2.new(0, 0, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TimeLabel.Text = "Duration (sec):"
TimeLabel.Font = Enum.Font.SourceSans
TimeLabel.TextSize = 16
TimeLabel.TextXAlignment = Enum.TextXAlignment.Left
TimeLabel.Parent = TimeFrame

local TimeInput = Instance.new("TextBox")
TimeInput.Name = "TimeInput"
TimeInput.Size = UDim2.new(0.5, 0, 1, 0)
TimeInput.Position = UDim2.new(0.45, 0, 0, 0)
TimeInput.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TimeInput.TextColor3 = Color3.fromRGB(255, 255, 255)
TimeInput.Text = "5"
TimeInput.Font = Enum.Font.SourceSans
TimeInput.TextSize = 16
TimeInput.Parent = TimeFrame

-- Чекбокс для флинга сидячих игроков
local SitCheckFrame = Instance.new("Frame")
SitCheckFrame.Name = "SitCheckFrame"
SitCheckFrame.Size = UDim2.new(1, -20, 0, 30)
SitCheckFrame.Position = UDim2.new(0, 10, 0, 230)
SitCheckFrame.BackgroundTransparency = 1
SitCheckFrame.Parent = MainFrame

local SitCheckLabel = Instance.new("TextLabel")
SitCheckLabel.Name = "SitCheckLabel"
SitCheckLabel.Size = UDim2.new(0.7, 0, 1, 0)
SitCheckLabel.Position = UDim2.new(0, 0, 0, 0)
SitCheckLabel.BackgroundTransparency = 1
SitCheckLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SitCheckLabel.Text = "Fling sitting players:"
SitCheckLabel.Font = Enum.Font.SourceSans
SitCheckLabel.TextSize = 16
SitCheckLabel.TextXAlignment = Enum.TextXAlignment.Left
SitCheckLabel.Parent = SitCheckFrame

local SitCheckBox = Instance.new("TextButton")
SitCheckBox.Name = "SitCheckBox"
SitCheckBox.Size = UDim2.new(0.2, 0, 0.8, 0)
SitCheckBox.Position = UDim2.new(0.75, 0, 0.1, 0)
SitCheckBox.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
SitCheckBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SitCheckBox.Text = "OFF"
SitCheckBox.Font = Enum.Font.SourceSansBold
SitCheckBox.TextSize = 14
SitCheckBox.Parent = SitCheckFrame

local ButtonFrame = Instance.new("Frame")
ButtonFrame.Name = "ButtonFrame"
ButtonFrame.Size = UDim2.new(1, -20, 0, 100)
ButtonFrame.Position = UDim2.new(0, 10, 1, -100)
ButtonFrame.BackgroundTransparency = 1
ButtonFrame.Parent = MainFrame

-- Кнопка последовательного флинга
local SequenceButton = Instance.new("TextButton")
SequenceButton.Name = "SequenceButton"
SequenceButton.Size = UDim2.new(1, 0, 0, 30)
SequenceButton.Position = UDim2.new(0, 0, 0, 0)
SequenceButton.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
SequenceButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SequenceButton.Text = "SEQUENCE FLING ALL"
SequenceButton.Font = Enum.Font.SourceSansBold
SequenceButton.TextSize = 16
SequenceButton.Parent = ButtonFrame

-- Кнопки флинга и остановки
local FlingButton = Instance.new("TextButton")
FlingButton.Name = "FlingButton"
FlingButton.Size = UDim2.new(0.48, 0, 0, 30)
FlingButton.Position = UDim2.new(0, 0, 0, 35)
FlingButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
FlingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingButton.Text = "FLING"
FlingButton.Font = Enum.Font.SourceSansBold
FlingButton.TextSize = 16
FlingButton.Parent = ButtonFrame

local StopButton = Instance.new("TextButton")
StopButton.Name = "StopButton"
StopButton.Size = UDim2.new(0.48, 0, 0, 30)
StopButton.Position = UDim2.new(0.52, 0, 0, 35)
StopButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
StopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
StopButton.Text = "STOP"
StopButton.Font = Enum.Font.SourceSansBold
StopButton.TextSize = 16
StopButton.Parent = ButtonFrame

-- Закрытие GUI
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Переменные для управления списком игроков
local selectedPlayerName = nil
local allPlayers = {}
local flingSittingPlayers = false

-- Переключение чекбокса для сидячих игроков
SitCheckBox.MouseButton1Click:Connect(function()
    flingSittingPlayers = not flingSittingPlayers
    if flingSittingPlayers then
        SitCheckBox.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
        SitCheckBox.Text = "ON"
    else
        SitCheckBox.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        SitCheckBox.Text = "OFF"
    end
end)

-- Функция для обновления списка игроков с учетом поиска
local function UpdatePlayerList(searchText)
    local previouslySelected = selectedPlayerName
    
    for _, child in ipairs(PlayerList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local players = game:GetService("Players"):GetPlayers()
    allPlayers = players
    
    local filteredPlayers = {}
    searchText = searchText and string.lower(searchText) or ""
    
    for _, player in ipairs(players) do
        if player ~= game.Players.LocalPlayer then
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

-- Обработчик изменения текста в поисковой строке
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    UpdatePlayerList(SearchBox.Text)
end)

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

-- Первоначальное заполнение списка
UpdatePlayerList()

-- Функция fling с поддержкой сидячих игроков
local function SkidFling(TargetPlayer)
    local Player = game:GetService("Players").LocalPlayer
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart
    
    local TCharacter = TargetPlayer.Character
    if not TCharacter then return end
    
    local THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
    local TRootPart = THumanoid and THumanoid.RootPart
    local THead = TCharacter:FindFirstChild("Head")
    local Accessory = TCharacter:FindFirstChildOfClass("Accessory")
    local Handle = Accessory and Accessory:FindFirstChild("Handle")
    
    -- Проверка на сидячего игрока (если опция выключена)
    if THumanoid and THumanoid.Sit and not flingSittingPlayers then
        return
    end
    
    if Character and Humanoid and RootPart then
        if RootPart.Velocity.Magnitude < 50 then
            getgenv().OldPos = RootPart.CFrame
        end
        
        -- Установка камеры на цель
        if THead then
            workspace.CurrentCamera.CameraSubject = THead
        elseif not THead and Handle then
            workspace.CurrentCamera.CameraSubject = Handle
        elseif THumanoid and TRootPart then
            workspace.CurrentCamera.CameraSubject = THumanoid
        end
        
        if not TCharacter:FindFirstChildWhichIsA("BasePart") then
            return
        end
        
        local FPos = function(BasePart, Pos, Ang)
            RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
            Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
            RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
            RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
        end
        
        local SFBasePart = function(BasePart)
            local TimeToWait = 2
            local Time = tick()
            local Angle = 0
            
            repeat
                if RootPart and THumanoid then
                    if BasePart.Velocity.Magnitude < 50 then
                        Angle = Angle + 100
                        
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle),0 ,0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                    else
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5 ,0), CFrame.Angles(math.rad(-90), 0, 0))
                        task.wait()
                        
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                    end
                else
                    break
                end
            until BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= game:GetService("Players") or not TargetPlayer.Character == TCharacter or (THumanoid and THumanoid.Sit and not flingSittingPlayers) or Humanoid.Health <= 0 or tick() > Time + TimeToWait
        end
        
        workspace.FallenPartsDestroyHeight = 0/0
        
        local BV = Instance.new("BodyVelocity")
        BV.Name = "EpixVel"
        BV.Parent = RootPart
        BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
        BV.MaxForce = Vector3.new(1/0, 1/0, 1/0)
        
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        
        if TRootPart and THead then
            if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                SFBasePart(THead)
            else
                SFBasePart(TRootPart)
            end
        elseif TRootPart and not THead then
            SFBasePart(TRootPart)
        elseif not TRootPart and THead then
            SFBasePart(THead)
        elseif not TRootPart and not THead and Accessory and Handle then
            SFBasePart(Handle)
        else
            return
        end
        
        BV:Destroy()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        workspace.CurrentCamera.CameraSubject = Humanoid
        
        repeat
            RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
            Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
            Humanoid:ChangeState("GettingUp")
            table.foreach(Character:GetChildren(), function(_, x)
                if x:IsA("BasePart") then
                    x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
                end
            end)
            task.wait()
        until (RootPart.Position - getgenv().OldPos.p).Magnitude < 25
        workspace.FallenPartsDestroyHeight = getgenv().FPDH
    end
end

-- Переменные для управления fling
local flingActive = false
local flingConnection = nil
local returnTimer = nil
local sequenceActive = false
local sequencePlayers = {}
local sequenceIndex = 1
local sequenceDuration = 0

-- Функция для возврата на исходную позицию
local function ReturnToOriginalPosition()
    local Player = game:GetService("Players").LocalPlayer
    local Character = Player.Character
    if not Character then return end
    
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart
    
    if RootPart and getgenv().OldPos then
        RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
        Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
        Humanoid:ChangeState("GettingUp")
        
        for _, x in pairs(Character:GetChildren()) do
            if x:IsA("BasePart") then
                x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
            end
        end
    end
end

-- Функция для запуска последовательного флинга
local function StartSequenceFling()
    if sequenceActive then return end
    
    sequenceDuration = tonumber(TimeInput.Text) or 5
    if sequenceDuration <= 0 then
        sequenceDuration = 5
    end
    
    -- Получаем список всех игроков кроме себя
    sequencePlayers = {}
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            table.insert(sequencePlayers, player)
        end
    end
    
    if #sequencePlayers == 0 then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Sequence Fling",
            Text = "No other players found!",
            Duration = 3
        })
        return
    end
    
    sequenceActive = true
    sequenceIndex = 1
    
    -- Обновляем текст кнопки
    SequenceButton.Text = "STOP SEQUENCE ("..#sequencePlayers..")"
    SequenceButton.BackgroundColor3 = Color3.fromRGB(220, 80, 120)
    
    -- Запускаем последовательный флинг
    coroutine.wrap(function()
        while sequenceActive and sequenceIndex <= #sequencePlayers do
            local player = sequencePlayers[sequenceIndex]
            selectedPlayerName = player.Name
            UpdatePlayerList(SearchBox.Text)
            
            -- Запускаем флинг для текущего игрока
            SkidFling(player)
            
            -- Обновляем счетчик оставшихся игроков
            SequenceButton.Text = "STOP SEQUENCE ("..(#sequencePlayers - sequenceIndex)..")"
            
            -- Ждем указанное время перед переходом к следующему игроку
            local startTime = tick()
            while tick() - startTime < sequenceDuration and sequenceActive do
                wait(0.1)
            end
            
            sequenceIndex = sequenceIndex + 1
        end
        
        -- Завершаем последовательный флинг
        sequenceActive = false
        SequenceButton.Text = "SEQUENCE FLING ALL"
        SequenceButton.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
        ReturnToOriginalPosition()
    end)()
end

-- Функция для остановки последовательного флинга
local function StopSequenceFling()
    sequenceActive = false
    ReturnToOriginalPosition()
    SequenceButton.Text = "SEQUENCE FLING ALL"
    SequenceButton.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
end

-- Обработка кнопки Sequence Fling
SequenceButton.MouseButton1Click:Connect(function()
    if sequenceActive then
        StopSequenceFling()
    else
        StartSequenceFling()
    end
end)

-- Обработка кнопки Fling
FlingButton.MouseButton1Click:Connect(function()
    local selectedPlayer = GetSelectedPlayer()
    
    if selectedPlayer then
        local duration = tonumber(TimeInput.Text) or 0
        if duration <= 0 then
            duration = nil
        end
        
        SkidFling(selectedPlayer)
        
        -- Если указана длительность, устанавливаем таймер для остановки
        if duration then
            if returnTimer then
                returnTimer:Disconnect()
            end
            
            returnTimer = game:GetService("RunService").Heartbeat:Connect(function()
                duration = duration - 0.1
                if duration <= 0 then
                    returnTimer:Disconnect()
                    ReturnToOriginalPosition()
                end
            end)
        end
    else
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Fling Error",
            Text = "No player selected!",
            Duration = 3
        })
    end
end)

-- Обработка кнопки Stop
StopButton.MouseButton1Click:Connect(function()
    if returnTimer then
        returnTimer:Disconnect()
    end
    
    if sequenceActive then
        StopSequenceFling()
    end
    
    ReturnToOriginalPosition()
end)

-- Обновление списка игроков при подключении/отключении игроков
game:GetService("Players").PlayerAdded:Connect(function(player)
    UpdatePlayerList(SearchBox.Text)
end)

game:GetService("Players").PlayerRemoving:Connect(function(player)
    if player.Name == selectedPlayerName then
        selectedPlayerName = nil
    end
    UpdatePlayerList(SearchBox.Text)
end)