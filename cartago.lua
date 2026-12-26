--[[
========================================================
  Cartago816jkt
  Map   : Fisch
  Dev   : Tama
  Tema  : Merah Gelap
  Fitur : Auto Fish, Teleport Pulau, Server Menu,
          UI Bubble Effect, Minimize
========================================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ======================================================
-- 1. SCREENGUI UTAMA
-- ======================================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Cartago816jkt"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- ======================================================
-- 2. FRAME UTAMA (POJOK KIRI ATAS)
-- ======================================================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 230, 0, 360)
mainFrame.Position = UDim2.new(0, 12, 0, 12)
mainFrame.BackgroundColor3 = Color3.fromRGB(60, 8, 8)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(180, 20, 20)
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame

-- ======================================================
-- 3. HEADER (NAMA + DEV)
-- ======================================================
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 46)
header.BackgroundColor3 = Color3.fromRGB(90, 10, 10)
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -50, 0, 22)
title.Position = UDim2.new(0, 10, 0, 3)
title.BackgroundTransparency = 1
title.Text = "Cartago816jkt"
title.TextColor3 = Color3.fromRGB(255, 210, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local devLabel = Instance.new("TextLabel")
devLabel.Name = "DevLabel"
devLabel.Size = UDim2.new(1, -50, 0, 16)
devLabel.Position = UDim2.new(0, 10, 1, -18)
devLabel.BackgroundTransparency = 1
devLabel.Text = "Dev: Tama"
devLabel.TextColor3 = Color3.fromRGB(200, 120, 120)
devLabel.Font = Enum.Font.Gotham
devLabel.TextSize = 11
devLabel.TextXAlignment = Enum.TextXAlignment.Left
devLabel.Parent = header

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 28, 0, 28)
minimizeBtn.Position = UDim2.new(1, -34, 0, 9)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(140, 15, 15)
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 220, 220)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 16
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Parent = header
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 6)

-- ======================================================
-- 4. EFEK BUBBLE SAAT KLIK
-- ======================================================
local function createBubble(parent, x, y)
    local bubble = Instance.new("Frame")
    bubble.Size = UDim2.new(0, 6, 0, 6)
    bubble.Position = UDim2.new(0, x, 0, y)
    bubble.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
    bubble.BackgroundTransparency = 0.3
    bubble.BorderSizePixel = 0
    bubble.ZIndex = 50
    bubble.Parent = parent
    Instance.new("UICorner", bubble).CornerRadius = UDim.new(1, 0)

    local tween = TweenService:Create(bubble, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, x - 12, 0, y - 12),
        BackgroundTransparency = 1
    })
    tween:Play()
    tween.Completed:Connect(function()
        bubble:Destroy()
    end)
end

local function attachBubbleEffect(button)
    button.MouseButton1Click:Connect(function()
        local abs = button.AbsolutePosition
        local absSize = button.AbsoluteSize
        local parentAbs = mainFrame.AbsolutePosition
        for i = 1, 6 do
            local bx = (abs.X - parentAbs.X) + math.random(0, absSize.X)
            local by = (abs.Y - parentAbs.Y) + math.random(0, absSize.Y)
            createBubble(mainFrame, bx, by)
        end
    end)
end

-- ======================================================
-- 5. BODY & LIST LAYOUT
-- ======================================================
local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, -20, 1, -56)
body.Position = UDim2.new(0, 10, 0, 50)
body.BackgroundTransparency = 1
body.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = body

-- ======================================================
-- 6. FUNGSI PEMBUAT TOMBOL
-- ======================================================
local function createButton(text, order, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = color or Color3.fromRGB(120, 12, 12)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 225, 225)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.LayoutOrder = order
    btn.Parent = body
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(200, 30, 30)
    stroke.Thickness = 1
    stroke.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(160, 20, 20)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = color or Color3.fromRGB(120, 12, 12)}):Play()
    end)

    attachBubbleEffect(btn)
    return btn
end

-- ======================================================
-- 7. AUTO FISH + MINI GAME CONTROL
-- ======================================================
local autoFishEnabled = false
local autoFishConnection = nil

local function autoFishLoop()
    autoFishConnection = RunService.Heartbeat:Connect(function()
        if not autoFishEnabled then return end

        pcall(function()
            local minigame = playerGui:FindFirstChild("FishingMinigame", true)
            if not minigame then return end

            -- Kendalikan bar agar selalu di tengah
            local bar = minigame:FindFirstChild("Bar", true)
            if bar then
                bar.Position = UDim2.new(0.5, 0, bar.Position.Y.Scale, bar.Position.Y.Offset)
            end

            -- Pecahkan bubble
            for _, obj in ipairs(minigame:GetDescendants()) do
                if obj:IsA("Frame") and string.lower(obj.Name):find("bubble") then
                    local clicker = obj:FindFirstChildOfClass("TextButton")
                    if clicker then
                        clicker:Fire("MouseButton1Click")
                    end
                    if obj:IsA("TextButton") then
                        obj:Fire("MouseButton1Click")
                    end
                end
            end
        end)
    end)
end

local autoFishBtn = createButton("Auto Fish: OFF", 1)
autoFishBtn.MouseButton1Click:Connect(function()
    autoFishEnabled = not autoFishEnabled
    autoFishBtn.Text = "Auto Fish: " .. (autoFishEnabled and "ON" or "OFF")
    if autoFishEnabled then
        autoFishLoop()
    else
        if autoFishConnection then autoFishConnection:Disconnect() end
    end
end)

-- ======================================================
-- 8. TELEPORT PULAU
-- ======================================================
local islands = {
    {name = "Pulau Awal",       pos = Vector3.new(0, 5, 0)},
    {name = "Pulau Karang",     pos = Vector3.new(120, 5, 40)},
    {name = "Pulau Badai",      pos = Vector3.new(-200, 5, 150)},
    {name = "Pulau Es",         pos = Vector3.new(300, 5, -180)},
    {name = "Pulau Gunung",     pos = Vector3.new(-350, 5, -250)},
    {name = "Pulau Tenggelam",  pos = Vector3.new(80, 5, 400)},
}

local teleportToggle = createButton("Teleport Pulau ▼", 2, Color3.fromRGB(100, 10, 10))
teleportToggle.MouseButton1Click:Connect(function()
    teleportToggle.Text = teleportToggle.Text:find("▼") and "Teleport Pulau ▲" or "Teleport Pulau ▼"
end)

local teleportContainer = Instance.new("Frame")
teleportContainer.Name = "TeleportContainer"
teleportContainer.Size = UDim2.new(1, 0, 0, 0)
teleportContainer.BackgroundTransparency = 1
teleportContainer.LayoutOrder = 3
teleportContainer.Parent = body

local tpLayout = Instance.new("UIListLayout")
tpLayout.Padding = UDim.new(0, 4)
tpLayout.Parent = teleportContainer

local tpCount = 0
for _, island in ipairs(islands) do
    tpCount = tpCount + 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(80, 8, 8)
    btn.Text = "» " .. island.name
    btn.TextColor3 = Color3.fromRGB(255, 200, 200)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.LayoutOrder = tpCount
    btn.Parent = teleportContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    attachBubbleEffect(btn)

    btn.MouseButton1Click:Connect(function()
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(island.pos + Vector3.new(0, 3, 0))
        end
    end)
end

teleportContainer.Size = UDim2.new(1, 0, 0, tpCount * 32)

-- ======================================================
-- 9. SERVER MENU
-- ======================================================
local serverBtn = createButton("Server Menu", 4, Color3.fromRGB(90, 10, 10))

local serverPanel = Instance.new("Frame")
serverPanel.Name = "ServerPanel"
serverPanel.Size = UDim2.new(0, 260, 0, 300)
serverPanel.Position = UDim2.new(0, 250, 0, 60)
serverPanel.BackgroundColor3 = Color3.fromRGB(50, 6, 6)
serverPanel.Visible = false
serverPanel.Parent = screenGui
Instance.new("UICorner", serverPanel).CornerRadius = UDim.new(0, 10)

local spStroke = Instance.new("UIStroke")
spStroke.Color = Color3.fromRGB(180, 20, 20)
spStroke.Parent = serverPanel

local spTitle = Instance.new("TextLabel")
spTitle.Size = UDim2.new(1, 0, 0, 32)
spTitle.BackgroundColor3 = Color3.fromRGB(80, 10, 10)
spTitle.Text = "Server Menu"
spTitle.TextColor3 = Color3.fromRGB(255, 210, 210)
spTitle.Font = Enum.Font.GothamBold
spTitle.TextSize = 14
spTitle.Parent = serverPanel
Instance.new("UICorner", spTitle).CornerRadius = UDim.new(0, 10)

local spClose = Instance.new("TextButton")
spClose.Size = UDim2.new(0, 24, 0, 24)
spClose.Position = UDim2.new(1, -28, 0, 4)
spClose.BackgroundColor3 = Color3.fromRGB(140, 15, 15)
spClose.Text = "X"
spClose.TextColor3 = Color3.fromRGB(255, 220, 220)
spClose.Font = Enum.Font.GothamBold
spClose.BorderSizePixel = 0
spClose.Parent = spTitle
Instance.new("UICorner", spClose).CornerRadius = UDim.new(0, 5)

local spList = Instance.new("ScrollingFrame")
spList.Size = UDim2.new(1, -16, 1, -44)
spList.Position = UDim2.new(0, 8, 0, 38)
spList.BackgroundTransparency = 1
spList.BorderSizePixel = 0
spList.ScrollBarThickness = 4
spList.CanvasSize = UDim2.new(0, 0, 0, 0)
spList.Parent = serverPanel

local spLayout = Instance.new("UIListLayout")
spLayout.Padding = UDim.new(0, 4)
spLayout.Parent = spList

local function refreshServerList()
    for _, child in ipairs(spList:GetChildren()) do
        if child:IsA("TextLabel") then child:Destroy() end
    end

    local totalH = 0
    for _, plr in ipairs(Players:GetPlayers()) do
        local row = Instance.new("TextLabel")
        row.Size = UDim2.new(1, -6, 0, 26)
        row.BackgroundColor3 = Color3.fromRGB(70, 8, 8)
        row.Text = "• " .. plr.Name .. " (" .. plr.DisplayName .. ")"
        row.TextColor3 = Color3.fromRGB(255, 200, 200)
        row.Font = Enum.Font.Gotham
        row.TextSize = 12
        row.TextXAlignment = Enum.TextXAlignment.Left
        row.Parent = spList
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
        totalH = totalH + 30
    end
    spList.CanvasSize = UDim2.new(0, 0, 0, totalH)
end

serverBtn.MouseButton1Click:Connect(function()
    serverPanel.Visible = not serverPanel.Visible
    if serverPanel.Visible then refreshServerList() end
end)
spClose.MouseButton1Click:Connect(function() serverPanel.Visible = false end)

Players.PlayerAdded:Connect(function()
    if serverPanel.Visible then refreshServerList() end
end)
Players.PlayerRemoving:Connect(function()
    if serverPanel.Visible then refreshServerList() end
end)

-- ======================================================
-- 10. MINIMIZE
-- ======================================================
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    mainFrame.Size = minimized and UDim2.new(0, 230, 0, 46) or UDim2.new(0, 230, 0, 360)
    minimizeBtn.Text = minimized and "+" or "—"
end)

-- ======================================================
-- 11. API EKSTERNAL
-- ======================================================
_G.Cartago816jkt = {
    setAutoFish = function(v)
        autoFishEnabled = v
        autoFishBtn.Text = "Auto Fish: " .. (v and "ON" or "OFF")
    end,
    teleportTo = function(islandName)
        for _, isl in ipairs(islands) do
            if isl.name == islandName then
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.CFrame = CFrame.new(isl.pos)
                end
            end
        end
    end
}

print("[Cartago816jkt] Loaded. Dev: Tama")