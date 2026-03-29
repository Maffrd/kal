-- [[ UNIFIED VEHICLE EXPLOIT GUI ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Theme = {
    Main = Color3.fromRGB(20, 20, 20),
    Secondary = Color3.fromRGB(30, 30, 30),
    Accent = Color3.fromRGB(140, 0, 255),
    Text = Color3.fromRGB(255, 255, 255),
    Stroke = Color3.fromRGB(50, 50, 50),
    Button = Color3.fromRGB(35, 35, 35)
}

-- Создание GUI
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "VehicleMasterGUI"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 250, 0, 220)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -110)
MainFrame.BackgroundColor3 = Theme.Main
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Theme.Stroke

-- Заголовок
local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Theme.Secondary
Header.BorderSizePixel = 0

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Text = "VEHICLE MASTER"
Title.TextColor3 = Theme.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.BackgroundTransparency = 1

-- Кнопки управления окном
local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -32, 0, 2)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Theme.Text
CloseBtn.BackgroundTransparency = 1
CloseBtn.TextSize = 18

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -62, 0, 2)
MinBtn.Text = "_"
MinBtn.TextColor3 = Theme.Text
MinBtn.BackgroundTransparency = 1
MinBtn.TextSize = 18

-- Контейнер для кнопок
local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, 0, 1, -35)
Container.Position = UDim2.new(0, 0, 0, 35)
Container.BackgroundTransparency = 1

local Layout = Instance.new("UIListLayout", Container)
Layout.Padding = UDim.new(0, 8)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Layout.SortOrder = Enum.SortOrder.LayoutOrder

Instance.new("UIPadding", Container).PaddingTop = UDim.new(0, 15)

-- Функция создания кнопок
local function CreateMenuButton(name, layoutOrder)
    local btn = Instance.new("TextButton", Container)
    btn.Name = name
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.BackgroundColor3 = Theme.Button
    btn.Text = name
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 13
    btn.LayoutOrder = layoutOrder
    btn.AutoButtonColor = true
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", btn).Color = Theme.Stroke
    return btn
end

-------------------------------------------------------------------
-- ЛОГИКА ФУНКЦИЙ
-------------------------------------------------------------------

-- 1. CollisionObuseV2
CreateMenuButton("CollisionObuseV2", 1).MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")
    
    local function getVehicle()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("VehicleSeat") and not v.Occupant then
                if (root.Position - v.Position).Magnitude < 20 then return v end
            end
        end
    end

    local seat = getVehicle()
    if seat then
        local model = seat:FindFirstAncestorOfClass("Model") or seat.Parent
        for _, part in pairs(model:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false; part.CanTouch = false
                part.CanQuery = false; part.Massless = true
                part.Velocity = Vector3.zero
            end
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        seat:Sit(hum)
        
        local loop
        loop = RunService.PostSimulation:Connect(function()
            if not char or not char.Parent or hum.Health <= 0 or not seat.Parent then
                loop:Disconnect()
                return
            end
            seat.CFrame = root.CFrame * CFrame.new(0, -5, 0)
        end)
    end
end)

-- 2. CollisionObuseV1
CreateMenuButton("CollisionObuseV1", 2).MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")
    
    hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    
    local function getClosestSeat()
        local target, dist = nil, 20
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("VehicleSeat") and not v.Occupant then
                local mag = (char.PrimaryPart.Position - v.Position).Magnitude
                if mag < dist then target = v; dist = mag end
            end
        end
        return target
    end

    local seat = getClosestSeat()
    if seat then
        seat:Sit(hum)
        RunService.Heartbeat:Connect(function()
            if seat and char.PrimaryPart then
                seat.CFrame = char.PrimaryPart.CFrame * CFrame.new(0, -1, 0)
            end
        end)
    end
end)

-- 3. CollisionDisabler
local vDisablerActive = false
local vDisablerLoop
local WHEEL_IDS = {"fr", "fl", "rl", "rr", "wheel", "tire", "rim", "wheels"}

local function IsWheel(part)
    local curr = part
    while curr and curr ~= game do
        local n = curr.Name:lower()
        for _, id in ipairs(WHEEL_IDS) do if n:find(id) then return true end end
        if curr:IsA("Model") and curr:FindFirstChildOfClass("VehicleSeat") then break end
        curr = curr.Parent
    end
    return false
end

local disablerBtn = CreateMenuButton("CollisionDisabler", 3)
disablerBtn.MouseButton1Click:Connect(function()
    vDisablerActive = not vDisablerActive
    if vDisablerActive then
        disablerBtn.BackgroundColor3 = Theme.Accent
        vDisablerLoop = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            local veh = (char and char:FindFirstChildOfClass("Humanoid") and char:FindFirstChildOfClass("Humanoid").SeatPart)
            if veh and veh.Parent then
                for _, p in pairs(veh.Parent:GetDescendants()) do
                    if p:IsA("BasePart") and not IsWheel(p) then p.CanCollide = false end
                end
            end
        end)
    else
        disablerBtn.BackgroundColor3 = Theme.Button
        if vDisablerLoop then vDisablerLoop:Disconnect() end
    end
end)

-------------------------------------------------------------------
-- УПРАВЛЕНИЕ ОКНОМ
-------------------------------------------------------------------

-- Закрытие
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Сворачивание
local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    MainFrame:TweenSize(isMinimized and UDim2.new(0, 250, 0, 35) or UDim2.new(0, 250, 0, 220), "Out", "Quad", 0.3, true)
    Container.Visible = not isMinimized
end)

-- Перетаскивание
local dragging, dragInput, dragStart, startPos
Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; dragStart = input.Position; startPos = MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Хоткей (Правая скобка ])
UserInputService.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Enum.KeyCode.RightBracket then ScreenGui.Enabled = not ScreenGui.Enabled end
end)