local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Khanhdzaii/orionlib/refs/heads/main/orionlib"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local VIM = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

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

-- ===== UI WEAPON SWITCH (script riêng, ẩn ban đầu) =====
local P = Player
local E = ReplicatedStorage:WaitForChild("BridgeNet2"):WaitForChild("dataRemoteEvent")
local RS = RunService
local WCF = CFrame.new(2553.6962890625, 14.152761459350586, -48.642238616943359,
    0.53511494398117065, -3.6128271858615335e-06, 0.84477925300598145,
    7.1360173024004325e-06, 1, -2.4356927497137804e-07,
    -0.84477925300598145, 6.1586970332427882e-06, 0.53511494398117065)
local WA = {{"Skill", "A", WCF}, "\x03"}
local wSel, wRun, wIdx, wSw, wFt, wSA, wFA = {}, false, 1, 0.03, 0, 0, 0

local wg = Instance.new("ScreenGui", game.CoreGui)
wg.ResetOnSpawn = false
wg.Enabled = false

local wm = Instance.new("Frame", wg)
wm.Size = UDim2.new(0, 240, 0, 460)
wm.Position = UDim2.new(0, 30, 0, 30)
wm.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
wm.Active = true
wm.Draggable = true
Instance.new("UICorner", wm).CornerRadius = UDim.new(0, 12)

local wsc = Instance.new("ScrollingFrame", wm)
wsc.Size = UDim2.new(1, -20, 0, 220)
wsc.Position = UDim2.new(0, 10, 0, 10)
wsc.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
wsc.BorderSizePixel = 0
wsc.AutomaticCanvasSize = Enum.AutomaticSize.Y
Instance.new("UICorner", wsc).CornerRadius = UDim.new(0, 8)
Instance.new("UIListLayout", wsc).Padding = UDim.new(0, 4)

local wb1 = Instance.new("TextBox", wm)
wb1.Size = UDim2.new(1, -20, 0, 30)
wb1.Position = UDim2.new(0, 10, 0, 240)
wb1.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
wb1.TextColor3 = Color3.new(1, 1, 1)
wb1.PlaceholderText = "Tốc độ đổi weapon (0.03)"
wb1.Text = "0.03"
Instance.new("UICorner", wb1).CornerRadius = UDim.new(0, 6)
wb1.FocusLost:Connect(function() local v = tonumber(wb1.Text) if v and v > 0 then wSw = v end end)

local wb2 = Instance.new("TextBox", wm)
wb2.Size = UDim2.new(1, -20, 0, 30)
wb2.Position = UDim2.new(0, 10, 0, 276)
wb2.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
wb2.TextColor3 = Color3.new(1, 1, 1)
wb2.PlaceholderText = "Tốc độ fire (0=mỗi frame)"
wb2.Text = "0"
Instance.new("UICorner", wb2).CornerRadius = UDim.new(0, 6)
wb2.FocusLost:Connect(function() local v = tonumber(wb2.Text) if v and v >= 0 then wFt = v end end)

local wtg = Instance.new("TextButton", wm)
wtg.Size = UDim2.new(1, -20, 0, 36)
wtg.Position = UDim2.new(0, 10, 0, 316)
wtg.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
wtg.TextColor3 = Color3.new(1, 1, 1)
wtg.Font = Enum.Font.GothamBold
wtg.Text = "BẬT"
Instance.new("UICorner", wtg).CornerRadius = UDim.new(0, 8)

local wrf = Instance.new("TextButton", wm)
wrf.Size = UDim2.new(1, -20, 0, 28)
wrf.Position = UDim2.new(0, 10, 0, 358)
wrf.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
wrf.TextColor3 = Color3.new(1, 1, 1)
wrf.Font = Enum.Font.Gotham
wrf.TextSize = 11
wrf.Text = "Làm mới"
Instance.new("UICorner", wrf).CornerRadius = UDim.new(0, 8)

local function wBuild()
    for _, c in ipairs(wsc:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local w = {}
    for _, t in ipairs(P.Backpack:GetChildren()) do if t:IsA("Tool") then table.insert(w, t.Name) end end
    table.sort(w)
    for _, n in ipairs(w) do
        local x = Instance.new("TextButton", wsc)
        x.Size = UDim2.new(1, -12, 0, 30)
        x.BackgroundColor3 = wSel[n] and Color3.fromRGB(60, 120, 60) or Color3.fromRGB(45, 45, 65)
        x.TextColor3 = wSel[n] and Color3.fromRGB(180, 255, 180) or Color3.fromRGB(200, 200, 200)
        x.Font = Enum.Font.Gotham
        x.TextSize = 12
        x.Text = (wSel[n] and "✔ " or "○ ") .. n
        x.TextXAlignment = Enum.TextXAlignment.Left
        Instance.new("UICorner", x).CornerRadius = UDim.new(0, 6)
        x.MouseButton1Click:Connect(function()
            wSel[n] = not wSel[n] or nil
            x.BackgroundColor3 = wSel[n] and Color3.fromRGB(60, 120, 60) or Color3.fromRGB(45, 45, 65)
            x.TextColor3 = wSel[n] and Color3.fromRGB(180, 255, 180) or Color3.fromRGB(200, 200, 200)
            x.Text = (wSel[n] and "✔ " or "○ ") .. n
        end)
    end
end

wrf.MouseButton1Click:Connect(wBuild)

RS.RenderStepped:Connect(function(dt)
    if not wRun then return end
    wSA = wSA + dt
    wFA = wFA + dt
    if wSA >= wSw then
        wSA = 0
        local l = {}
        for _, t in ipairs(P.Backpack:GetChildren()) do
            if t:IsA("Tool") and wSel[t.Name] then table.insert(l, t) end
        end
        if #l > 0 then
            wIdx = wIdx % #l + 1
            local h = P.Character and P.Character:FindFirstChildOfClass("Humanoid")
            if h then pcall(function() h:EquipTool(l[wIdx]) end) end
        end
    end
    if wFt == 0 or wFA >= wFt then
        wFA = 0
        pcall(function() E:FireServer(WA) end)
    end
end)

wtg.MouseButton1Click:Connect(function()
    wRun = not wRun
    wtg.Text = wRun and "TẮT" or "BẬT"
    wtg.BackgroundColor3 = wRun and Color3.fromRGB(170, 0, 0) or Color3.fromRGB(0, 150, 0)
end)

task.wait(1) wBuild()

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

-- Tab Weapon Switch: nút bật/tắt UI riêng
local WTab = Window:MakeTab({ Name = "Weapon Switch", Icon = "rbxassetid://80452964168019", PremiumOnly = false })

WTab:AddButton({
    Name = "Hiện / Ẩn UI Weapon Switch",
    Icon = "rbxassetid://80452964168019",
    Callback = function()
        wg.Enabled = not wg.Enabled
    end
})

OrionLib:Init()
