--[[
    ANIMAL HOSPITAL - MOBILE SCRIPT v2.1
    Полностью оптимизирован для телефонов
    Игра: Animal Hospital (Roblox)
]]

-- Очистка старого GUI
if game.CoreGui:FindFirstChild("AnimalHospitalHub") then
    game.CoreGui:FindFirstChild("AnimalHospitalHub"):Destroy()
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

-- Создание GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnimalHospitalHub"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

-- Кнопка открытия
local TabButton = Instance.new("TextButton")
TabButton.Parent = ScreenGui
TabButton.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
TabButton.BorderSizePixel = 0
TabButton.Position = UDim2.new(0.82, 0, 0.45, 0)
TabButton.Size = UDim2.new(0.15, 0, 0.07, 0)
TabButton.Text = "🐾"
TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TabButton.TextScaled = true
TabButton.Font = Enum.Font.GothamBold
TabButton.ZIndex = 10

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 15)
TabCorner.Parent = TabButton

-- Основная панель
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.03, 0, 0.05, 0)
MainFrame.Size = UDim2.new(0.94, 0, 0.9, 0)
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
MainFrame.ZIndex = 5

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 55)
TitleBar.ZIndex = 6

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 20)
TitleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0.65, 0, 1, 0)
Title.Position = UDim2.new(0.05, 0, 0, 0)
Title.Text = "🏥 Animal Hospital"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 7

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(0.87, 0, 0.2, 0)
CloseBtn.Size = UDim2.new(0.1, 0, 0.6, 0)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.ZIndex = 7

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 10)
CloseCorner.Parent = CloseBtn

-- Контейнер вкладок (горизонтальные кнопки для мобилок)
local TabBar = Instance.new("Frame")
TabBar.Parent = MainFrame
TabBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
TabBar.BorderSizePixel = 0
TabBar.Position = UDim2.new(0, 0, 0, 55)
TabBar.Size = UDim2.new(1, 0, 0, 42)

-- Скроллируемые вкладки
local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Parent = TabBar
TabScroll.BackgroundTransparency = 1
TabScroll.BorderSizePixel = 0
TabScroll.Size = UDim2.new(1, 0, 1, 0)
TabScroll.ScrollBarThickness = 2
TabScroll.ScrollBarImageColor3 = Color3.fromRGB(255, 105, 180)
TabScroll.CanvasSize = UDim2.new(2.5, 0, 0, 0)
TabScroll.ScrollingDirection = Enum.ScrollingDirection.X

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Parent = TabScroll
TabListLayout.FillDirection = Enum.FillDirection.Horizontal
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabListLayout.Padding = UDim.new(0, 4)

-- Контент
local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 0, 0, 97)
ContentFrame.Size = UDim2.new(1, 0, 1, -97)

local Pages = {}
local PageNames = {"Главная", "Игрок", "Животные", "Телепорты", "Ферма", "Визуал", "Мир", "Настройки"}

for i, name in ipairs(PageNames) do
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Parent = ContentFrame
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.Size = UDim2.new(1, -10, 1, -10)
    Page.Position = UDim2.new(0, 5, 0, 5)
    Page.Visible = (i == 1)
    Page.ScrollBarThickness = 5
    Page.ScrollBarImageColor3 = Color3.fromRGB(255, 105, 180)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = Page
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    
    Pages[name] = Page
end

-- Создание кнопок вкладок
local tabButtons = {}
for i, name in ipairs(PageNames) do
    local Button = Instance.new("TextButton")
    Button.Name = name .. "Tab"
    Button.Parent = TabScroll
    Button.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(0, 100, 1, -6)
    Button.Position = UDim2.new(0, 4, 0, 3)
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextScaled = true
    Button.Font = Enum.Font.GothamSemibold
    Button.AutoButtonColor = false
    Button.LayoutOrder = i
    Button.ZIndex = 6
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Button
    
    Button.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do
            p.Visible = false
        end
        Pages[name].Visible = true
        
        for _, child in ipairs(TabScroll:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
            end
        end
        Button.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    end)
    
    if i == 1 then
        Button.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    end
    
    tabButtons[name] = Button
end

-- Функции создания элементов
local function CreateSection(page, title, order)
    local Section = Instance.new("Frame")
    Section.Parent = page
    Section.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    Section.BorderSizePixel = 0
    Section.Size = UDim2.new(1, 0, 0, 0)
    Section.AutomaticSize = Enum.AutomaticSize.Y
    Section.LayoutOrder = order
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = Section
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Parent = Section
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Size = UDim2.new(1, -12, 0, 28)
    TitleLabel.Position = UDim2.new(0, 6, 0, 4)
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Color3.fromRGB(255, 105, 180)
    TitleLabel.TextScaled = true
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    local ContentHolder = Instance.new("Frame")
    ContentHolder.Parent = Section
    ContentHolder.BackgroundTransparency = 1
    ContentHolder.BorderSizePixel = 0
    ContentHolder.Size = UDim2.new(1, -12, 0, 0)
    ContentHolder.Position = UDim2.new(0, 6, 0, 32)
    ContentHolder.AutomaticSize = Enum.AutomaticSize.Y
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = ContentHolder
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 5)
    
    return ContentHolder
end

local function CreateButton(parent, text, callback, order)
    local Button = Instance.new("TextButton")
    Button.Parent = parent
    Button.BackgroundColor3 = Color3.fromRGB(65, 65, 78)
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(1, 0, 0, 42)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextScaled = true
    Button.Font = Enum.Font.GothamMedium
    Button.LayoutOrder = order or 1
    Button.AutoButtonColor = false
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    return Button
end

local function CreateToggle(parent, text, default, callback, order)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Parent = parent
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(65, 65, 78)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Size = UDim2.new(1, 0, 0, 42)
    ToggleFrame.LayoutOrder = order or 1
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = ToggleFrame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = ToggleFrame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(0.62, 0, 1, 0)
    Label.Position = UDim2.new(0.04, 0, 0, 0)
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextScaled = true
    Label.Font = Enum.Font.GothamMedium
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Parent = ToggleFrame
    ToggleBtn.BackgroundColor3 = default and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 80, 80)
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Position = UDim2.new(0.76, 0, 0.2, 0)
    ToggleBtn.Size = UDim2.new(0.2, 0, 0.6, 0)
    ToggleBtn.Text = default and "ON" or "OFF"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.TextScaled = true
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.AutoButtonColor = false
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 15)
    ToggleCorner.Parent = ToggleBtn
    
    local enabled = default
    
    ToggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        ToggleBtn.BackgroundColor3 = enabled and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 80, 80)
        ToggleBtn.Text = enabled and "ON" or "OFF"
        callback(enabled)
    end)
    
    return ToggleFrame
end

local function CreateSlider(parent, text, min, max, default, callback, order)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Parent = parent
    SliderFrame.BackgroundColor3 = Color3.fromRGB(65, 65, 78)
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Size = UDim2.new(1, 0, 0, 60)
    SliderFrame.LayoutOrder = order or 1
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = SliderFrame
    
    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Parent = SliderFrame
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Size = UDim2.new(1, -10, 0, 22)
    SliderLabel.Position = UDim2.new(0, 5, 0, 2)
    SliderLabel.Text = text .. ": " .. default
    SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    SliderLabel.TextScaled = true
    SliderLabel.Font = Enum.Font.GothamMedium
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    local SliderBar = Instance.new("Frame")
    SliderBar.Parent = SliderFrame
    SliderBar.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    SliderBar.BorderSizePixel = 0
    SliderBar.Position = UDim2.new(0, 5, 0, 28)
    SliderBar.Size = UDim2.new(1, -45, 0, 22)
    
    local BarCorner = Instance.new("UICorner")
    BarCorner.CornerRadius = UDim.new(0, 11)
    BarCorner.Parent = SliderBar
    
    local Fill = Instance.new("Frame")
    Fill.Parent = SliderBar
    Fill.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    Fill.BorderSizePixel = 0
    Fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 11)
    FillCorner.Parent = Fill
    
    local SliderButton = Instance.new("TextButton")
    SliderButton.Parent = SliderBar
    SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderButton.BorderSizePixel = 0
    SliderButton.Size = UDim2.new(0, 24, 1.3, 0)
    SliderButton.Position = UDim2.new((default-min)/(max-min), -12, -0.15, 0)
    SliderButton.Text = ""
    SliderButton.AutoButtonColor = false
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 12)
    ButtonCorner.Parent = SliderButton
    
    local ValueBox = Instance.new("TextBox")
    ValueBox.Parent = SliderFrame
    ValueBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    ValueBox.BorderSizePixel = 0
    ValueBox.Position = UDim2.new(1, -35, 0, 28)
    ValueBox.Size = UDim2.new(0, 30, 0, 22)
    ValueBox.Text = tostring(default)
    ValueBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    ValueBox.TextScaled = true
    ValueBox.Font = Enum.Font.GothamMedium
    
    local function updateSlider(input)
        local val = tonumber(input)
        if val and val >= min and val <= max then
            local percent = (val - min) / (max - min)
            Fill.Size = UDim2.new(percent, 0, 1, 0)
            SliderButton.Position = UDim2.new(percent, -12, -0.15, 0)
            SliderLabel.Text = text .. ": " .. math.floor(val)
            ValueBox.Text = tostring(math.floor(val))
            callback(math.floor(val))
        end
    end
    
    local dragging = false
    
    SliderButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local mousePos = UserInputService:GetMouseLocation()
            local barPos = SliderBar.AbsolutePosition
            local barSize = SliderBar.AbsoluteSize
            local percent = math.clamp((mousePos.X - barPos.X) / barSize.X, 0, 1)
            local val = min + (max - min) * percent
            updateSlider(val)
        end
    end)
    
    ValueBox.FocusLost:Connect(function()
        updateSlider(ValueBox.Text)
    end)
    
    return SliderFrame
end

-- Мобильные кнопки управления полётом
local function CreateMobileFlyControls()
    local FlyControls = Instance.new("Frame")
    FlyControls.Name = "FlyControls"
    FlyControls.Parent = ScreenGui
    FlyControls.BackgroundTransparency = 1
    FlyControls.Position = UDim2.new(0, 0, 0.7, 0)
    FlyControls.Size = UDim2.new(1, 0, 0.3, 0)
    FlyControls.Visible = false
    
    -- Кнопка вверх
    local UpBtn = Instance.new("TextButton")
    UpBtn.Parent = FlyControls
    UpBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    UpBtn.BackgroundTransparency = 0.6
    UpBtn.BorderSizePixel = 0
    UpBtn.Position = UDim2.new(0.75, 0, 0.1, 0)
    UpBtn.Size = UDim2.new(0.2, 0, 0.25, 0)
    UpBtn.Text = "⬆️"
    UpBtn.TextScaled = true
    UpBtn.Font = Enum.Font.GothamBold
    
    local UpCorner = Instance.new("UICorner")
    UpCorner.CornerRadius = UDim.new(0, 15)
    UpCorner.Parent = UpBtn
    
    -- Кнопка вниз
    local DownBtn = Instance.new("TextButton")
    DownBtn.Parent = FlyControls
    DownBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    DownBtn.BackgroundTransparency = 0.6
    DownBtn.BorderSizePixel = 0
    DownBtn.Position = UDim2.new(0.75, 0, 0.65, 0)
    DownBtn.Size = UDim2.new(0.2, 0, 0.25, 0)
    DownBtn.Text = "⬇️"
    DownBtn.TextScaled = true
    DownBtn.Font = Enum.Font.GothamBold
    
    local DownCorner = Instance.new("UICorner")
    DownCorner.CornerRadius = UDim.new(0, 15)
    DownCorner.Parent = DownBtn
    
    -- Кнопка вперёд
    local ForwardBtn = Instance.new("TextButton")
    ForwardBtn.Parent = FlyControls
    ForwardBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    ForwardBtn.BackgroundTransparency = 0.6
    ForwardBtn.BorderSizePixel = 0
    ForwardBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
    ForwardBtn.Size = UDim2.new(0.15, 0, 0.3, 0)
    ForwardBtn.Text = "➡️"
    ForwardBtn.TextScaled = true
    ForwardBtn.Font = Enum.Font.GothamBold
    
    local ForwardCorner = Instance.new("UICorner")
    ForwardCorner.CornerRadius = UDim.new(0, 15)
    ForwardCorner.Parent = ForwardBtn
    
    return FlyControls, UpBtn, DownBtn, ForwardBtn
end

-- ====================== ЗАПОЛНЕНИЕ СТРАНИЦ ======================

-- ГЛАВНАЯ
local mainSection = CreateSection(Pages["Главная"], "🌟 Информация", 1)
local infoLabel = Instance.new("TextLabel")
infoLabel.Parent = mainSection
infoLabel.BackgroundTransparency = 1
infoLabel.Size = UDim2.new(1, 0, 0, 50)
infoLabel.Text = "👤 " .. player.Name .. "\n🎮 Animal Hospital\n📱 Mobile v2.1"
infoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
infoLabel.TextScaled = true
infoLabel.Font = Enum.Font.GothamMedium
infoLabel.TextWrapped = true
infoLabel.LayoutOrder = 1

local quickSection = CreateSection(Pages["Главная"], "⚡ Быстрые действия", 2)
CreateButton(quickSection, "📦 Все инструменты", function()
    pcall(function()
        local char = player.Character or player.CharacterAdded:Wait()
        for _, tool in ipairs(player.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                tool.Parent = char
            end
        end
    end)
end, 1)

CreateButton(quickSection, "💀 Респавн", function()
    pcall(function()
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.Health = 0
        end
    end)
end, 2)

CreateButton(quickSection, "🔄 Сбросить настройки", function()
    pcall(function()
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = 16
            char.Humanoid.JumpPower = 50
        end
        workspace.Gravity = 196.2
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Сброс", Text = "Настройки сброшены!", Duration = 2
        })
    end)
end, 3)

-- ИГРОК
local moveSection = CreateSection(Pages["Игрок"], "🏃 Движение", 1)
CreateSlider(moveSection, "Скорость", 16, 300, 16, function(val)
    pcall(function()
        local char = player.Character or player.CharacterAdded:Wait()
        local hum = char:WaitForChild("Humanoid")
        hum.WalkSpeed = val
    end)
end, 1)

CreateSlider(moveSection, "Прыжок", 50, 500, 50, function(val)
    pcall(function()
        local char = player.Character or player.CharacterAdded:Wait()
        local hum = char:WaitForChild("Humanoid")
        hum.JumpPower = val
    end)
end, 2)

CreateSlider(moveSection, "Гравитация", 10, 200, 196, function(val)
    workspace.Gravity = val / 100 * 196.2
end, 3)

local abilitySection = CreateSection(Pages["Игрок"], "💪 Способности", 2)

CreateToggle(abilitySection, "Noclip (сквозь стены)", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    local char = player.Character
                    if char then
                        for _, part in ipairs(char:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end)
                wait(0.1)
            end
        end)
    end
end, 1)

CreateToggle(abilitySection, "Бесконечный прыжок", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end)
                wait(0.05)
            end
        end)
    end
end, 2)

local flyControls, upBtn, downBtn, forwardBtn = CreateMobileFlyControls()

CreateToggle(abilitySection, "Режим полёта (моб.)", false, function(enabled)
    flyControls.Visible = enabled
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") then
                        char.Humanoid.PlatformStand = true
                        local root = char.HumanoidRootPart
                        local vel = Vector3.new(0, 0, 0)
                        
                        if forwardBtn:IsPressed() then
                            vel = workspace.CurrentCamera.CFrame.LookVector * 40
                        end
                        if upBtn:IsPressed() then
                            vel = vel + Vector3.new(0, 40, 0)
                        end
                        if downBtn:IsPressed() then
                            vel = vel - Vector3.new(0, 40, 0)
                        end
                        
                        root.Velocity = vel
                    end
                end)
                wait(0.05)
            end
            pcall(function()
                local char = player.Character
                if char and char:FindFirstChild("Humanoid") then
                    char.Humanoid.PlatformStand = false
                end
            end)
        end)
    end
end, 3)

CreateToggle(abilitySection, "Анти-АФК", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                    wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                end)
                wait(120)
            end
        end)
    end
end, 4)

-- ЖИВОТНЫЕ
local animalSection = CreateSection(Pages["Животные"], "🐱 Управление", 1)

CreateButton(animalSection, "❤️ Вылечить всех", function()
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChild("Health") then
                local health = obj.Health
                if health:IsA("NumberValue") or health:IsA("IntValue") then
                    health.Value = health:IsA("NumberValue") and 100 or 100
                end
            end
        end
    end)
end, 1)

CreateButton(animalSection, "🍖 Накормить всех", function()
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChild("Hunger") then
                local hunger = obj.Hunger
                if hunger:IsA("NumberValue") or hunger:IsA("IntValue") then
                    hunger.Value = 100
                end
            end
        end
    end)
end, 2)

CreateButton(animalSection, "😊 Осчастливить всех", function()
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChild("Happiness") then
                local happiness = obj.Happiness
                if happiness:IsA("NumberValue") or happiness:IsA("IntValue") then
                    happiness.Value = 100
                end
            end
        end
    end)
end, 3)

CreateButton(animalSection, "📦 Собрать к себе", function()
    pcall(function()
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local pos = char.HumanoidRootPart.Position
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj:FindFirstChild("Health") and not obj:FindFirstChild("Humanoid") then
                    obj:MoveTo(pos + Vector3.new(math.random(-3,3), 0, math.random(-3,3)))
                end
            end
        end
    end)
end, 4)

CreateButton(animalSection, "🔍 Подойти к ближайшему", function()
    pcall(function()
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local nearest = nil
            local minDist = math.huge
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj:FindFirstChild("Health") and not obj:FindFirstChild("Humanoid") then
                    if obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart then
                        local part = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
                        local dist = (part.Position - char.HumanoidRootPart.Position).Magnitude
                        if dist < minDist then
                            minDist = dist
                            nearest = part
                        end
                    end
                end
            end
            if nearest then
                char:MoveTo(nearest.Position)
            end
        end
    end)
end, 5)

-- ТЕЛЕПОРТЫ
local tpSection = CreateSection(Pages["Телепорты"], "📍 Локации", 1)

local teleports = {
    {"🏥 Вход", CFrame.new(0, 15, 50)},
    {"🐶 Собаки", CFrame.new(40, 15, 20)},
    {"🐱 Кошки", CFrame.new(-30, 15, -20)},
    {"🐴 Лошади", CFrame.new(70, 15, -40)},
    {"🏨 Операционная", CFrame.new(-50, 15, 30)},
    {"🌳 Парк", CFrame.new(90, 15, 90)},
    {"🏪 Магазин", CFrame.new(0, 15, -60)},
    {"🚿 Душ", CFrame.new(-20, 15, 60)}
}

for i, tp in ipairs(teleports) do
    CreateButton(tpSection, tp[1], function()
        pcall(function()
            local char = player.Character or player.CharacterAdded:Wait()
            if char and char:FindFirstChild("HumanoidRootPart") then
                char:MoveTo(tp[2].Position)
            end
        end)
    end, i)
end

-- ФЕРМА
local farmSection = CreateSection(Pages["Ферма"], "🚜 Автоферма", 1)

CreateToggle(farmSection, "Авто-лечение", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("ProximityPrompt") then
                            fireproximityprompt(obj)
                        end
                    end
                end)
                wait(0.3)
            end
        end)
    end
end, 1)

CreateToggle(farmSection, "Авто-сбор монет", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        for _, obj in ipairs(workspace:GetDescendants()) do
                            if obj.Name:lower():find("coin") or obj.Name:lower():find("money") or obj.Name:lower():find("gem") then
                                firetouchinterest(char.HumanoidRootPart, obj, 0)
                                firetouchinterest(char.HumanoidRootPart, obj, 1)
                            end
                        end
                    end
                end)
                wait(0.1)
            end
        end)
    end
end, 2)

CreateToggle(farmSection, "Авто-кормление", false, function(enabled)
    if enabled then
        spawn(function()
            while enabled do
                pcall(function
