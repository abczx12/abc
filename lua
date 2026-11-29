local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Khanhdzaii/orionlib/refs/heads/main/orionlib"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local VIM = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

getgenv().AutoSpawn = false
getgenv().AutoFarm12 = false
getgenv().AutoFarm3 = false
getgenv().AutoRandom = false
getgenv().AutoStore = false
getgenv().NoDelay = false

local DelayTime = 1

-- ===== AUTO SPAWN =====
local InvEvent = ReplicatedStorage.System.Inv.Inventory
local SummonCD = workspace.NPC.SummonVon.ClickDetector
task.spawn(function()
    while true do
        if getgenv().AutoSpawn then
            pcall(function() InvEvent:InvokeServer("Remove", "Von Soul", 1) end)
            task.wait(0.1)
            pcall(function() fireclickdetector(SummonCD) end)
            task.wait(getgenv().NoDelay and 0.1 or 0.5)
        else task.wait(0.2) end
    end
end)

-- ===== 3 CFrame =====
local CF1 = CFrame.new(-1741.7321777344, 26.451496124268, 2590.5322265625,
    -0.99733400344849, -5.023154153605e-05, -0.072971396148205,
    -0.00012295518536121, 0.99999952316284, 0.00099211290944368,
    -0.072971306741238, -0.00099844019860029, 0.99733352661133)
local CF2 = CFrame.new(-2056.7302246094, 26.116451263428, 2621.8850097656,
    -0.99733936786652, -1.5410567357321e-05, 0.072898305952549,
    -1.7126121747424e-05, 1, -2.2908472601557e-05,
    0.072898305952549, 2.4095987100736e-05, 0.99733936786652)
local CF3 = CFrame.new(-375.57299804688, 10.579166412354, -2428.896484375,
    0.93634176254272, 3.7168370909058e-05, 0.35108980536461,
    -4.3651951273205e-05, 1, 1.0552218554949e-05,
    0.35108980536461, 2.520623820601e-05, -0.93634176254272)

local function click()
    local vp = workspace.CurrentCamera.ViewportSize
    VIM:SendMouseButtonEvent(80, vp.Y - 80, 0, true, game, 0)
    VIM:SendMouseButtonEvent(80, vp.Y - 80, 0, false, game, 0)
end
local function teleTo(cf)
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = cf end
end

local busy3 = false
task.spawn(function()
    local i = 1
    while true do
        if getgenv().AutoFarm12 and not busy3 then
            teleTo((i == 1) and CF1 or CF2)
            i = (i == 1) and 2 or 1
            task.wait(0.2) click() task.wait(0.3)
        else task.wait(0.2) end
    end
end)
task.spawn(function()
    while true do
        task.wait(300)
        if getgenv().AutoFarm3 then
            busy3 = true teleTo(CF3)
            local t = 0
            while t < 10 do task.wait(0.5) click() t = t + 0.5 end
            busy3 = false
        end
    end
end)

-- ===== WEAPON SWITCH (UI đẹp) =====
local WS_Remote = ReplicatedStorage:WaitForChild("BridgeNet2"):WaitForChild("dataRemoteEvent")
local WS_CF = CFrame.new(2553.6962890625, 14.152761459350586, -48.642238616943359,
    0.53511494398117065, -3.6128271858615335e-06, 0.84477925300598145,
    7.1360173024004325e-06, 1, -2.4356927497137804e-07,
    -0.84477925300598145, 6.1586970332427882e-06, 0.53511494398117065)

local wsSel = {}
local wsRun = false
local wsIdx = 1
local wsSwitchDelay = 0.03
local wsFireDelay = 0
local wsSwitchAcc = 0
local wsFireAcc = 0

-- Màu theme Orion
local CLR_BG = Color3.fromRGB(25, 25, 35)
local CLR_PANEL = Color3.fromRGB(35, 35, 48)
local CLR_ITEM = Color3.fromRGB(45, 45, 60)
local CLR_ITEM_SEL = Color3.fromRGB(60, 130, 70)
local CLR_ACCENT = Color3.fromRGB(0, 170, 120)
local CLR_DANGER = Color3.fromRGB(200, 50, 60)
local CLR_TEXT = Color3.fromRGB(240, 240, 245)
local CLR_SUB = Color3.fromRGB(160, 160, 180)

local wsGui = Instance.new("ScreenGui", game.CoreGui)
wsGui.ResetOnSpawn = false
wsGui.Enabled = false

-- Frame chính (to hơn)
local wsFrame = Instance.new("Frame", wsGui)
wsFrame.Size = UDim2.new(0, 340, 0, 520)
wsFrame.Position = UDim2.new(0.5, -170, 0.5, -260)
wsFrame.BackgroundColor3 = CLR_BG
wsFrame.BorderSizePixel = 0
wsFrame.Active = true
wsFrame.Draggable = true
Instance.new("UICorner", wsFrame).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", wsFrame)
stroke.Color = Color3.fromRGB(70, 70, 100)
stroke.Thickness = 1.5
stroke.Transparency = 0.3

-- Tiêu đề
local header = Instance.new("Frame", wsFrame)
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = CLR_PANEL
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local headerFix = Instance.new("Frame", header)
headerFix.Size = UDim2.new(1, 0, 0, 20)
headerFix.Position = UDim2.new(0, 0, 1, -20)
headerFix.BackgroundColor3 = CLR_PANEL
headerFix.BorderSizePixel = 0

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "⚔️  WEAPON SWITCH"
title.TextColor3 = CLR_TEXT
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left

-- Thanh trạng thái
local status = Instance.new("Frame", wsFrame)
status.Size = UDim2.new(1, -30, 0, 3)
status.Position = UDim2.new(0, 15, 0, 52)
status.BackgroundColor3 = CLR_ACCENT
status.BorderSizePixel = 0
Instance.new("UICorner", status).CornerRadius = UDim.new(1, 0)

-- Scroll danh sách weapon
local scrollLabel = Instance.new("TextLabel", wsFrame)
scrollLabel.Size = UDim2.new(1, -30, 0, 20)
scrollLabel.Position = UDim2.new(0, 15, 0, 62)
scrollLabel.BackgroundTransparency = 1
scrollLabel.Text = "DANH SÁCH WEAPON"
scrollLabel.TextColor3 = CLR_SUB
scrollLabel.Font = Enum.Font.GothamBold
scrollLabel.TextSize = 11
scrollLabel.TextXAlignment = Enum.TextXAlignment.Left

local wsScroll = Instance.new("ScrollingFrame", wsFrame)
wsScroll.Size = UDim2.new(1, -30, 0, 230)
wsScroll.Position = UDim2.new(0, 15, 0, 85)
wsScroll.BackgroundColor3 = CLR_PANEL
wsScroll.BorderSizePixel = 0
wsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
wsScroll.ScrollBarThickness = 6
wsScroll.ScrollBarImageColor3 = CLR_ACCENT
wsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Instance.new("UICorner", wsScroll).CornerRadius = UDim.new(0, 10)
local pad = Instance.new("UIPadding", wsScroll)
pad.PaddingTop = UDim.new(0, 8)
pad.PaddingBottom = UDim.new(0, 8)
pad.PaddingLeft = UDim.new(0, 8)
pad.PaddingRight = UDim.new(0, 8)
local listLayout = Instance.new("UIListLayout", wsScroll)
listLayout.Padding = UDim.new(0, 5)

-- Nhãn tốc độ
local function makeLabel(text, y)
    local l = Instance.new("TextLabel", wsFrame)
    l.Size = UDim2.new(1, -30, 0, 18)
    l.Position = UDim2.new(0, 15, 0, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = CLR_SUB
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    return l
end

makeLabel("TỐC ĐỘ ĐỔI WEAPON (GIÂY)", 325)

local wsBox1 = Instance.new("TextBox", wsFrame)
wsBox1.Size = UDim2.new(1, -30, 0, 36)
wsBox1.Position = UDim2.new(0, 15, 0, 345)
wsBox1.BackgroundColor3 = CLR_PANEL
wsBox1.TextColor3 = CLR_TEXT
wsBox1.Font = Enum.Font.Gotham
wsBox1.TextSize = 14
wsBox1.PlaceholderText = "0.03"
wsBox1.Text = "0.03"
wsBox1.ClearTextOnFocus = false
Instance.new("UICorner", wsBox1).CornerRadius = UDim.new(0, 8)
local b1s = Instance.new("UIStroke", wsBox1)
b1s.Color = Color3.fromRGB(60, 60, 85)
b1s.Thickness = 1
wsBox1.FocusLost:Connect(function()
    local v = tonumber(wsBox1.Text)
    if v and v > 0 then wsSwitchDelay = v b1s.Color = CLR_ACCENT end
    task.delay(0.5, function() b1s.Color = Color3.fromRGB(60, 60, 85) end)
end)

makeLabel("TỐC ĐỘ FIRE (0 = MỖI FRAME)", 390)

local wsBox2 = Instance.new("TextBox", wsFrame)
wsBox2.Size = UDim2.new(1, -30, 0, 36)
wsBox2.Position = UDim2.new(0, 15, 0, 410)
wsBox2.BackgroundColor3 = CLR_PANEL
wsBox2.TextColor3 = CLR_TEXT
wsBox2.Font = Enum.Font.Gotham
wsBox2.TextSize = 14
wsBox2.PlaceholderText = "0"
wsBox2.Text = "0"
wsBox2.ClearTextOnFocus = false
Instance.new("UICorner", wsBox2).CornerRadius = UDim.new(0, 8)
local b2s = Instance.new("UIStroke", wsBox2)
b2s.Color = Color3.fromRGB(60, 60, 85)
b2s.Thickness = 1
wsBox2.FocusLost:Connect(function()
    local v = tonumber(wsBox2.Text)
    if v and v >= 0 then wsFireDelay = v b2s.Color = CLR_ACCENT end
    task.delay(0.5, function() b2s.Color = Color3.fromRGB(60, 60, 85) end)
end)

-- Nút BẬT/TẮT
local wsToggle = Instance.new("TextButton", wsFrame)
wsToggle.Size = UDim2.new(1, -30, 0, 44)
wsToggle.Position = UDim2.new(0, 15, 0, 460)
wsToggle.BackgroundColor3 = CLR_ACCENT
wsToggle.TextColor3 = Color3.new(1, 1, 1)
wsToggle.Font = Enum.Font.GothamBold
wsToggle.TextSize = 15
wsToggle.Text = "▶  BẬT"
wsToggle.AutoButtonColor = false
Instance.new("UICorner", wsToggle).CornerRadius = UDim.new(0, 10)

wsToggle.MouseEnter:Connect(function()
    TweenService:Create(wsToggle, TweenInfo.new(0.15), {BackgroundColor3 = wsRun and Color3.fromRGB(230, 70, 80) or Color3.fromRGB(0, 200, 150)}):Play()
end)
wsToggle.MouseLeave:Connect(function()
    TweenService:Create(wsToggle, TweenInfo.new(0.15), {BackgroundColor3 = wsRun and CLR_DANGER or CLR_ACCENT}):Play()
end)

-- Nút làm mới (nhỏ, góc phải tiêu đề)
local wsRefresh = Instance.new("TextButton", header)
wsRefresh.Size = UDim2.new(0, 36, 0, 30)
wsRefresh.Position = UDim2.new(1, -46, 0, 10)
wsRefresh.BackgroundColor3 = CLR_ITEM
wsRefresh.TextColor3 = CLR_TEXT
wsRefresh.Font = Enum.Font.GothamBold
wsRefresh.TextSize = 16
wsRefresh.Text = "↻"
wsRefresh.AutoButtonColor = false
Instance.new("UICorner", wsRefresh).CornerRadius = UDim.new(0, 8)

wsRefresh.MouseEnter:Connect(function()
    TweenService:Create(wsRefresh, TweenInfo.new(0.15), {BackgroundColor3 = CLR_ACCENT}):Play()
end)
wsRefresh.MouseLeave:Connect(function()
    TweenService:Create(wsRefresh, TweenInfo.new(0.15), {BackgroundColor3 = CLR_ITEM}):Play()
end)

-- Hàm tạo item weapon
local function wsBuild()
    for _, c in ipairs(wsScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local w = {}
    for _, t in ipairs(Player.Backpack:GetChildren()) do if t:IsA("Tool") then table.insert(w, t.Name) end end
    table.sort(w)
    
    if #w == 0 then
        local empty = Instance.new("TextLabel", wsScroll)
        empty.Size = UDim2.new(1, -16, 0, 40)
        empty.BackgroundTransparency = 1
        empty.Text = "Không có weapon nào"
        empty.TextColor3 = CLR_SUB
        empty.Font = Enum.Font.Gotham
        empty.TextSize = 13
        return
    end
    
    for _, n in ipairs(w) do
        local x = Instance.new("TextButton", wsScroll)
        x.Size = UDim2.new(1, -8, 0, 36)
        x.BackgroundColor3 = wsSel[n] and CLR_ITEM_SEL or CLR_ITEM
        x.TextColor3 = wsSel[n] and Color3.fromRGB(200, 255, 200) or CLR_TEXT
        x.Font = Enum.Font.GothamSemibold
        x.TextSize = 13
        x.Text = (wsSel[n] and "  ✔   " or "  ○   ") .. n
        x.TextXAlignment = Enum.TextXAlignment.Left
        x.AutoButtonColor = false
        Instance.new("UICorner", x).CornerRadius = UDim.new(0, 7)
        
        x.MouseEnter:Connect(function()
            if not wsSel[n] then
                TweenService:Create(x, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(60, 60, 85)}):Play()
            end
        end)
        x.MouseLeave:Connect(function()
            if not wsSel[n] then
                TweenService:Create(x, TweenInfo.new(0.12), {BackgroundColor3 = CLR_ITEM}):Play()
            end
        end)
        
        x.MouseButton1Click:Connect(function()
            wsSel[n] = not wsSel[n] or nil
            TweenService:Create(x, TweenInfo.new(0.15), {
                BackgroundColor3 = wsSel[n] and CLR_ITEM_SEL or CLR_ITEM
            }):Play()
            x.TextColor3 = wsSel[n] and Color3.fromRGB(200, 255, 200) or CLR_TEXT
            x.Text = (wsSel[n] and "  ✔   " or "  ○   ") .. n
        end)
    end
end

wsRefresh.MouseButton1Click:Connect(function()
    wsBuild()
    TweenService:Create(wsRefresh, TweenInfo.new(0.1), {Size = UDim2.new(0, 32, 0, 26)}):Play()
    task.delay(0.1, function()
        TweenService:Create(wsRefresh, TweenInfo.new(0.15), {Size = UDim2.new(0, 36, 0, 30)}):Play()
    end)
end)

-- Logic fire + switch
RunService.RenderStepped:Connect(function(dt)
    if not wsRun then return end
    wsSwitchAcc = wsSwitchAcc + dt
    wsFireAcc = wsFireAcc + dt

    if wsSwitchAcc >= wsSwitchDelay then
        wsSwitchAcc = 0
        local l = {}
        for _, t in ipairs(Player.Backpack:GetChildren()) do
            if t:IsA("Tool") and wsSel[t.Name] then table.insert(l, t) end
        end
        if #l > 0 then
            wsIdx = wsIdx % #l + 1
            local h = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
            if h then pcall(function() h:EquipTool(l[wsIdx]) end) end
        end
    end

    if wsFireDelay == 0 or wsFireAcc >= wsFireDelay then
        wsFireAcc = 0
        pcall(function()
            WS_Remote:FireServer({{"Skill", "A", WS_CF}, "\x03"})
        end)
    end
end)

wsToggle.MouseButton1Click:Connect(function()
    wsRun = not wsRun
    if wsRun then
        wsToggle.Text = "⏸  TẮT"
        wsToggle.BackgroundColor3 = CLR_DANGER
        status.BackgroundColor3 = Color3.fromRGB(80, 220, 100)
    else
        wsToggle.Text = "▶  BẬT"
        wsToggle.BackgroundColor3 = CLR_ACCENT
        status.BackgroundColor3 = CLR_DANGER
    end
end)

task.wait(1) wsBuild()

-- ===== ORION HUB =====
local Window = OrionLib:MakeWindow({
    Name = "Jood Piece | 国王 🐢",
    HidePremium = false,
    SaveConfig = false,
    IntroEnabled = false
})

local MainTab = Window:MakeTab({ Name = "Main", Icon = "rbxassetid://80452964168019", PremiumOnly = false })

MainTab:AddToggle({ Name = "Auto Spawn (Von Soul)", Default = false, Callback = function(v) getgenv().AutoSpawn = v end })
MainTab:AddToggle({ Name = "Auto Farm CF1 + CF2", Default = false, Callback = function(v) getgenv().AutoFarm12 = v end })
MainTab:AddToggle({ Name = "Auto Farm CF3 (5 phút/lần, 10s)", Default = false, Callback = function(v) getgenv().AutoFarm3 = v end })
MainTab:AddToggle({ Name = "Auto Random", Default = false, Callback = function(v) getgenv().AutoRandom = v end })

task.spawn(function()
    while true do
        if getgenv().AutoRandom then
            pcall(function() ReplicatedStorage.System.RandomItem:FireServer(5) end)
            task.wait(getgenv().NoDelay and 0 or DelayTime)
        else task.wait(0.2) end
    end
end)

MainTab:AddToggle({ Name = "Auto Store", Default = false, Callback = function(v) getgenv().AutoStore = v end })
task.spawn(function()
    while true do
        if getgenv().AutoStore then
            for _, tool in pairs(Player.Backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    pcall(function() ReplicatedStorage.System.Inv.Inventory:InvokeServer("Add", tool.Name) end)
                end
            end
            task.wait(getgenv().NoDelay and 0 or 2)
        else task.wait(0.5) end
    end
end)

MainTab:AddToggle({ Name = "No Delay", Default = false, Callback = function(v) getgenv().NoDelay = v end })

local WTab = Window:MakeTab({ Name = "Weapon Switch", Icon = "rbxassetid://80452964168019", PremiumOnly = false })
WTab:AddButton({
    Name = "Hiện / Ẩn UI Weapon Switch",
    Icon = "rbxassetid://80452964168019",
    Callback = function() wsGui.Enabled = not wsGui.Enabled end
})

OrionLib:Init()
