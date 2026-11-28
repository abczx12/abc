local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Khanhdzaii/orionlib/refs/heads/main/orionlib"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local VIM = game:GetService("VirtualInputManager")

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
            pcall(function()
                InvEvent:InvokeServer("Remove", "Von Soul", 1)
            end)
            task.wait(0.1)
            pcall(function()
                fireclickdetector(SummonCD)
            end)
            task.wait(getgenv().NoDelay and 0.1 or 0.5)
        else
            task.wait(0.2)
        end
    end
end)

-- ===== 3 CFrame =====
local CF1 = CFrame.new(-2060.6479492188, 26.142910003662, 2637.7836914062,
    -0.99999558925629, 6.4915070652205e-08, -0.0029651173390448,
    6.5263165538454e-08, 1, -1.1729915883052e-07,
    -0.0029651173390448, 1.1749215644841e-07, 0.99999558925629)

local CF2 = CFrame.new(-1737.6739501953, 26.154876708984, 2608.1638183594,
    -0.99383300542831, 7.106355087716e-11, 0.11088709533215,
    -1.398079655518e-11, 1, -7.6616785138484e-10,
    0.11088709533215, 7.6299316864592e-10, 0.99383300542831)

local CF3 = CFrame.new(-500.1474609375, -4.9536194801331, -2437.4338378906,
    0.48730021715164, -1.3525095710065e-06, 0.87323451042175,
    2.648394456628e-06, 1, 7.0938988017133e-08,
    0.87323451042175, -2.2781007373851e-06, -0.48730021715164)

-- Click góc dưới bên TRÁI (tránh nút Roblox góc trên trái + UI hub)
local function click()
    local vp = workspace.CurrentCamera.ViewportSize
    local x, y = 80, vp.Y - 80
    VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
    VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function teleTo(cf)
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = cf end
end

local busy3 = false

-- Loop farm CF1 <-> CF2
task.spawn(function()
    local i = 1
    while true do
        if getgenv().AutoFarm12 and not busy3 then
            teleTo((i == 1) and CF1 or CF2)
            i = (i == 1) and 2 or 1
            task.wait(0.2)
            click()
            task.wait(0.3)
        else
            task.wait(0.2)
        end
    end
end)

-- Loop CF3: 5 phút ra 10s
task.spawn(function()
    while true do
        task.wait(300)
        if getgenv().AutoFarm3 then
            busy3 = true
            teleTo(CF3)
            local t = 0
            while t < 10 do
                task.wait(0.5)
                click()
                t = t + 0.5
            end
            busy3 = false
        end
    end
end)

-- ===== UI =====
local Window = OrionLib:MakeWindow({
    Name = "System Control",
    HidePremium = false,
    SaveConfig = false,
    IntroEnabled = false
})

local MainTab = Window:MakeTab({
    Name = "Main",
    Icon = "rbxassetid://80452964168019",
    PremiumOnly = false
})

MainTab:AddToggle({
    Name = "Auto Spawn (Von Soul)",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().AutoSpawn = v end
})

MainTab:AddToggle({
    Name = "Auto Farm CF1 + CF2",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().AutoFarm12 = v end
})

MainTab:AddToggle({
    Name = "Auto Farm CF3 (5 phút/lần, 10s)",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().AutoFarm3 = v end
})

MainTab:AddToggle({
    Name = "Auto Random",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().AutoRandom = v end
})

task.spawn(function()
    while true do
        if getgenv().AutoRandom then
            pcall(function()
                ReplicatedStorage.System.RandomItem:FireServer(5)
            end)
            task.wait(getgenv().NoDelay and 0 or DelayTime)
        else
            task.wait(0.2)
        end
    end
end)

MainTab:AddToggle({
    Name = "Auto Store",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().AutoStore = v end
})

task.spawn(function()
    while true do
        if getgenv().AutoStore then
            for _, tool in pairs(Player.Backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    pcall(function()
                        ReplicatedStorage.System.Inv.Inventory:InvokeServer("Add", tool.Name)
                    end)
                end
            end
            task.wait(getgenv().NoDelay and 0 or 2)
        else
            task.wait(0.5)
        end
    end
end)

MainTab:AddToggle({
    Name = "No Delay",
    Default = false,
    Icon = "rbxassetid://80452964168019",
    Callback = function(v) getgenv().NoDelay = v end
})

OrionLib:Init()