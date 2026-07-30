local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Tr1xCheatGui"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Константы позиций и размеров
local TARGET_SIZE = UDim2.new(0, 520, 0, 420)
local TARGET_POS = UDim2.new(0.5, -260, 0.5, -210)
local HIDDEN_SIZE = UDim2.new(0, 0, 0, 0)
local HIDDEN_POS = UDim2.new(0.5, 0, 0.5, 0)

local MainMenu = Instance.new("Frame")
MainMenu.Name = "MainMenu"
MainMenu.Size = HIDDEN_SIZE
MainMenu.Position = HIDDEN_POS
MainMenu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainMenu.BorderSizePixel = 0
MainMenu.Active = true
MainMenu.Draggable = true
MainMenu.Visible = true
MainMenu.ClipsDescendants = true
MainMenu.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainMenu

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 3
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Parent = MainMenu

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -50, 0, 40)
Title.Position = UDim2.new(0, 15, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "Alien Ranch script. By: Tr1x"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainMenu

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 18
CloseButton.Parent = MainMenu

local Navigation = Instance.new("Frame")
Navigation.Name = "Navigation"
Navigation.Size = UDim2.new(0, 140, 1, -55)
Navigation.Position = UDim2.new(0, 10, 0, 45)
Navigation.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
Navigation.BorderSizePixel = 0
Navigation.Parent = MainMenu

local NavCorner = Instance.new("UICorner")
NavCorner.CornerRadius = UDim.new(0, 8)
NavCorner.Parent = Navigation

local NavLayout = Instance.new("UIListLayout")
NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
NavLayout.Padding = UDim.new(0, 5)
NavLayout.Parent = Navigation

local NavPadding = Instance.new("UIPadding")
NavPadding.PaddingTop = UDim.new(0, 5)
NavPadding.PaddingLeft = UDim.new(0, 5)
NavPadding.PaddingRight = UDim.new(0, 5)
NavPadding.Parent = Navigation

local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.new(1, -170, 1, -55)
ContentArea.Position = UDim2.new(0, 160, 0, 45)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainMenu

local OpenButton = Instance.new("ImageButton")
OpenButton.Name = "OpenButton"
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Position = UDim2.new(0, 15, 0, 15)
OpenButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
OpenButton.Image = "rbxassetid://88911451083054"
OpenButton.Visible = false
OpenButton.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(1, 0)
OpenCorner.Parent = OpenButton

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Thickness = 2
OpenStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
OpenStroke.Parent = OpenButton

-- Переливающийся радужный UIStroke
task.spawn(function()
    local hue = 0
    while true do
        hue = (hue + 1) % 360
        local color = Color3.fromHSV(hue / 360, 1, 1)
        UIStroke.Color = color
        OpenStroke.Color = color
        task.wait(0.05)
    end
end)

local isTweening = false

-- Красивые функции открытия и закрытия
local function toggleMenu(show)
    if isTweening then return end
    isTweening = true
    
    if show then
        MainMenu.Size = HIDDEN_SIZE
        MainMenu.Position = HIDDEN_POS
        MainMenu.Visible = true
        OpenButton.Visible = false
        
        local tweenSize = TweenService:Create(MainMenu, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = TARGET_SIZE})
        local tweenPos = TweenService:Create(MainMenu, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = TARGET_POS})
        
        tweenSize:Play()
        tweenPos:Play()
        
        tweenSize.Completed:Connect(function()
            isTweening = false
        end)
    else
        local tweenSize = TweenService:Create(MainMenu, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = HIDDEN_SIZE})
        local tweenPos = TweenService:Create(MainMenu, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Position = HIDDEN_POS})
        
        tweenSize:Play()
        tweenPos:Play()
        
        tweenSize.Completed:Connect(function()
            MainMenu.Visible = false
            OpenButton.Visible = true
            isTweening = false
        end)
    end
end

-- Первый вылет (Intro Animation)
local function playIntroAnimation()
    isTweening = true
    MainMenu.Size = HIDDEN_SIZE
    MainMenu.Position = HIDDEN_POS
    MainMenu.Visible = true
    
    local tweenSize = TweenService:Create(MainMenu, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = TARGET_SIZE})
    local tweenPos = TweenService:Create(MainMenu, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = TARGET_POS})
    
    tweenSize:Play()
    tweenPos:Play()
    
    tweenSize.Completed:Connect(function()
        isTweening = false
    end)
end

CloseButton.MouseButton1Click:Connect(function()
    toggleMenu(false)
end)

OpenButton.MouseButton1Click:Connect(function()
    toggleMenu(true)
end)

local tabs = {}
local tabButtons = {}

local function createTab(tabName)
    local tabFrame = Instance.new("ScrollingFrame")
    tabFrame.Name = tabName .. "Tab"
    tabFrame.Size = UDim2.new(1, 0, 1, 0)
    tabFrame.BackgroundTransparency = 1
    tabFrame.ScrollBarThickness = 4
    tabFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
    tabFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabFrame.Visible = false
    tabFrame.Parent = ContentArea
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 8)
    listLayout.Parent = tabFrame
    
    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        local extraPadding = (tabName == "Other") and 60 or 10
        tabFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + extraPadding)
    end)
    
    local tabBtn = Instance.new("TextButton")
    tabBtn.Name = tabName .. "Btn"
    tabBtn.Size = UDim2.new(1, 0, 0, 32)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tabBtn.Text = tabName
    tabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.TextSize = 13
    tabBtn.BorderSizePixel = 0
    tabBtn.Parent = Navigation
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = tabBtn
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do t.Visible = false end
        for _, b in pairs(tabButtons) do 
            b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            b.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        tabFrame.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    
    tabs[tabName] = tabFrame
    tabButtons[tabName] = tabBtn
    
    if #tabButtons == 1 or tabName == "chams" then
        tabFrame.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
    
    return tabFrame
end

local chamsTab = createTab("chams")
local teleportTab = createTab("Teleport")
local otherTab = createTab("Other")

local toggles = {
    KillAura = false,
    Chams = false,
    GunAim = false,
    InstantInteract = false,
    AutoMoney = false,
    Noclip = false,
    AutoMilk = false,
    AutoGiveMilk = false,
    MoreMilkCow = false,
    AntiLag = false
}

local milkObjectsCache = {}
local originalMilkSettings = {}

local function cacheMilkObjects()
    table.clear(milkObjectsCache)
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "Milk" then
            table.insert(milkObjectsCache, v)
            if not originalMilkSettings[v] then
                originalMilkSettings[v] = {
                    Transparency = v.Transparency,
                    Size = v.Size,
                    CanCollide = v.CanCollide
                }
            end
        end
    end
end

Workspace.DescendantAdded:Connect(function(v)
    if v:IsA("BasePart") and v.Name == "Milk" then
        table.insert(milkObjectsCache, v)
        if not originalMilkSettings[v] then
            originalMilkSettings[v] = {
                Transparency = v.Transparency,
                Size = v.Size,
                CanCollide = v.CanCollide
            }
        end
        if toggles.AutoGiveMilk then
            v.Transparency = 1
            v.Size = Vector3.new(300, 300, 300)
            v.CanCollide = false
        end
    end
end)

local function updateAutoGiveMilkState(state)
    if #milkObjectsCache == 0 then cacheMilkObjects() end
    for _, v in ipairs(milkObjectsCache) do
        if v.Parent then
            if state then
                v.Transparency = 1
                v.Size = Vector3.new(300, 300, 300)
                v.CanCollide = false
            else
                local orig = originalMilkSettings[v]
                if orig then
                    v.Transparency = orig.Transparency
                    v.Size = orig.Size
                    v.CanCollide = orig.CanCollide
                end
            end
        end
    end
end

local function createMenuButton(text, isToggle, toggleKey, container, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    btn.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        if isToggle then
            toggles[toggleKey] = not toggles[toggleKey]
            if toggles[toggleKey] then
                btn.BackgroundColor3 = Color3.fromRGB(50, 120, 50)
            else
                btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            end
            if callback then callback(toggles[toggleKey]) end
        else
            if callback then callback() end
        end
    end)
    return btn
end

local function createSpeedInput(container)
    local baseFrame = Instance.new("Frame")
    baseFrame.Size = UDim2.new(1, -6, 0, 35)
    baseFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    baseFrame.BorderSizePixel = 0
    baseFrame.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = baseFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "Player speed"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = baseFrame
    
    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(0.35, -10, 0, 25)
    textBox.Position = UDim2.new(0.65, 0, 0.5, -12)
    textBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    textBox.Text = "16"
    textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 14
    textBox.ClearTextOnFocus = false
    textBox.Parent = baseFrame
    
    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 4)
    boxCorner.Parent = textBox
    
    local targetSpeed = 16
    
    textBox.FocusLost:Connect(function()
        local num = tonumber(textBox.Text)
        if num then
            targetSpeed = num
        else
            textBox.Text = tostring(targetSpeed)
        end
    end)
    
    RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = targetSpeed
        end
    end)
end

local function teleportTo(coords)
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = CFrame.new(coords)
    end
end

-- Вкладка: CHAMS
createMenuButton("Alien chams", true, "Chams", chamsTab, function(state)
    if not state then
        for _, v in ipairs(Workspace:GetDescendants()) do
            local hl = v:FindFirstChild("Tr1xHighlight")
            if hl then hl:Destroy() end
        end
    end
end)

-- Вкладка: TELEPORT
createMenuButton("TP Milk Machine", false, nil, teleportTab, function()
    teleportTo(Vector3.new(-65.55909729003906, 10.084904670715332, 144.30551147460938))
end)

createMenuButton("TP Plot with cow", false, nil, teleportTab, function()
    teleportTo(Vector3.new(67.47659301757812, 5.250847816467285, 88.8986587524414))
end)

createMenuButton("TP to Cow NPC", false, nil, teleportTab, function()
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Cow" then
            local hrp = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChild("Torso") or v:FindFirstChildWhichIsA("BasePart")
            if hrp then
                teleportTo(hrp.Position + Vector3.new(0, 3, 0))
                break
            end
        end
    end
end)

createMenuButton("TP Safe zone", false, nil, teleportTab, function()
    teleportTo(Vector3.new(192.99176025390625, 48.58350372314453, 28.302072525024414))
end)

local alienCache = {}
local originalAlienSettings = {}

local function updateAlienCache()
    table.clear(alienCache)
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and string.find(v.Name, "Alien") and v.Name ~= LocalPlayer.Name then
            local hrp = v:FindFirstChild("HumanoidRootPart")
            if hrp then
                table.insert(alienCache, hrp)
                if not originalAlienSettings[hrp] then
                    originalAlienSettings[hrp] = {
                        Size = hrp.Size,
                        Transparency = hrp.Transparency,
                        CanCollide = hrp.CanCollide
                    }
                end
            end
        end
    end
end

Workspace.DescendantAdded:Connect(function(v)
    if v:IsA("Model") and string.find(v.Name, "Alien") and v.Name ~= LocalPlayer.Name then
        task.wait(0.1)
        local hrp = v:FindFirstChild("HumanoidRootPart")
        if hrp then
            table.insert(alienCache, hrp)
            if not originalAlienSettings[hrp] then
                originalAlienSettings[hrp] = {
                    Size = hrp.Size,
                    Transparency = hrp.Transparency,
                    CanCollide = hrp.CanCollide
                }
            end
            if toggles.KillAura then
                hrp.Size = Vector3.new(2000, 2000, 2000)
                hrp.Transparency = 1
                hrp.CanCollide = false
            end
        end
    end
end)

-- Вкладка: OTHER
createMenuButton("Kill aura", true, "KillAura", otherTab, function(state)
    updateAlienCache()
    for _, hrp in ipairs(alienCache) do
        if hrp.Parent then
            if state then
                hrp.Size = Vector3.new(2000, 2000, 2000)
                hrp.Transparency = 1
                hrp.CanCollide = false
            else
                local orig = originalAlienSettings[hrp]
                if orig then
                    hrp.Size = orig.Size
                    hrp.Transparency = orig.Transparency
                    hrp.CanCollide = orig.CanCollide
                end
            end
        end
    end
end)

createMenuButton("Gun aim", true, "GunAim", otherTab, nil)
createMenuButton("Instant interact", true, "InstantInteract", otherTab, nil)

local moneyPrompts = {}
local originalPromptSettings = {}

local function checkAndAddPrompt(object)
    if object:IsA("ProximityPrompt") then
        local parent = object.Parent
        if parent then
            local nameLower = parent.Name:lower()
            if nameLower:find("money") or nameLower:find("cash") or nameLower:find("coin") then
                if not originalPromptSettings[object] then
                    originalPromptSettings[object] = {
                        MaxActivationDistance = object.MaxActivationDistance,
                        RequiresLineOfSight = object.RequiresLineOfSight,
                        HoldDuration = object.HoldDuration
                    }
                end
                if toggles.AutoMoney then
                    object.MaxActivationDistance = 999999
                    object.RequiresLineOfSight = false
                    object.HoldDuration = 0
                end
                moneyPrompts[object] = true
            end
        end
    end
end

local startingDescendants = Workspace:GetDescendants()
for i = 1, #startingDescendants do
    checkAndAddPrompt(startingDescendants[i])
end

Workspace.DescendantAdded:Connect(checkAndAddPrompt)

Workspace.DescendantRemoving:Connect(function(object)
    if moneyPrompts[object] then 
        moneyPrompts[object] = nil 
    end
    if originalPromptSettings[object] then
        originalPromptSettings[object] = nil
    end
end)

RunService.Heartbeat:Connect(function()
    if toggles.AutoMoney then
        for prompt in pairs(moneyPrompts) do
            if prompt.Parent and prompt.Enabled then
                prompt:InputHoldBegin()
                prompt:InputHoldEnd()
            else
                moneyPrompts[prompt] = nil
            end
        end
    end
end)

createMenuButton("Auto collect money", true, "AutoMoney", otherTab, function(state)
    if state then
        for prompt in pairs(moneyPrompts) do
            if prompt.Parent then
                prompt.MaxActivationDistance = 999999
                prompt.RequiresLineOfSight = false
                prompt.HoldDuration = 0
            end
        end
    else
        for prompt, settings in pairs(originalPromptSettings) do
            if prompt.Parent then
                prompt.MaxActivationDistance = settings.MaxActivationDistance
                prompt.RequiresLineOfSight = settings.RequiresLineOfSight
                prompt.HoldDuration = settings.HoldDuration
            end
        end
    end
end)

local isMilking = false

local function handleToolEquip(object)
    if toggles.AutoMilk and not isMilking and object:IsA("Tool") and object.Name:lower() == "bucket" then
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            isMilking = true
            local savedPosition = hrp.Position

            hrp.CFrame = CFrame.new(-65.47198486328125, 10.084904670715332, 144.2410430908203)
            task.wait(0.1)

            for i = 1, 10 do
                for _, prompt in ipairs(Workspace:GetDescendants()) do
                    if prompt:IsA("ProximityPrompt") and (prompt.ObjectText == "Pour Milk" or prompt.ActionText == "Pour Milk") then
                        fireproximityprompt(prompt)
                    end
                end
                task.wait(0.01)
            end

            task.wait(0.1)

            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = CFrame.new(savedPosition)
            end
            isMilking = false
        end
    end
end

LocalPlayer.CharacterAdded:Connect(function(char)
    char.ChildAdded:Connect(handleToolEquip)
end)

if LocalPlayer.Character then
    LocalPlayer.Character.ChildAdded:Connect(handleToolEquip)
end

createMenuButton("Auto milk machine", true, "AutoMilk", otherTab, nil)
createMenuButton("Auto give milk", true, "AutoGiveMilk", otherTab, function(state)
    updateAutoGiveMilkState(state)
end)
createMenuButton("More milk from a cow", true, "MoreMilkCow", otherTab, nil)

createSpeedInput(otherTab)

createMenuButton("Noclip", true, "Noclip", otherTab, nil)

-- Кнопка Anti lag
local originalLightingSettings = {}
createMenuButton("Anti lag", true, "AntiLag", otherTab, function(state)
    if state then
        originalLightingSettings.GlobalShadows = Lighting.GlobalShadows
        originalLightingSettings.OutdoorAmbient = Lighting.OutdoorAmbient
        
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(135, 135, 135)
        
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("PostEffect") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
                v.Enabled = false
            elseif v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.CastShadow = false
            end
        end
    else
        if originalLightingSettings.GlobalShadows ~= nil then
            Lighting.GlobalShadows = originalLightingSettings.GlobalShadows
            Lighting.OutdoorAmbient = originalLightingSettings.OutdoorAmbient
        end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("PostEffect") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
                v.Enabled = true
            end
        end
    end
end)

local function getClosestAlien()
    local closest = nil
    local dist = math.huge
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    
    if #alienCache == 0 then updateAlienCache() end
    for _, targetHrp in ipairs(alienCache) do
        if targetHrp.Parent then
            local d = (targetHrp.Position - hrp.Position).Magnitude
            if d < dist then
                closest = targetHrp
                dist = d
            end
        end
    end
    return closest
end

RunService.Stepped:Connect(function()
    if toggles.Noclip then
        local char = LocalPlayer.Character
        if char then
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then
                    v.CanCollide = false
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if toggles.MoreMilkCow then
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            for _, prompt in ipairs(Workspace:GetDescendants()) do
                if prompt:IsA("ProximityPrompt") and (prompt.ObjectText == "Milk" or prompt.ActionText == "Milk") then
                    local pPart = prompt.Parent and (prompt.Parent:IsA("BasePart") and prompt.Parent or prompt.Parent:FindFirstChildWhichIsA("BasePart"))
                    if pPart then
                        if (pPart.Position - hrp.Position).Magnitude <= 25 then
                            fireproximityprompt(prompt)
                        end
                    end
                end
            end
        end
    end
end)

-- Потоковый цикл для Chams
task.spawn(function()
    while true do
        task.wait(1.5)
        if toggles.Chams then
            if #alienCache == 0 then updateAlienCache() end
            for _, hrp in ipairs(alienCache) do
                local v = hrp.Parent
                if v and not v:FindFirstChild("Tr1xHighlight") then
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "Tr1xHighlight"
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    highlight.FillTransparency = 0.5
                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    highlight.OutlineTransparency = 0
                    highlight.Adornee = v
                    highlight.Parent = v
                end
            end
        end
    end
end)

ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
    if toggles.InstantInteract then
        fireproximityprompt(prompt)
    end
end)

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
local oldIndex = mt.__index
setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    if toggles.GunAim and (method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" or method == "Raycast") then
        local target = getClosestAlien()
        if target then
            if method == "Raycast" then
                local origin = args[1]
                local direction = (target.Position - origin).Unit * 5000
                args[2] = direction
                return oldNamecall(self, unpack(args))
            else
                local origin = args[1].Origin
                local direction = (target.Position - origin).Unit * 5000
                args[1] = Ray.new(origin, direction)
                return oldNamecall(self, unpack(args))
            end
        end
    end
    
    return oldNamecall(self, ...)
end)

mt.__index = newcclosure(function(self, key)
    if toggles.GunAim and key == "Hit" and self:IsA("Mouse") then
        local target = getClosestAlien()
        if target then
            return target.CFrame
        end
    end
    return oldIndex(self, key)
end)

setreadonly(mt, true)

-- Запуск вступительной интро-анимации
playIntroAnimation()
