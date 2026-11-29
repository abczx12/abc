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
getgenv().WeaponSwitch = false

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

-- ===== WEAPON SWITCH + FIRE =====
local E = ReplicatedStorage:WaitForChild("BridgeNet2"):WaitForChild("dataRemoteEvent")
local SKILL_CF = CFrame.new(2553.6962890625, 14.152761459350586, -48.642238616943359,
    0.53511494398117065, -3.6128271858615335e-06, 0.84477925300598145,
    7.1360173024004325e-06, 1, -2.4356927497137804e-07,
    -0.84477925300598145, 6.1586970332427882e-06, 0.53511494398117065)

local wSel = {}          -- {["Tên"]=true}
local wIdx = 1
local wSwitchDelay = 0.03
local wFireDelay = 0
local wSwitchAcc = 0
local wFireAcc = 0

RunService.RenderStepped:Connect(function(dt)
    if not getgenv().WeaponSwitch then return end
    wSwitchAcc = wSwitchAcc + dt
    wFireAcc = wFireAcc + dt

    -- Đổi weapon
    if wSwitchAcc >= wSwitchDelay then
        wSwitchAcc = 0
        local list = {}
        for _, t in ipairs(Player.Backpack:GetChildren()) do
            if t:IsA("Tool") and wSel[t.Name] then table.insert(list, t) end
        end
        if #list > 0 then
            wIdx = wIdx % #list + 1
            local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
            if hum then pcall(function() hum:EquipTool(list[wIdx]) end) end
        end
    end

    -- Fire skill (đúng cú pháp)
    if wFireDelay == 0 or wFireAcc >= wFireDelay then
        wFireAcc = 0
        pcall(function()
            E:FireServer({{"Skill", "A", SKILL_CF}, "\x03"})
        end)
    end
end)

-- ===== UI =====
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

-- ===== TAB WEAPON SWITCH =====
local WTab = Window:MakeTab({ Name = "Weapon Switch", Icon = "rbxassetid://80452964168019", PremiumOnly = false })

WTab:AddToggle({
    Name = "Bật Weapon Switch + Fire A",
    Default = false,
    Callback = function(v) getgenv().WeaponSwitch = v end
})

-- Lấy danh sách weapon
local weaponList = {}
for _, t in ipairs(Player.Backpack:GetChildren()) do
    if t:IsA("Tool") then table.insert(weaponList, t.Name) end
end
table.sort(weaponList)

-- Dropdown multi-select: callback trả về bảng {[name]=true}
local wDropdown = WTab:AddDropdown({
    Name = "Chọn weapon (chọn nhiều)",
    Options = weaponList,
    Default = {},
    Multi = true,
    Callback = function(selected)
        wSel = {}
        if type(selected) == "table" then
            for k, v in pairs(selected) do
                if type(k) == "string" and v then
                    wSel[k] = true
                elseif type(v) == "string" then
                    wSel[v] = true
                end
            end
        end
    end
})

WTab:AddButton({
    Name = "Làm mới danh sách weapon",
    Callback = function()
        local newList = {}
        for _, t in ipairs(Player.Backpack:GetChildren()) do
            if t:IsA("Tool") then table.insert(newList, t.Name) end
        end
        table.sort(newList)
        wDropdown:Refresh(newList)
    end
})

WTab:AddSlider({
    Name = "Tốc độ đổi weapon (giây)",
    Min = 0.01, Max = 0.5, Default = 0.03, Increment = 0.01,
    Callback = function(v) wSwitchDelay = v end
})

WTab:AddSlider({
    Name = "Tốc độ fire (0 = mỗi frame)",
    Min = 0, Max = 0.5, Default = 0, Increment = 0.01,
    Callback = function(v) wFireDelay = v end
})

OrionLib:Init()
