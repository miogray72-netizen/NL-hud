-- ============================================================
-- NL HUB x NHATCO OBSIDIAN GLASS UI - FULL COMPLETE EDITION
-- Sea 1 (Lv. 1 - 750) | Kaitun 1-Click | M1Remote(1) | Server Tab
-- ============================================================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    TweenService = game:GetService("TweenService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    UserInputService = game:GetService("UserInputService"),
    HttpService = game:GetService("HttpService"),
    VirtualUser = game:GetService("VirtualUser"),
    TeleportService = game:GetService("TeleportService"),
    Lighting = game:GetService("Lighting"),
    Stats = game:GetService("Stats"),
    CoreGui = game:GetService("CoreGui"),
}

local okVIM, VIM = pcall(function()
    return game:GetService("VirtualInputManager")
end)
Services.VirtualInputManager = okVIM and VIM or nil

while not Services.Players.LocalPlayer do
    task.wait(0.1)
end

local LocalPlayer = Services.Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 15)
local RemotesFolder = Services.ReplicatedStorage:FindFirstChild("Remotes") or Services.ReplicatedStorage:WaitForChild("Remotes", 15)
local EnemiesFolder = workspace:FindFirstChild("Enemies")
local SessionStartTime = os.clock()

local Constants = {
    CONFIG_FILE = "NLHub_Chillkid_Config.json",
    AUTOEXEC_FILE = "NLHub_AutoExec_State.json",
    OPEN_MENU_ICON = "rbxassetid://80472688402943",
    DONATE_LINK_URL = "https://ko-fi.com/chillkid",
    DONATE_QR_URL = "https://i.imgur.com/your-qr-code.png",
    DISCORD_LINK = "https://discord.gg/7vzVYYPYst",
}

-- ==========================================
-- 1. DỮ LIỆU & CẤU HÌNH MẶC ĐỊNH CHO NGƯỜI MỚI
-- ==========================================
local DataTables = {
    WeaponTypes = { "Melee", "Blox Fruit", "Sword", "Gun" },
    MoveModes = { "Tween", "Teleport" },
    RotateModes = { "Xoay vòng tròn", "Xoay từng góc" },
    BodyPostures = { "Đứng", "Nằm" },
    LegendaryAndMythicalFruits = {
        ["Dragon-Dragon"] = true, ["Leopard-Leopard"] = true, ["Dough-Dough"] = true,
        ["Soul-Soul"] = true, ["Venom-Venom"] = true, ["Shadow-Shadow"] = true,
        ["Control-Control"] = true, ["Gravity-Gravity"] = true, ["Paw-Paw"] = true,
        ["Rumble-Rumble"] = true, ["Bird: Phoenix"] = true, ["String-String"] = true,
        ["Human: Buddha"] = true, ["Quake-Quake"] = true, ["Love-Love"] = true,
        ["Portal-Portal"] = true, ["Spider-Spider"] = true, ["Sound-Sound"] = true,
        ["Pain-Pain"] = true, ["Blizzard-Blizzard"] = true, ["Mammoth-Mammoth"] = true,
        ["T-Rex-T-Rex"] = true, ["Kitsune-Kitsune"] = true, ["Gas-Gas"] = true, ["Yeti-Yeti"] = true,
    },
    AllFruitsList = {
        "Dragon-Dragon", "Leopard-Leopard", "Dough-Dough", "Soul-Soul", "Venom-Venom",
        "Shadow-Shadow", "Control-Control", "Gravity-Gravity", "Paw-Paw",
        "Rumble-Rumble", "Bird: Phoenix", "String-String", "Human: Buddha",
        "Quake-Quake", "Door-Door", "Magma-Magma", "Barrier-Barrier",
        "Rubber-Rubber", "Love-Love", "Light-Light", "Diamond-Diamond",
        "Revive-Revive", "Dark-Dark", "Sand-Sand", "Ice-Ice",
        "Bird: Falcon", "Flame-Flame", "Spike-Spike", "Smoke-Smoke",
        "Bomb-Bomb", "Spring-Spring", "Chop-Chop", "Spin-Spin", "Kilo-Kilo"
    },
    Sea1BossList = {
        "Tất cả Boss Sea 1",
        "The Saw", "Bobby", "Yeti", "Mob Leader", "Vice Admiral",
        "Saber Expert", "Warden", "Chief Warden", "Swan",
        "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg"
    },
    Sea1MeleeProgression = {
        { Name = "Black Leg", Display = "Võ Chân Đen (Black Leg)", Price = 150000, MasteryTarget = 300, NPC = CFrame.new(-981, 14, 4050) },
        { Name = "Electric", Display = "Võ Điện (Electric)", Price = 500000, MasteryTarget = 300, NPC = CFrame.new(-5380, 14, -2148) },
        { Name = "Water Kung Fu", Display = "Võ Người Cá (Karate)", Price = 750000, MasteryTarget = 300, NPC = CFrame.new(61580, 19, 1420) },
    },
    Sea1BuyItems = {
        { Id = "Geppo", Name = "Nhảy Không Trung (Geppo)", Type = "Teacher", Arg = "Geppo", Price = 10000, NPC = CFrame.new(1386, 87, -1298) },
        { Id = "Buso", Name = "Haki Vũ Trang (Buso)", Type = "Teacher", Arg = "Buso", Price = 25000, NPC = CFrame.new(1386, 87, -1298) },
        { Id = "FlashStep", Name = "Dịch Chuyển (FlashStep)", Type = "Teacher", Arg = "FlashStep", Price = 100000, NPC = CFrame.new(1386, 87, -1298) },
        { Id = "Black Cape", Name = "Áo Choàng Đen", Type = "CommF", Cmd = "BuyItem", Arg = "Black Cape", Price = 50000, NPC = CFrame.new(-4840, 718, -2621) },
        { Id = "KenTalk", Name = "Haki Quan Sát (Ken)", Type = "Ken", Cmd = "KenTalk", Arg = "Buy", Price = 750000, NPC = CFrame.new(-4628, 866, -1931) },
        { Id = "Tomoe Ring", Name = "Nhẫn Tomoe", Type = "CommF", Cmd = "BuyItem", Arg = "Tomoe Ring", Price = 500000, NPC = CFrame.new(5256, 39, 4050) },
        { Id = "Soul Cane", Name = "Gậy Linh Hồn (Soul Cane)", Type = "CommF", Cmd = "BuyItem", Arg = "Soul Cane", Price = 750000, NPC = CFrame.new(-5316, 12, 8517) },
        { Id = "Bisento", Name = "Đại Đao Bisento", Type = "CommF", Cmd = "BuyItem", Arg = "Bisento", Price = 1000000, NPC = CFrame.new(-7903, 5636, -1412) },
    },
    Sea1Codes = {
        "KITT_RESET", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro",
        "Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "fudd10_v2", "SUB2GAMERROBOT_EXP1",
        "Sub2NoobMaster123", "Sub2Daigrock", "Axiore", "TantaiGaming", "StrawHatMaine",
        "Sub2OfficialNoobie", "Fudd10", "Bignews", "TheGreatAce"
    },
    Sea1Quests = {
        { Min = 1,   Max = 9,   Mob = "Bandit",              QuestName = "BanditQuest1",   QuestLevel = 1, NPC = CFrame.new(1059, 16, 1546),     Spawn = CFrame.new(1145, 17, 1634) },
        { Min = 10,  Max = 14,  Mob = "Monkey",              QuestName = "JungleQuest",    QuestLevel = 1, NPC = CFrame.new(-1599, 37, 153),     Spawn = CFrame.new(-1443, 62, 14) },
        { Min = 15,  Max = 29,  Mob = "Gorilla",             QuestName = "JungleQuest",    QuestLevel = 2, NPC = CFrame.new(-1599, 37, 153),     Spawn = CFrame.new(-1142, 40, -515) },
        { Min = 30,  Max = 39,  Mob = "Pirate",              QuestName = "BuggyQuest1",    QuestLevel = 1, NPC = CFrame.new(-1140, 5, 3829),     Spawn = CFrame.new(-1103, 13, 3896) },
        { Min = 40,  Max = 59,  Mob = "Brute",               QuestName = "BuggyQuest1",    QuestLevel = 2, NPC = CFrame.new(-1140, 5, 3829),     Spawn = CFrame.new(-1145, 15, 4350) },
        { Min = 60,  Max = 74,  Mob = "Desert Bandit",       QuestName = "DesertQuest",    QuestLevel = 1, NPC = CFrame.new(894, 6, 4390),       Spawn = CFrame.new(932, 7, 4484) },
        { Min = 75,  Max = 89,  Mob = "Desert Officer",      QuestName = "DesertQuest",    QuestLevel = 2, NPC = CFrame.new(894, 6, 4390),       Spawn = CFrame.new(1572, 10, 4373) },
        { Min = 90,  Max = 99,  Mob = "Snow Bandit",         QuestName = "SnowQuest",      QuestLevel = 1, NPC = CFrame.new(1386, 87, -1298),    Spawn = CFrame.new(1289, 105, -1442) },
        { Min = 100, Max = 119, Mob = "Snowman",             QuestName = "SnowQuest",      QuestLevel = 2, NPC = CFrame.new(1386, 87, -1298),    Spawn = CFrame.new(1189, 105, -1410) },
        { Min = 120, Max = 149, Mob = "Chief Petty Officer", QuestName = "MarineQuest2",   QuestLevel = 1, NPC = CFrame.new(-5035, 29, 4326),    Spawn = CFrame.new(-4855, 23, 4308) },
        { Min = 150, Max = 174, Mob = "Sky Bandit",          QuestName = "SkyQuest",       QuestLevel = 1, NPC = CFrame.new(-4840, 718, -2621),  Spawn = CFrame.new(-4970, 295, -2890) },
        { Min = 175, Max = 249, Mob = "Dark Master",         QuestName = "SkyQuest",       QuestLevel = 2, NPC = CFrame.new(-4840, 718, -2621),  Spawn = CFrame.new(-5220, 391, -2278) },
        { Min = 250, Max = 274, Mob = "Toga Warrior",        QuestName = "ColosseumQuest", QuestLevel = 1, NPC = CFrame.new(-1577, 7, -2984),    Spawn = CFrame.new(-1770, 8, -2776) },
        { Min = 275, Max = 299, Mob = "Gladiator",           QuestName = "ColosseumQuest", QuestLevel = 2, NPC = CFrame.new(-1577, 7, -2984),    Spawn = CFrame.new(-1292, 8, -3250) },
        { Min = 300, Max = 324, Mob = "Military Soldier",    QuestName = "MagmaQuest",     QuestLevel = 1, NPC = CFrame.new(-5316, 12, 8517),    Spawn = CFrame.new(-5363, 41, 8548) },
        { Min = 325, Max = 374, Mob = "Military Spy",        QuestName = "MagmaQuest",     QuestLevel = 2, NPC = CFrame.new(-5316, 12, 8517),    Spawn = CFrame.new(-5787, 75, 8820) },
        { Min = 375, Max = 399, Mob = "Fishman Warrior",     QuestName = "FishmanQuest",   QuestLevel = 1, NPC = CFrame.new(61122, 18, 1569),    Spawn = CFrame.new(60844, 18, 1560) },
        { Min = 400, Max = 449, Mob = "Fishman Commando",    QuestName = "FishmanQuest",   QuestLevel = 2, NPC = CFrame.new(61122, 18, 1569),    Spawn = CFrame.new(61891, 18, 1470) },
        { Min = 450, Max = 474, Mob = "God's Guard",         QuestName = "SkyExp1Quest",   QuestLevel = 1, NPC = CFrame.new(-4722, 845, -1954),  Spawn = CFrame.new(-4628, 866, -1931) },
        { Min = 475, Max = 524, Mob = "Shanda",              QuestName = "SkyExp1Quest",   QuestLevel = 2, NPC = CFrame.new(-7861, 5545, -381),  Spawn = CFrame.new(-7685, 5567, -502) },
        { Min = 525, Max = 549, Mob = "Royal Squad",         QuestName = "SkyExp2Quest",   QuestLevel = 1, NPC = CFrame.new(-7903, 5636, -1412), Spawn = CFrame.new(-7654, 5637, -1407) },
        { Min = 550, Max = 624, Mob = "Royal Soldier",       QuestName = "SkyExp2Quest",   QuestLevel = 2, NPC = CFrame.new(-7903, 5636, -1412), Spawn = CFrame.new(-7828, 5606, -1744) },
        { Min = 625, Max = 649, Mob = "Galley Pirate",       QuestName = "FountainQuest",  QuestLevel = 1, NPC = CFrame.new(5256, 39, 4050),     Spawn = CFrame.new(5589, 45, 3996) },
        { Min = 650, Max = 750, Mob = "Galley Captain",      QuestName = "FountainQuest",  QuestLevel = 2, NPC = CFrame.new(5256, 39, 4050),     Spawn = CFrame.new(5649, 39, 4936) },
    },
}

local function GetDefaultConfig()
    return {
        KaitunEnabled = false,
        KaitunStatus = "Sẵn sàng",
        AutoFarmLevel = false,
        AutoFarmChest = false,
        AutoFarmBoss = false,
        AutoSaberPuzzle = false,
        SurroundingCombat = false,
        AutoTeleFruits = false,
        SelectedStockFruit = "Dragon-Dragon",
        AttackEnabled = false,
        AutoClickEnabled = false,
        MultiHitEnabled = true,
        MaxHitMobs = 6,
        HitStepDelay = 0.08,
        AutoEquip = true,
        RemoteQuest = true,
        SelectedWeaponType = "Melee",
        MoveMode = "Tween",
        RotateEnabled = true,
        RotateMode = "Xoay vòng tròn",
        BodyPosture = "Đứng",
        AntiAfk = true,
        AntiBan = true,
        AutoExecutor = true,
        ScriptLoadUrl = "",
        WalkOnWater = true,
        AutoHaki = true,
        Smart = {
            AutoHeight = true,
            MinHeight = 4.0,
            MaxHeight = 16.0,
            AntiStuck = true,
            MobGrouper = true,
        },
        SelectedBoss = "Tất cả Boss Sea 1",
        AutoSave = true,
        AutoStat = true,
        StatPoints = 3,
        StatTargets = { Defense = true, Melee = true, Sword = false, Gun = false, ["Blox Fruit"] = false },
        ESP = { Player = false, Fruits = false, Chests = false, Islands = false },
        Local = { FlyEnabled = false, FlySpeed = 65, SpeedEnabled = false, WalkSpeed = 50, JumpEnabled = false, JumpPower = 100, InfJump = false },
        TargetPlayerName = "",
        AutoTelePlayer = false,
        SpectatePlayer = false,
        MinLevel = 1,
        MaxLevel = 750,
        Height = 8.0,
        TweenSpeed = 280,
        AttackDelay = 0.10,
        PullRadius = 250,
        ChildIndex = nil,
        LockedTarget = nil,
    }
end

local Config = GetDefaultConfig()
local SavedKeys = {
    "MultiHitEnabled", "MaxHitMobs", "HitStepDelay", "AutoEquip", "RemoteQuest",
    "SelectedWeaponType", "MoveMode", "RotateEnabled", "RotateMode", "BodyPosture",
    "AntiAfk", "AntiBan", "AutoExecutor", "ScriptLoadUrl", "WalkOnWater", "AutoHaki",
    "Smart", "AutoClickEnabled", "SelectedStockFruit", "SelectedBoss",
    "AutoSave", "AutoStat", "StatPoints", "StatTargets", "ESP", "Local", "Height", "TweenSpeed", "AttackDelay"
}

local function SaveSettings(force)
    if not force and not Config.AutoSave then return end
    if not writefile then return end
    pcall(function()
        local out = {}
        for _, k in ipairs(SavedKeys) do out[k] = Config[k] end
        writefile(Constants.CONFIG_FILE, Services.HttpService:JSONEncode(out))
    end)
end

local function LoadSettings()
    if not (isfile and readfile) then return end
    pcall(function()
        if isfile(Constants.CONFIG_FILE) then
            local decoded = Services.HttpService:JSONDecode(readfile(Constants.CONFIG_FILE))
            if type(decoded) == "table" then
                for _, k in ipairs(SavedKeys) do
                    if decoded[k] ~= nil then
                        if type(Config[k]) == "table" and type(decoded[k]) == "table" then
                            for subK, subV in pairs(decoded[k]) do
                                local mappedKey = (subK == "Demon Fruit") and "Blox Fruit" or subK
                                Config[k][mappedKey] = subV
                            end
                        else
                            Config[k] = decoded[k]
                        end
                    end
                end
            end
        end
    end)
end
LoadSettings()

-- ==========================================
-- 2. STATE, ANTI-BAN & AUTO EXECUTOR
-- ==========================================
local State = {
    Unloaded = false,
    MenuOpen = true,
    IsMinimized = false,
    Connections = {},
    activeTween = nil,
    lastTweenPos = nil,
    LockedCombatCFrame = nil,
    TaggedMobs = {},
    isSweepingHits = false,
    remoteQuestAttempts = 0,
    SyncingWeapon = false,
    rotateAngle = 0,
    lastStepRotate = 0,
    CurrentCombatTarget = nil,
    lastQuestTick = 0,
    levelConn = nil,
    lastQuestName = "",
    LastMovePos = nil,
    LastMoveTime = os.clock(),
    SmartLastTarget = nil,
    SmartLastTargetHP = nil,
    SmartLastDmgTime = os.clock(),
    SmartLastMyHP = nil,
    LastSafeAttackTime = 0,
    ItemBuyAttempts = {},
    ItemBuyDone = {},
    JobIdInput = "",
}

local UI = {}

local function TrackConn(conn)
    table.insert(State.Connections, conn)
    return conn
end

local function GetGuiParent()
    if Services.RunService:IsStudio() and PlayerGui then return PlayerGui end
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    local canCore = pcall(function() return Services.CoreGui.Name end)
    return canCore and Services.CoreGui or PlayerGui
end

local function SafeParentGui(gui)
    gui.Parent = GetGuiParent()
end

local function CleanupOldGuis()
    for _, container in ipairs({ gethui and gethui() or nil, Services.CoreGui, PlayerGui }) do
        if container then
            for _, name in ipairs({ "NLHub_OpenButton_Gui", "NLHub_MiniStatus_Gui", "NHATCO_MENU_LIBRARY_UI", "NHATCO_MENU_NOTICE_UI" }) do
                local old = container:FindFirstChild(name)
                if old then pcall(function() old:Destroy() end) end
            end
        end
    end
end
CleanupOldGuis()

local waterPlatform = Instance.new("Part")
waterPlatform.Name = "NL_WaterPlatform"
waterPlatform.Size = Vector3.new(22, 1, 22)
waterPlatform.Anchored = true
waterPlatform.CanCollide = false
waterPlatform.Transparency = 1
waterPlatform.Parent = workspace

local function SaveAutoExecFlag(modeName)
    if not writefile then return end
    pcall(function()
        writefile(Constants.AUTOEXEC_FILE, Services.HttpService:JSONEncode({
            ResumeKaitun = (modeName == "Kaitun") or Config.KaitunEnabled,
            ResumeFarm = (modeName == "Farm") or Config.AutoFarmLevel,
            Timestamp = os.time(),
        }))
    end)
end

local function SetupQueueOnTeleport()
    if not Config.AutoExecutor then return end
    local qot = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport) or queueonteleport
    if type(qot) ~= "function" then return end
    local codeToQueue = ""
    if Config.ScriptLoadUrl and Config.ScriptLoadUrl ~= "" then
        codeToQueue = string.format('loadstring(game:HttpGet("%s"))()', Config.ScriptLoadUrl)
    elseif isfile and readfile and isfile("NLHub_Loader.lua") then
        codeToQueue = readfile("NLHub_Loader.lua")
    end
    if codeToQueue ~= "" then pcall(qot, codeToQueue) end
end

local function InitAntiBan()
    if not Config.AntiBan then return end
    pcall(function()
        if getconnections then
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                pcall(function() conn:Disable() end)
            end
        end
    end)
end
InitAntiBan()

-- ==========================================
-- 3. WEAPON LOOKUP, M1REMOTE(1) & COMBAT
-- ==========================================
local WeaponCategories = {
    Melee = {
        "Combat", "Black Leg", "Dark Step", "Electro", "Electric", "Fishman Karate",
        "Water Kung Fu", "Dragon Breath", "Superhuman", "Death Step",
        "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman", "Sanguine Art"
    },
    ["Blox Fruit"] = DataTables.AllFruitsList,
    Sword = {
        "Katana", "Cutlass", "Dual Katana", "Iron Mace", "Shark Saw", "Triple Katana",
        "Twin Hooks", "Dragon Trident", "Dual-Headed Blade", "Flail", "Gravity Cane",
        "Jitte", "Longsword", "Pipe", "Soul Cane", "Trident", "Wardens Sword",
        "Bisento", "Buddy Sword", "Canvander", "Dark Dagger", "Fox Lamp", "Koko",
        "Midnight Blade", "Oroshi", "Pole (1st Form)", "Pole (2nd Form)", "Rengoku",
        "Saber", "Saishi", "Shark Anchor", "Shizu", "Spikey Trident", "Tushita", "Yama",
        "Cursed Dual Katana", "Dark Blade", "Hallow Scythe", "True Triple Katana", "Triple Dark Blade"
    },
    Gun = {
        "Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Refined Musket",
        "Refined Flintlock", "Cannon", "Kabucha", "Bizarre Rifle", "Acidum Rifle",
        "Serpent Bow", "Soul Guitar", "Skull Guitar", "Dragonstorm"
    }
}

local WeaponLookup, AllValidWeapons = {}, {}
for cat, list in pairs(WeaponCategories) do
    WeaponLookup[cat] = {}
    for _, name in ipairs(list) do
        WeaponLookup[cat][name] = true
        AllValidWeapons[name] = true
    end
end

local function IsToolMatchingCategory(tool, category)
    if not tool or not tool:IsA("Tool") then return false end
    if WeaponLookup[category] and WeaponLookup[category][tool.Name] then return true end
    local tip = tool.ToolTip and string.lower(tool.ToolTip) or ""
    local catLower = string.lower(category)
    if tip == catLower or (tip ~= "" and string.find(tip, catLower, 1, true)) then return true end
    if category == "Blox Fruit" and (string.find(tool.Name, "-", 1, true) or string.find(string.lower(tool.Name), "fruit", 1, true)) then return true end
    return false
end

local function ZeroVelocity(hrp)
    if not hrp or not hrp.Parent then return end
    pcall(function()
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        local char = hrp.Parent
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.Velocity = Vector3.zero; p.RotVelocity = Vector3.zero end
            end
        end
    end)
end

local function PreventCharacterFling(char, hum)
    if not char or not hum then return end
    pcall(function()
        hum.Sit = false
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)
end

local function StopTween()
    if State.activeTween then
        pcall(function() State.activeTween:Cancel() end)
        State.activeTween = nil
    end
    State.lastTweenPos = nil
end

local function SetPhysicsLock(hrp, state, targetCF)
    if not hrp or not hrp.Parent then return end
    local char = hrp.Parent
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if state then
        PreventCharacterFling(char, hum)
        if hum then hum.PlatformStand = true; hum.AutoRotate = false end
        local bv = hrp:FindFirstChild("FlyHeadVel") or Instance.new("BodyVelocity")
        bv.Name = "FlyHeadVel"; bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); bv.P = 10000; bv.Velocity = Vector3.zero; bv.Parent = hrp
        local bg = hrp:FindFirstChild("FlyHeadGyro") or Instance.new("BodyGyro")
        bg.Name = "FlyHeadGyro"; bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.P = 50000; bg.D = 1500; bg.CFrame = targetCF or hrp.CFrame; bg.Parent = hrp
        ZeroVelocity(hrp)
    else
        State.LockedCombatCFrame = nil
        if hrp:FindFirstChild("FlyHeadVel") then hrp.FlyHeadVel:Destroy() end
        if hrp:FindFirstChild("FlyHeadGyro") then hrp.FlyHeadGyro:Destroy() end
        ZeroVelocity(hrp)
        if hum and not Config.Local.FlyEnabled then hum.PlatformStand = false; hum.AutoRotate = true end
    end
end

local function ResetAllStates()
    StopTween()
    State.LockedCombatCFrame = nil
    Config.LockedTarget = nil
    table.clear(State.TaggedMobs)
    State.isSweepingHits = false
    State.remoteQuestAttempts = 0
    local char = LocalPlayer.Character
    if char then SetPhysicsLock(char:FindFirstChild("HumanoidRootPart"), false) end
end

local function MoveToCFrame(targetCFrame)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or not hrp.Parent then return false end
    State.LockedCombatCFrame = nil

    if Config.MoveMode == "Teleport" then
        StopTween(); SetPhysicsLock(hrp, true, targetCFrame); hrp.CFrame = targetCFrame; ZeroVelocity(hrp)
        return true
    end

    local distance = (hrp.Position - targetCFrame.Position).Magnitude
    if distance <= 18 then
        StopTween(); SetPhysicsLock(hrp, true, targetCFrame); hrp.CFrame = targetCFrame; ZeroVelocity(hrp)
        return true
    end

    if Config.Smart.AntiStuck then
        local now = os.clock()
        if State.LastMovePos and (now - State.LastMoveTime) >= 1.3 then
            if (hrp.Position - State.LastMovePos).Magnitude < 2.4 then
                StopTween(); ZeroVelocity(hrp); hrp.CFrame = hrp.CFrame + Vector3.new(0, 22, 0)
            end
            State.LastMovePos = hrp.Position; State.LastMoveTime = now
        elseif not State.LastMovePos then
            State.LastMovePos = hrp.Position; State.LastMoveTime = now
        end
    end

    SetPhysicsLock(hrp, true, targetCFrame)
    if State.activeTween and State.lastTweenPos and (State.lastTweenPos - targetCFrame.Position).Magnitude < 6 then
        return false
    end

    local safeSpeed = Config.AntiBan and math.min(Config.TweenSpeed, 320) or Config.TweenSpeed
    local duration = math.max(distance / math.max(safeSpeed, 50), 0.08)
    StopTween(); State.lastTweenPos = targetCFrame.Position
    State.activeTween = Services.TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = targetCFrame })
    State.activeTween.Completed:Connect(function()
        State.activeTween = nil; State.lastTweenPos = nil; ZeroVelocity(hrp)
    end)
    State.activeTween:Play()
    return false
end

local function GetCombatCFrame(anchorPos)
    local offset = Vector3.new(0, Config.Height, 0)
    if Config.RotateEnabled then
        if Config.RotateMode == "Xoay vòng tròn" then
            State.rotateAngle = (State.rotateAngle + 0.08) % (math.pi * 2)
        elseif tick() - State.lastStepRotate >= 0.35 then
            State.lastStepRotate = tick()
            State.rotateAngle = (State.rotateAngle + (math.pi * 0.5)) % (math.pi * 2)
        end
        offset = Vector3.new(math.cos(State.rotateAngle) * 4, Config.Height, math.sin(State.rotateAngle) * 4)
    end
    local pos = anchorPos + offset
    return (Config.BodyPosture == "Nằm") and (CFrame.new(pos) * CFrame.Angles(math.rad(-90), 0, 0)) or CFrame.new(pos)
end

local function EquipBestWeapon(forceCategory)
    if not Config.AutoEquip and not forceCategory then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not char or not hum or not backpack then return end
    local category = forceCategory or Config.SelectedWeaponType
    for _, item in ipairs(char:GetChildren()) do if IsToolMatchingCategory(item, category) then return item end end
    for _, item in ipairs(backpack:GetChildren()) do
        if IsToolMatchingCategory(item, category) then pcall(function() hum:EquipTool(item) end); return item end
    end
    for _, item in ipairs(char:GetChildren()) do if item:IsA("Tool") and (AllValidWeapons[item.Name] or item:FindFirstChild("M1Remote") or item:FindFirstChild("Remote") or item:FindFirstChild("RemoteEvent")) then return item end end
    for _, item in ipairs(backpack:GetChildren()) do
        if item:IsA("Tool") and (AllValidWeapons[item.Name] or item:FindFirstChild("M1Remote") or item:FindFirstChild("Remote") or item:FindFirstChild("RemoteEvent")) then pcall(function() hum:EquipTool(item) end); return item end
    end
    return nil
end

local function IsPointOverGui(x, y)
    if not PlayerGui then return false end
    local ok, objs = pcall(function() return PlayerGui:GetGuiObjectsAtPosition(x, y) end)
    if ok and objs then for _, obj in ipairs(objs) do if obj.Visible then return true end end end
    return false
end

local function PerformAutoClick()
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    if Services.VirtualInputManager then
        pcall(function()
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(500, 300)
            local cx, cy = vp.X * 0.5, vp.Y * 0.5
            if not IsPointOverGui(cx, cy) then
                Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
                task.wait(0.01)
                Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
            end
        end)
    end
end

local function FireM1Once()
    local now = os.clock()
    if Config.AntiBan and (now - State.LastSafeAttackTime) < math.max(Config.AttackDelay, 0.08) then return end
    State.LastSafeAttackTime = now

    local char = LocalPlayer.Character
    if not char then return end
    local targetTool = nil
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Tool") and IsToolMatchingCategory(item, Config.SelectedWeaponType) then targetTool = item; break end
    end
    if not targetTool then targetTool = char:FindFirstChildOfClass("Tool") end
    if not targetTool then return end

    local m1Remote = targetTool:FindFirstChild("M1Remote")
    if m1Remote and m1Remote:IsA("RemoteEvent") then
        pcall(function() m1Remote:FireServer(1) end)
        return
    end
    local re = targetTool:FindFirstChild("Remote") or targetTool:FindFirstChild("RemoteEvent") or targetTool:FindFirstChildWhichIsA("RemoteEvent", true)
    if re and re:IsA("RemoteEvent") then
        pcall(function() re:FireServer(1) end)
        return
    end
    pcall(function() targetTool:Activate() end)
end

local function ExecuteAnyEnabledAttack()
    if Config.AttackEnabled then FireM1Once() end
    if Config.AutoClickEnabled then PerformAutoClick() end
end

-- ==========================================
-- 4. NHATCO OBSIDIAN GLASS UI (ĐẸP, GỌN, KHÔNG GIỌT NƯỚC)
-- ==========================================
local Theme = {
    BgDark = Color3.fromRGB(7, 11, 22),
    BgSidebar = Color3.fromRGB(11, 17, 32),
    BgContent = Color3.fromRGB(13, 21, 39),
    BgCard = Color3.fromRGB(18, 28, 52),
    BgRow = Color3.fromRGB(24, 38, 68),
    BgActiveTab = Color3.fromRGB(24, 62, 118),
    StrokeSubtle = Color3.fromRGB(45, 76, 128),
    StrokeAccent = Color3.fromRGB(56, 189, 248),
    AccentCyan = Color3.fromRGB(56, 189, 248),
    AccentBlue = Color3.fromRGB(37, 99, 235),
    DangerRed = Color3.fromRGB(220, 38, 38),
    TextMain = Color3.fromRGB(246, 250, 255),
    TextSub = Color3.fromRGB(156, 178, 212),
    Green = Color3.fromRGB(34, 197, 94),
    Gold = Color3.fromRGB(250, 204, 21),
    Discord = Color3.fromRGB(67, 79, 168),
}

local UIConfig = {
    Window = { BaseWidth = 720, BaseHeight = 480, MinScale = 0.45, MaxScale = 1.15, Corner = 16 },
    Sidebar = { Width = 186, Corner = 14, TabHeight = 36, TabCorner = 10 },
    Banner = { Corner = 16, MinHeight = 88, MaxHeight = 180 },
    Section = { Corner = 14, PaddingX = 12, PaddingY = 12, Spacing = 8 },
    Label = { Corner = 12, Height = 32, HeightSub = 48, HeightCenter = 40 },
    Icon = { HeartSize = 14, CrownW = 20, CrownH = 16 },
}

local ComponentConfig = {
    Colors = {
        CardBg          = Color3.fromRGB(20, 24, 36),
        CardHover       = Color3.fromRGB(27, 32, 48),
        CardActive      = Color3.fromRGB(33, 40, 60),
        InputBg         = Color3.fromRGB(13, 16, 25),
        DropdownBg      = Color3.fromRGB(16, 20, 30),
        StrokeTop       = Color3.fromRGB(88, 102, 136),
        StrokeBottom    = Color3.fromRGB(30, 35, 50),
        StrokeAccent    = Color3.fromRGB(56, 189, 248),
        Accent          = Color3.fromRGB(56, 189, 248),
        AccentSecondary = Color3.fromRGB(129, 140, 248),
        SwitchOff       = Color3.fromRGB(46, 52, 70),
        Knob            = Color3.fromRGB(255, 255, 255),
        TextPrimary     = Color3.fromRGB(244, 246, 252),
        TextSecondary   = Color3.fromRGB(152, 164, 188),
        TextMuted       = Color3.fromRGB(110, 120, 142),
    },
    Layout = { CornerRadius = 10, RowHeight = 46, SliderHeight = 60, ButtonHeight = 44, PaddingX = 14, TweenSpeed = 0.18 },
    Fonts = { Bold = Enum.Font.GothamBold, Medium = Enum.Font.GothamMedium, Normal = Enum.Font.Gotham }
}

local GlassIcons = {
    ChevronDown = "rbxassetid://10709790948",
    Check       = "rbxassetid://10709790644",
    Play        = "rbxassetid://10734923549",
    Search      = "rbxassetid://10734943674",
}

local IconGroups = {
    ["rbxassetid://10723415903"] = { "info", "thông tin" },
    ["rbxassetid://10723406885"] = { "heart", "donate" },
    ["rbxassetid://10734975692"] = { "swords", "farm", "cày cấp", "kaitun" },
    ["rbxassetid://10734952273"] = { "shopping-bag", "shop", "cửa hàng" },
    ["rbxassetid://10723396402"] = { "gift", "fruits", "trái ác quỷ" },
    ["rbxassetid://10734909540"] = { "package", "boss", "saber" },
    ["rbxassetid://10734963400"] = { "sliders", "chỉ số" },
    ["rbxassetid://10747373176"] = { "user", "local", "nhân vật" },
    ["rbxassetid://10734886004"] = { "map-pin", "đảo", "dịch chuyển" },
    ["rbxassetid://10723346959"] = { "eye", "esp", "định vị" },
    ["rbxassetid://10734950309"] = { "settings", "cài đặt" },
    ["rbxassetid://10709813383"] = { "cpu", "thông minh", "smart", "server" },
}

local TabIcons, SortedKeys = {}, {}
for assetId, tabNames in pairs(IconGroups) do
    for _, name in ipairs(tabNames) do
        local k = string.lower(name)
        TabIcons[k] = assetId
        table.insert(SortedKeys, k)
    end
end
table.sort(SortedKeys, function(a, b) return #a > #b end)

local function GetTabIconAsset(tabName, customIcon)
    if customIcon == "none" then return nil end
    if customIcon and customIcon ~= "" then
        local c = tostring(customIcon)
        if string.find(c, "rbxassetid://", 1, true) then return c end
        return TabIcons[string.lower(c)] or "rbxassetid://10709797837"
    end
    local name = string.lower(tostring(tabName or ""))
    if TabIcons[name] then return TabIcons[name] end
    for _, key in ipairs(SortedKeys) do if string.find(name, key, 1, true) then return TabIcons[key] end end
    return "rbxassetid://10709797837"
end

local function CreateTabIcon(parent, tabName, customIcon, color3)
    local assetId = GetTabIconAsset(tabName, customIcon)
    if not assetId then return function() end, false end
    local img = Instance.new("ImageLabel")
    img.Size = UDim2.fromOffset(18, 18); img.Position = UDim2.new(0, 10, 0.5, -9)
    img.BackgroundTransparency = 1; img.BorderSizePixel = 0; img.Image = assetId
    img.ImageColor3 = color3 or Theme.TextMain; img.ScaleType = Enum.ScaleType.Fit; img.ZIndex = 7; img.Parent = parent
    return function(newCol) if img and img.Parent then img.ImageColor3 = newCol end end, true
end

local function NewInst(cls, props, parent)
    local obj = Instance.new(cls)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function Round(parent, px) return NewInst("UICorner", { CornerRadius = UDim.new(0, px or ComponentConfig.Layout.CornerRadius) }, parent) end
local function Stroke(parent, color, thickness, transparency)
    return NewInst("UIStroke", { Color = color or Theme.StrokeSubtle, Thickness = thickness or 1, Transparency = transparency or 0.35, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, parent)
end
local function GlassStroke(obj, thick, trans)
    local s = Stroke(obj, Color3.fromRGB(255, 255, 255), thick or 1, trans or 0.72)
    local g = Instance.new("UIGradient"); g.Rotation = 90
    g.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, ComponentConfig.Colors.StrokeTop), ColorSequenceKeypoint.new(1, ComponentConfig.Colors.StrokeBottom) })
    g.Parent = s
    return s, g
end
local function AccentGradient(obj, rot)
    local g = Instance.new("UIGradient"); g.Rotation = rot or 0
    g.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, ComponentConfig.Colors.Accent), ColorSequenceKeypoint.new(1, ComponentConfig.Colors.AccentSecondary) })
    g.Parent = obj; return g
end
local function Tween(obj, props, duration, style, dir)
    local t = Services.TweenService:Create(obj, TweenInfo.new(duration or ComponentConfig.Layout.TweenSpeed, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    t:Play(); return t
end
local function Label(parent, props)
    local base = { BackgroundTransparency = 1, TextColor3 = Theme.TextMain, Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, BorderSizePixel = 0 }
    for k, v in pairs(props) do base[k] = v end
    return NewInst("TextLabel", base, parent)
end
local function CopyToClipboard(text)
    text = tostring(text or "")
    if type(setclipboard) == "function" then return pcall(setclipboard, text)
    elseif type(toclipboard) == "function" then return pcall(toclipboard, text)
    elseif type(set_clipboard) == "function" then return pcall(set_clipboard, text) end
    return false
end
local function SafeCall(fn, ...)
    if type(fn) ~= "function" then return end
    task.spawn(function(...) local ok, err = pcall(fn, ...); if not ok then warn("[NL HUB]: " .. tostring(err)) end end, ...)
end

local Icons = {}
function Icons.Discord(parent, color3)
    local iconColor = color3 or Theme.TextMain
    local holder = NewInst("Frame", { Size = UDim2.fromOffset(20, 16), Position = UDim2.new(0, 12, 0.5, -8), BackgroundTransparency = 1, ZIndex = 6 }, parent)
    local body = NewInst("Frame", { Size = UDim2.fromOffset(20, 14), Position = UDim2.fromOffset(0, 1), BackgroundColor3 = iconColor, BorderSizePixel = 0, ZIndex = 7 }, holder)
    Round(body, 6)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(4, 4), Position = UDim2.fromOffset(5, 5), BackgroundColor3 = Theme.Discord, BorderSizePixel = 0, ZIndex = 8 }, body), 4)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(4, 4), Position = UDim2.fromOffset(11, 5), BackgroundColor3 = Theme.Discord, BorderSizePixel = 0, ZIndex = 8 }, body), 4)
    return holder
end
function Icons.Crown(parent, color3)
    local c = color3 or Theme.Gold
    local holder = NewInst("Frame", { Size = UDim2.fromOffset(UIConfig.Icon.CrownW, UIConfig.Icon.CrownH), Position = UDim2.fromOffset(13, 8), BackgroundTransparency = 1, ZIndex = 7 }, parent)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(20, 4), Position = UDim2.fromOffset(0, 11), BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = 7 }, holder), 2)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(5, 6), Position = UDim2.fromOffset(1, 5), BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = 7 }, holder), 1)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(6, 9), Position = UDim2.fromOffset(7, 2), BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = 7 }, holder), 1)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(5, 6), Position = UDim2.fromOffset(14, 5), BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = 7 }, holder), 1)
    return holder
end
function Icons.MiniHeart(parent, pos, color3, transparency)
    local c = color3 or Theme.AccentCyan; local t = transparency or 0
    local holder = NewInst("Frame", { Size = UDim2.fromOffset(UIConfig.Icon.HeartSize, 13), Position = pos, BackgroundTransparency = 1, ZIndex = 8 }, parent)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.fromOffset(0, 1), BackgroundColor3 = c, BackgroundTransparency = t, BorderSizePixel = 0, ZIndex = 8 }, holder), 6)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.fromOffset(8, 1), BackgroundColor3 = c, BackgroundTransparency = t, BorderSizePixel = 0, ZIndex = 8 }, holder), 6)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(9, 9), Position = UDim2.fromOffset(2.5, 5), Rotation = 45, BackgroundColor3 = c, BackgroundTransparency = t, BorderSizePixel = 0, ZIndex = 8 }, holder), 2)
    return holder
end

local Components = {}
function Components.CreateSectionContainer(page, title, accentColor)
    local cfg = UIConfig.Section
    local box = NewInst("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Color3.fromRGB(16, 19, 29), BorderSizePixel = 0, ClipsDescendants = false, ZIndex = 5 }, page)
    Round(box, cfg.Corner); GlassStroke(box, 1, 0.72)
    NewInst("UIPadding", { PaddingTop = UDim.new(0, cfg.PaddingY), PaddingBottom = UDim.new(0, cfg.PaddingY), PaddingLeft = UDim.new(0, cfg.PaddingX), PaddingRight = UDim.new(0, cfg.PaddingX) }, box)
    NewInst("UIListLayout", { Padding = UDim.new(0, cfg.Spacing), SortOrder = Enum.SortOrder.LayoutOrder }, box)
    if title ~= nil and title ~= "" then
        local Wrap = NewInst("Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, ZIndex = 6 }, box)
        local Bar = NewInst("Frame", { Size = UDim2.fromOffset(3, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 7 }, Wrap)
        Round(Bar, 2); AccentGradient(Bar, 90)
        Label(Wrap, { Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(12, 0), Font = ComponentConfig.Fonts.Bold, TextSize = 13, TextColor3 = accentColor or ComponentConfig.Colors.TextPrimary, Text = string.upper(tostring(title)), ZIndex = 7 })
    end
    return box
end

function Components.CreateBanner(parentPage, opts)
    local cornerPx = UIConfig.Banner.Corner
    local mainRegion = NewInst("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.BgCard, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5 }, parentPage)
    Round(mainRegion, cornerPx); Stroke(mainRegion, opts.AccentColor or Theme.AccentCyan, 1, 0.35)
    NewInst("UISizeConstraint", { MinSize = Vector2.new(0, UIConfig.Banner.MinHeight), MaxSize = Vector2.new(9999, UIConfig.Banner.MaxHeight) }, mainRegion)
    local iconClip = NewInst("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6 }, mainRegion)
    Round(iconClip, cornerPx)
    local shade = NewInst("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.BgDark, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 7 }, iconClip)
    Round(shade, cornerPx)
    if opts.Decorate then
        Icons.MiniHeart(iconClip, UDim2.new(0.84, 0, 0.16, 0), Theme.Gold, 0.65)
        Icons.MiniHeart(iconClip, UDim2.new(0.90, 0, 0.55, 0), Theme.AccentCyan, 0.8)
    end
    local textStack = NewInst("Frame", { Size = UDim2.new(1, -36, 0, 0), Position = UDim2.fromOffset(18, 12), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 8 }, mainRegion)
    NewInst("UIPadding", { PaddingBottom = UDim.new(0, 14) }, textStack)
    NewInst("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, textStack)
    Label(textStack, { Text = string.upper(opts.Title or "DONATE"), Size = UDim2.new(1, 0, 0, 26), Font = Enum.Font.GothamBlack, TextSize = 20, TextColor3 = opts.AccentColor or Theme.AccentCyan, ZIndex = 8 })
    Label(textStack, { Text = (opts.BrandTitle or "NL HUB") .. " • " .. (opts.BannerSub or "Donate & Credits"), Size = UDim2.new(1, 0, 0, 17), Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 8 })
    local noteLbl = Label(textStack, { Text = opts.BannerNote or "", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, TextWrapped = true, ZIndex = 8 })
    return mainRegion, noteLbl
end

function Components.CreateLabel(parent, o)
    o = o or {}; local cfg = UIConfig.Label; local hasSub = o.Subtitle ~= nil and o.Subtitle ~= ""
    local row = NewInst("Frame", { Size = UDim2.new(1, 0, 0, hasSub and cfg.HeightSub or (o.Center and cfg.HeightCenter or cfg.Height)), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = ComponentConfig.Colors.CardBg, BackgroundTransparency = o.Transparent == true and 1 or 0, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6 }, parent)
    if o.Transparent ~= true then Round(row, cfg.Corner); Stroke(row, o.StrokeColor or Theme.StrokeSubtle, 1, 0.5) end
    local leftPad = 16
    if o.Icon == "crown" then Icons.Crown(row, o.IconColor or Theme.Gold); leftPad = 42 end
    local titleLbl, subLbl
    if o.Center then
        NewInst("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, row)
        titleLbl = Label(row, { Text = o.Title or "", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Font = o.Bold == false and Enum.Font.GothamMedium or Enum.Font.GothamBold, TextSize = o.TextSize or 12, TextColor3 = o.TextColor3 or Theme.TextSub, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7 })
    else
        titleLbl = Label(row, { Text = o.Title or "", Size = UDim2.new(1, -leftPad - 8, 0, 18), Position = UDim2.fromOffset(leftPad, hasSub and 9 or 7), Font = o.Bold == false and Enum.Font.GothamMedium or Enum.Font.GothamBold, TextSize = o.TextSize or 13, TextColor3 = o.TitleColor or o.TextColor3 or Theme.TextMain, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 })
        if hasSub then subLbl = Label(row, { Text = o.Subtitle, Size = UDim2.new(1, -leftPad - 8, 0, 16), Position = UDim2.fromOffset(leftPad, 28), Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = o.SubtitleColor or Theme.TextSub, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 }) end
    end
    return { Instance = row, SetTitle = function(_, t) if titleLbl then titleLbl.Text = tostring(t) end end, SetSubtitle = function(_, s) if subLbl then subLbl.Text = tostring(s) end end }
end

function Components.CreateParagraph(parent, title, content, layoutOrder)
    local Card = NewInst("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    Round(Card); GlassStroke(Card, 1, 0.72)
    NewInst("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Card)
    NewInst("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    local TitleLbl = Label(Card, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Font = ComponentConfig.Fonts.Bold, TextSize = 13, TextColor3 = ComponentConfig.Colors.Accent, TextWrapped = true, Text = tostring(title or ""), ZIndex = 7 })
    local DescLbl = Label(Card, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Font = ComponentConfig.Fonts.Normal, TextSize = 12, TextColor3 = ComponentConfig.Colors.TextSecondary, TextWrapped = true, Text = tostring(content or ""), ZIndex = 7 })
    return { Instance = Card, SetTitle = function(_, t) TitleLbl.Text = tostring(t or "") end, SetDesc = function(_, d) DescLbl.Text = tostring(d or "") end }
end

function Components.CreateTextBox(parent, title, placeholder, callback, layoutOrder)
    local Card = NewInst("Frame", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    Round(Card); GlassStroke(Card, 1, 0.72)
    Label(Card, { Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 0), Font = ComponentConfig.Fonts.Medium, TextSize = 13, TextColor3 = ComponentConfig.Colors.TextPrimary, Text = tostring(title or "Nhập"), ZIndex = 7 })
    local BoxWrap = NewInst("Frame", { Size = UDim2.new(0.50, 0, 0, 28), Position = UDim2.new(0.47, 0, 0.5, -14), BackgroundColor3 = ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 7 }, Card)
    Round(BoxWrap, 7); GlassStroke(BoxWrap, 1, 0.72)
    local Box = NewInst("TextBox", { Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Font = ComponentConfig.Fonts.Normal, TextSize = 12, TextColor3 = ComponentConfig.Colors.TextPrimary, PlaceholderColor3 = ComponentConfig.Colors.TextMuted, PlaceholderText = tostring(placeholder or ""), Text = "", ClearTextOnFocus = false, ZIndex = 8 }, BoxWrap)
    Box.FocusLost:Connect(function() SafeCall(callback, Box.Text) end)
    return { Instance = Card, GetText = function() return Box.Text end, SetText = function(_, t) Box.Text = tostring(t or "") end }
end

function Components.CreateButton(parent, text, descOrBadge, callback, layoutOrder, trackConn)
    local bind = trackConn or function(c) return c end; local hasDesc = descOrBadge and descOrBadge ~= ""
    local Btn = NewInst("TextButton", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.ButtonHeight), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    Round(Btn); local stroke = GlassStroke(Btn, 1, 0.7)
    Label(Btn, { Size = UDim2.new(1, -104, 0, hasDesc and 18 or 24), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, hasDesc and 6 or 10), Font = ComponentConfig.Fonts.Medium, TextSize = 13, TextColor3 = ComponentConfig.Colors.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(text or "Button"), ZIndex = 7 })
    if hasDesc then Label(Btn, { Size = UDim2.new(1, -104, 0, 14), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 24), Font = ComponentConfig.Fonts.Normal, TextSize = 11, TextColor3 = ComponentConfig.Colors.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(descOrBadge), ZIndex = 7 }) end
    local Pill = NewInst("Frame", { Size = UDim2.fromOffset(74, 26), Position = UDim2.new(1, -86, 0.5, -13), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 7 }, Btn)
    Round(Pill, 7); AccentGradient(Pill, 15)
    NewInst("ImageLabel", { Size = UDim2.fromOffset(12, 12), Position = UDim2.new(0, 10, 0.5, -6), BackgroundTransparency = 1, Image = GlassIcons.Play, ImageColor3 = Color3.fromRGB(12, 15, 22), ZIndex = 8 }, Pill)
    local PillTxt = Label(Pill, { Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(22, 0), Font = ComponentConfig.Fonts.Bold, TextSize = 11, TextColor3 = Color3.fromRGB(12, 15, 22), Text = "Chạy", TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8 })
    bind(Btn.MouseEnter:Connect(function() Tween(Btn, { BackgroundColor3 = ComponentConfig.Colors.CardHover }, 0.16); Tween(stroke, { Transparency = 0.45 }, 0.16) end))
    bind(Btn.MouseLeave:Connect(function() Tween(Btn, { BackgroundColor3 = ComponentConfig.Colors.CardBg }, 0.16); Tween(stroke, { Transparency = 0.7 }, 0.16) end))
    bind(Btn.MouseButton1Click:Connect(function() SafeCall(callback) end))
    return { Instance = Btn, SetBadge = function(_, b) PillTxt.Text = tostring(b or "Chạy") end }
end

function Components.CreateToggle(parent, text, desc, defaultState, callback, layoutOrder, trackConn)
    local bind = trackConn or function(c) return c end; local state = defaultState == true; local hasDesc = desc and desc ~= ""
    local Card = NewInst("TextButton", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    Round(Card); local stroke = GlassStroke(Card, 1, 0.72)
    Label(Card, { Size = UDim2.new(1, -78, 0, hasDesc and 18 or 24), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, hasDesc and 6 or 11), Font = ComponentConfig.Fonts.Medium, TextSize = 13, TextColor3 = ComponentConfig.Colors.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(text or "Toggle"), ZIndex = 7 })
    if hasDesc then Label(Card, { Size = UDim2.new(1, -78, 0, 14), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 25), Font = ComponentConfig.Fonts.Normal, TextSize = 11, TextColor3 = ComponentConfig.Colors.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(desc), ZIndex = 7 }) end
    local Switch = NewInst("Frame", { Size = UDim2.fromOffset(44, 22), Position = UDim2.new(1, -58, 0.5, -11), BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or ComponentConfig.Colors.SwitchOff, BorderSizePixel = 0, ZIndex = 7 }, Card)
    Round(Switch, 11); local SwitchGrad = AccentGradient(Switch, 0); SwitchGrad.Enabled = state
    local Knob = NewInst("Frame", { Size = UDim2.fromOffset(16, 16), Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3), BackgroundColor3 = ComponentConfig.Colors.Knob, BorderSizePixel = 0, ZIndex = 8 }, Switch)
    Round(Knob, 8)
    local function SetState(val, fireCallback)
        state = val == true; SwitchGrad.Enabled = state
        Tween(Switch, { BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or ComponentConfig.Colors.SwitchOff }, 0.18)
        Tween(Knob, { Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3) }, 0.2, Enum.EasingStyle.Back)
        if fireCallback then SafeCall(callback, state) end
    end
    bind(Card.MouseEnter:Connect(function() Tween(Card, { BackgroundColor3 = ComponentConfig.Colors.CardHover }, 0.16); Tween(stroke, { Transparency = 0.48 }, 0.16) end))
    bind(Card.MouseLeave:Connect(function() Tween(Card, { BackgroundColor3 = ComponentConfig.Colors.CardBg }, 0.16); Tween(stroke, { Transparency = 0.72 }, 0.16) end))
    bind(Card.MouseButton1Click:Connect(function() SetState(not state, true) end))
    return { Instance = Card, SetState = function(_, v, fire) SetState(v, fire ~= false) end, SetValue = function(_, v) SetState(v, false) end, GetState = function() return state end }
end

function Components.CreateDropdown(parent, text, options, defaultVal, multi, callback, layoutOrder, trackConn)
    local bind = trackConn or function(c) return c end; options = options or {}; local isMulti = multi == true; local open, filterText = false, ""
    local selectedSingle = defaultVal or options[1] or "Chưa chọn"; local selectedMulti = {}
    if isMulti and type(defaultVal) == "table" then for _, v in ipairs(defaultVal) do selectedMulti[v] = true end end
    local Holder = NewInst("Frame", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    local Header = NewInst("TextButton", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 7 }, Holder)
    Round(Header); GlassStroke(Header, 1, 0.72)
    Label(Header, { Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 0), Font = ComponentConfig.Fonts.Medium, TextSize = 13, TextColor3 = ComponentConfig.Colors.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(text or "Chọn"), ZIndex = 8 })
    local SelPill = NewInst("Frame", { Size = UDim2.new(0.50, 0, 0, 28), Position = UDim2.new(0.47, 0, 0.5, -14), BackgroundColor3 = ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 8 }, Header)
    Round(SelPill, 8); local pillStroke = Stroke(SelPill, ComponentConfig.Colors.StrokeTop, 1, 0.74)
    local SelLbl = Label(SelPill, { Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(10, 0), Font = ComponentConfig.Fonts.Medium, TextSize = 12, TextColor3 = ComponentConfig.Colors.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 9 })
    local Arrow = NewInst("ImageLabel", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -22, 0.5, -7), BackgroundTransparency = 1, Image = GlassIcons.ChevronDown, ImageColor3 = ComponentConfig.Colors.Accent, ZIndex = 9 }, SelPill)
    local Drawer = NewInst("Frame", { Position = UDim2.fromOffset(0, ComponentConfig.Layout.RowHeight + 6), Size = UDim2.new(1, 0, 0, 160), BackgroundColor3 = ComponentConfig.Colors.DropdownBg, BorderSizePixel = 0, ZIndex = 7 }, Holder)
    Round(Drawer, 10); GlassStroke(Drawer, 1, 0.65)
    local SearchBoxWrap = NewInst("Frame", { Size = UDim2.new(1, -12, 0, 30), Position = UDim2.fromOffset(6, 6), BackgroundColor3 = ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 8 }, Drawer)
    Round(SearchBoxWrap, 7); GlassStroke(SearchBoxWrap, 1, 0.78)
    NewInst("ImageLabel", { Size = UDim2.fromOffset(13, 13), Position = UDim2.new(0, 10, 0.5, -6), BackgroundTransparency = 1, Image = GlassIcons.Search, ImageColor3 = ComponentConfig.Colors.TextMuted, ZIndex = 9 }, SearchBoxWrap)
    local SearchBox = NewInst("TextBox", { Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(28, 0), BackgroundTransparency = 1, Font = ComponentConfig.Fonts.Normal, TextSize = 12, TextColor3 = ComponentConfig.Colors.TextPrimary, PlaceholderColor3 = ComponentConfig.Colors.TextMuted, PlaceholderText = "Tìm kiếm...", Text = "", ClearTextOnFocus = false, ZIndex = 9 }, SearchBoxWrap)
    local ItemsScroll = NewInst("ScrollingFrame", { Position = UDim2.fromOffset(6, 42), Size = UDim2.new(1, -12, 0, 100), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = ComponentConfig.Colors.Accent, CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 8 }, Drawer)
    NewInst("UIListLayout", { Padding = UDim.new(0, 4) }, ItemsScroll)
    local currentDrawerH = 148
    local function UpdateDisplay()
        if isMulti then
            local list = {}; for _, opt in ipairs(options) do if selectedMulti[opt] then table.insert(list, tostring(opt)) end end
            SelLbl.Text = #list > 0 and (tostring(#list) .. " mục • " .. table.concat(list, ", ")) or "Chưa chọn"
        else SelLbl.Text = tostring(selectedSingle) end
    end
    local function RebuildOptions(newOpts)
        options = newOpts or options
        for _, child in ipairs(ItemsScroll:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
        local q, visibleCount = string.lower(filterText), 0
        for _, opt in ipairs(options) do
            if q == "" or string.find(string.lower(tostring(opt)), q, 1, true) then
                visibleCount += 1; local isSel = isMulti and selectedMulti[opt] or (selectedSingle == opt)
                local OptBtn = NewInst("TextButton", { Size = UDim2.new(1, -2, 0, 32), BackgroundColor3 = isSel and ComponentConfig.Colors.CardActive or ComponentConfig.Colors.CardBg, BackgroundTransparency = isSel and 0.1 or 0.45, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 9 }, ItemsScroll)
                Round(OptBtn, 8)
                Label(OptBtn, { Size = UDim2.new(1, -46, 1, 0), Position = UDim2.fromOffset(isSel and 14 or 10, 0), Font = isSel and ComponentConfig.Fonts.Bold or ComponentConfig.Fonts.Normal, TextSize = 12, TextColor3 = isSel and ComponentConfig.Colors.TextPrimary or ComponentConfig.Colors.TextSecondary, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(opt), ZIndex = 10 })
                local CheckBox = NewInst("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.new(1, -26, 0.5, -9), BackgroundColor3 = isSel and Color3.fromRGB(255, 255, 255) or ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 10 }, OptBtn)
                Round(CheckBox, 5)
                if isSel then AccentGradient(CheckBox, 45); NewInst("ImageLabel", { Size = UDim2.fromOffset(11, 11), Position = UDim2.new(0.5, -5, 0.5, -5), BackgroundTransparency = 1, Image = GlassIcons.Check, ImageColor3 = Color3.fromRGB(12, 15, 22), ZIndex = 11 }, CheckBox) else GlassStroke(CheckBox, 1, 0.72) end
                bind(OptBtn.MouseButton1Click:Connect(function()
                    if isMulti then selectedMulti[opt] = not selectedMulti[opt]; RebuildOptions(); UpdateDisplay(); local out = {}; for _, o in ipairs(options) do if selectedMulti[o] then table.insert(out, o) end end; SafeCall(callback, out)
                    else selectedSingle = opt; open = false; RebuildOptions(); UpdateDisplay(); Tween(Arrow, { Rotation = 0 }, 0.18); Tween(Holder, { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight) }, 0.2); SafeCall(callback, selectedSingle) end
                end))
            end
        end
        local listH = math.clamp(visibleCount * 36 - 4, 32, 140); ItemsScroll.Size = UDim2.new(1, -12, 0, listH); currentDrawerH = 48 + listH; Drawer.Size = UDim2.new(1, 0, 0, currentDrawerH)
        if open then Tween(Holder, { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.RowHeight + 6 + currentDrawerH) }, 0.18) end
    end
    bind(SearchBox:GetPropertyChangedSignal("Text"):Connect(function() filterText = SearchBox.Text; RebuildOptions() end))
    UpdateDisplay(); RebuildOptions()
    bind(Header.MouseButton1Click:Connect(function()
        open = not open; Tween(Arrow, { Rotation = open and 180 or 0 }, 0.18)
        Tween(pillStroke, { Color = open and ComponentConfig.Colors.StrokeAccent or ComponentConfig.Colors.StrokeTop, Transparency = open and 0.2 or 0.74 }, 0.18)
        Tween(Holder, { Size = UDim2.new(1, 0, 0, open and (ComponentConfig.Layout.RowHeight + 6 + currentDrawerH) or ComponentConfig.Layout.RowHeight) }, 0.22)
    end))
    local function RefreshList(_, newOpts) selectedSingle = newOpts and newOpts[1] or selectedSingle; RebuildOptions(newOpts); UpdateDisplay() end
    return { Instance = Holder, Refresh = RefreshList, SetValues = RefreshList, SetValue = function(_, v) selectedSingle = v; RebuildOptions(); UpdateDisplay() end }
end

function Components.CreateSlider(parent, text, minVal, maxVal, defaultVal, decimals, callback, layoutOrder, trackConn)
    local bind = trackConn or function(c) return c end; minVal = minVal or 0; maxVal = maxVal or 100; decimals = decimals or 0
    local val = math.clamp(defaultVal or minVal, minVal, maxVal)
    local Card = NewInst("Frame", { Size = UDim2.new(1, 0, 0, ComponentConfig.Layout.SliderHeight), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, LayoutOrder = layoutOrder or 0, ZIndex = 6 }, parent)
    Round(Card); GlassStroke(Card, 1, 0.72)
    Label(Card, { Size = UDim2.new(1, -90, 0, 24), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 7), Font = ComponentConfig.Fonts.Medium, TextSize = 13, TextColor3 = ComponentConfig.Colors.TextPrimary, Text = tostring(text or "Slider"), ZIndex = 7 })
    local ValBadge = NewInst("Frame", { Size = UDim2.fromOffset(58, 20), Position = UDim2.new(1, -72, 0, 9), BackgroundColor3 = ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 7 }, Card)
    Round(ValBadge, 6); GlassStroke(ValBadge, 1, 0.75)
    local ValLbl = Label(ValBadge, { Size = UDim2.fromScale(1, 1), Font = ComponentConfig.Fonts.Bold, TextSize = 11, TextColor3 = ComponentConfig.Colors.Accent, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8 })
    local Bar = NewInst("Frame", { Size = UDim2.new(1, -(ComponentConfig.Layout.PaddingX * 2), 0, 5), Position = UDim2.fromOffset(ComponentConfig.Layout.PaddingX, 42), BackgroundColor3 = ComponentConfig.Colors.InputBg, BorderSizePixel = 0, ZIndex = 7 }, Card)
    Round(Bar, 3)
    local Fill = NewInst("Frame", { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 8 }, Bar)
    Round(Fill, 3); AccentGradient(Fill, 0)
    local Thumb = NewInst("Frame", { Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = ComponentConfig.Colors.Knob, BorderSizePixel = 0, ZIndex = 9 }, Fill)
    Round(Thumb, 7)
    local function UpdateVal(newV, fire)
        local mult = 10 ^ decimals; val = math.round(math.clamp(newV, minVal, maxVal) * mult) / mult
        ValLbl.Text = string.format("%." .. decimals .. "f", val); Fill.Size = UDim2.new((val - minVal) / math.max(maxVal - minVal, 1e-6), 0, 1, 0)
        if fire then SafeCall(callback, val) end
    end
    UpdateVal(val, false)
    local sliding = false
    local function SlideFromInput(inp) local rel = math.clamp((inp.Position.X - Bar.AbsolutePosition.X) / math.max(Bar.AbsoluteSize.X, 1), 0, 1); UpdateVal(minVal + (maxVal - minVal) * rel, true) end
    bind(Bar.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then sliding = true; SlideFromInput(inp) end end))
    bind(Services.UserInputService.InputChanged:Connect(function(inp) if sliding and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then SlideFromInput(inp) end end))
    bind(Services.UserInputService.InputEnded:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then sliding = false end end))
    return { Instance = Card, SetValue = function(_, v, fire) UpdateVal(v, fire == true) end, GetValue = function() return val end }
end

-- ==========================================
-- LIBRARY: CreateWindow (Menu Trạng Thái Tự Giãn Rộng Không Thiếu Chữ)
-- ==========================================
local Library = {}

function Library:CreateWindow(opts)
    opts = opts or {}
    local GuiParent = GetGuiParent()
    local brandTitle = opts.Title or "NL HUB"
    local brandSub = opts.SubTitle or "Sea 1 • Kaitun Edition"
    local baseHeaderDesc = opts.HeaderDesc or "Obsidian Glass • Auto Farm & Kaitun"
    local bannerSub = opts.BannerSub or "Donate & Credits"
    local bannerNote = opts.BannerNote or "Cảm ơn bạn đã sử dụng NL HUB! Hỗ trợ Kaitun Sea 1 hoàn chỉnh."
    local footerLeft = opts.FooterLeft or "NL HUB • NHATCO UI v5.2"
    local discordLink = opts.DiscordLink or Constants.DISCORD_LINK
    local accentColor = opts.TitleAccentColor or Theme.AccentCyan
    local toggleKey = opts.ToggleKey or Enum.KeyCode.LeftControl
    local minScale, maxScale = UIConfig.Window.MinScale, UIConfig.Window.MaxScale

    local connections = {}
    local function LocalTrackConn(conn) if conn then table.insert(connections, conn) end; return conn end
    local function CleanupAll() for _, conn in ipairs(connections) do if conn and conn.Connected then conn:Disconnect() end end; table.clear(connections) end

    local ScreenGui = NewInst("ScreenGui", { Name = "NHATCO_MENU_LIBRARY_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 180 }, GuiParent)
    local MiniStatusGui = NewInst("ScreenGui", { Name = "NLHub_MiniStatus_Gui", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 210 }, GuiParent)
    LocalTrackConn(ScreenGui.Destroying:Connect(CleanupAll))

    local BASE_W, BASE_H = UIConfig.Window.BaseWidth, UIConfig.Window.BaseHeight
    local SIDEBAR_W = UIConfig.Sidebar.Width
    local isClosed = false

    local MainFrame = NewInst("Frame", { Name = "MainFrame", Size = UDim2.fromOffset(BASE_W, BASE_H), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Theme.BgDark, BorderSizePixel = 0, ClipsDescendants = true }, ScreenGui)
    Round(MainFrame, UIConfig.Window.Corner); Stroke(MainFrame, Theme.StrokeSubtle, 1.4, 0.2)
    local MainScale = NewInst("UIScale", { Scale = 1 }, MainFrame)

    local function ComputeScale()
        local cam = workspace.CurrentCamera; if not cam then return 1 end
        local vp = cam.ViewportSize; if vp.X <= 0 or vp.Y <= 0 then return 1 end
        return math.clamp(math.min(1.0, (vp.X - 24) / BASE_W, (vp.Y - 24) / BASE_H), minScale, maxScale)
    end
    local function ApplyScale()
        if isClosed or not MainScale.Parent then return end
        MainScale.Scale = ComputeScale()
    end
    ApplyScale()
    if workspace.CurrentCamera then LocalTrackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(ApplyScale)) end

    -- Mini Status UI: Tự giãn chiều ngang theo TextBounds để KHÔNG BAO GIỜ THIẾU CHỮ
    local MiniBar = NewInst("Frame", {
        Name = "MiniStatusBar", Size = UDim2.fromOffset(280, 44), Position = UDim2.new(0.5, 0, 0, 18), AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Theme.BgSidebar, BorderSizePixel = 0, Visible = false, ClipsDescendants = false, ZIndex = 30
    }, MiniStatusGui)
    Round(MiniBar, 22); Stroke(MiniBar, accentColor, 1.3, 0.2)
    local MiniDot = NewInst("Frame", { Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(14, 17), BackgroundColor3 = Theme.Green, BorderSizePixel = 0, ZIndex = 31 }, MiniBar)
    Round(MiniDot, 10)
    local MiniStatusLabel = Label(MiniBar, {
        Text = "NL HUB • Sẵn sàng", Size = UDim2.new(1, -80, 1, 0), Position = UDim2.fromOffset(32, 0),
        Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Theme.TextMain, TextTruncate = Enum.TextTruncate.None, TextWrapped = false, ZIndex = 31
    })
    local ExpandBtn = NewInst("TextButton", {
        Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -36, 0.5, -14),
        BackgroundColor3 = Theme.AccentBlue, Text = "+", TextColor3 = Theme.TextMain,
        Font = Enum.Font.GothamBold, TextSize = 16, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 32
    }, MiniBar)
    Round(ExpandBtn, 14)

    local function UpdateMiniBarWidth()
        if not MiniStatusLabel or not MiniBar then return end
        local textW = MiniStatusLabel.TextBounds.X
        local targetW = math.clamp(textW + 86, 220, 620)
        MiniBar.Size = UDim2.fromOffset(targetW, 44)
    end
    MiniStatusLabel:GetPropertyChangedSignal("TextBounds"):Connect(UpdateMiniBarWidth)

    local Sidebar = NewInst("Frame", { Size = UDim2.new(0, SIDEBAR_W, 1, -38), Position = UDim2.fromOffset(7, 7), BackgroundColor3 = Theme.BgSidebar, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 3 }, MainFrame)
    Round(Sidebar, UIConfig.Sidebar.Corner); Stroke(Sidebar, Theme.StrokeSubtle, 1, 0.45)
    local BrandTitleLbl = Label(Sidebar, { Text = string.upper(brandTitle), Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(14, 14), Font = Enum.Font.GothamBlack, TextSize = 20, ZIndex = 5 })
    AccentGradient(BrandTitleLbl, 0)
    Label(Sidebar, { Text = brandSub, Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(14, 42), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, ZIndex = 5 })

    local TabList = NewInst("ScrollingFrame", { Size = UDim2.new(1, -14, 1, -196), Position = UDim2.fromOffset(7, 68), BackgroundTransparency = 1, ScrollBarThickness = 2, ScrollBarImageColor3 = accentColor, CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, ZIndex = 5 }, Sidebar)
    NewInst("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)

    local PlayerCard = NewInst("Frame", { Size = UDim2.new(1, -16, 0, 68), Position = UDim2.new(0, 8, 1, -120), BackgroundColor3 = Theme.BgCard, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5 }, Sidebar)
    Round(PlayerCard, 12); Stroke(PlayerCard, Theme.StrokeSubtle, 1, 0.4)
    local StatusLbl = Label(PlayerCard, { Text = "• Trạng thái: Sẵn sàng", Size = UDim2.new(1, -16, 0, 18), Position = UDim2.fromOffset(10, 6), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Theme.Green, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6 })
    Label(PlayerCard, { Text = "Player: " .. LocalPlayer.Name, Size = UDim2.new(1, -16, 0, 16), Position = UDim2.fromOffset(10, 25), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6 })
    local MenuLbl = Label(PlayerCard, { Text = "Menu: Đang mở", Size = UDim2.new(1, -16, 0, 16), Position = UDim2.fromOffset(10, 43), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6 })

    local DiscordBtn = NewInst("TextButton", { Size = UDim2.new(1, -16, 0, 34), Position = UDim2.new(0, 8, 1, -44), BackgroundColor3 = Theme.Discord, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5 }, Sidebar)
    Round(DiscordBtn, 12); Icons.Discord(DiscordBtn, Theme.TextMain)
    local DiscordLbl = Label(DiscordBtn, { Text = "Join Discord", Size = UDim2.new(1, -50, 1, 0), Position = UDim2.fromOffset(40, 0), Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 6 })
    DiscordBtn.MouseButton1Click:Connect(function() CopyToClipboard(discordLink); DiscordLbl.Text = "Đã sao chép!"; task.delay(1.2, function() if DiscordLbl.Parent then DiscordLbl.Text = "Join Discord" end end) end)

    local ContentArea = NewInst("Frame", { Size = UDim2.new(1, -(SIDEBAR_W + 21), 1, -38), Position = UDim2.fromOffset(SIDEBAR_W + 14, 7), BackgroundColor3 = Theme.BgContent, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2 }, MainFrame)
    Round(ContentArea, 14); Stroke(ContentArea, Theme.StrokeSubtle, 1, 0.45)

    local TopHeader = NewInst("Frame", { Size = UDim2.new(1, -12, 0, 60), Position = UDim2.fromOffset(6, 6), BackgroundColor3 = Theme.BgSidebar, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6 }, ContentArea)
    Round(TopHeader, 12); Stroke(TopHeader, Theme.StrokeSubtle, 1, 0.4)
    Round(NewInst("Frame", { Size = UDim2.fromOffset(4, 30), Position = UDim2.fromOffset(12, 15), BackgroundColor3 = accentColor, BorderSizePixel = 0, ZIndex = 7 }, TopHeader), 4)

    local HeaderTitle = Label(TopHeader, { Text = string.upper(brandTitle) .. " • Kaitun", Size = UDim2.new(1, -108, 0, 22), Position = UDim2.fromOffset(24, 9), Font = Enum.Font.GothamBold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 })
    Label(TopHeader, { Text = baseHeaderDesc, Size = UDim2.new(1, -108, 0, 18), Position = UDim2.fromOffset(24, 33), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 })

    local MinBtn = NewInst("TextButton", { Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -70, 0, 16), BackgroundColor3 = Theme.BgCard, Text = "—", TextColor3 = Theme.TextMain, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 8 }, TopHeader)
    Round(MinBtn, 8); Stroke(MinBtn, Theme.StrokeSubtle, 1, 0.35)
    local CloseBtn = NewInst("TextButton", { Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -36, 0, 16), BackgroundColor3 = Theme.BgCard, Text = "×", TextColor3 = Theme.TextMain, Font = Enum.Font.GothamBold, TextSize = 18, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 8 }, TopHeader)
    Round(CloseBtn, 8); Stroke(CloseBtn, Theme.StrokeSubtle, 1, 0.35)

    local function HookDrag(handle, target)
        local dragging, dragInput, origin, startPos
        handle.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging, dragInput, origin, startPos = true, inp, inp.Position, target.Position end end)
        LocalTrackConn(Services.UserInputService.InputChanged:Connect(function(inp) if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp == dragInput) then local d = inp.Position - origin; target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end))
        LocalTrackConn(Services.UserInputService.InputEnded:Connect(function(inp) if inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false; dragInput = nil end end))
    end
    HookDrag(TopHeader, MainFrame); HookDrag(MiniBar, MiniBar)

    local PagesHolder = NewInst("Frame", { Size = UDim2.new(1, -8, 1, -74), Position = UDim2.fromOffset(4, 68), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3 }, ContentArea)
    local FooterBar = NewInst("Frame", { Size = UDim2.new(1, -14, 0, 22), Position = UDim2.new(0, 7, 1, -27), BackgroundColor3 = Theme.BgSidebar, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 10 }, MainFrame)
    Round(FooterBar, 10)
    Label(FooterBar, { Text = "Made by chillkid", Size = UDim2.fromOffset(140, 22), Position = UDim2.fromOffset(12, 0), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.TextSub, ZIndex = 11 })
    Label(FooterBar, { Text = footerLeft, Size = UDim2.new(1, -168, 1, 0), Position = UDim2.fromOffset(156, 0), Font = Enum.Font.GothamBold, TextSize = 11, ZIndex = 11 })

    local ConfirmBackdrop = NewInst("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(2, 6, 14), BackgroundTransparency = 0.45, Visible = false, ZIndex = 40 }, ScreenGui)
    local ConfirmBox = NewInst("Frame", { Size = UDim2.fromOffset(340, 148), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Theme.BgSidebar, BorderSizePixel = 0, ZIndex = 41 }, ConfirmBackdrop)
    Round(ConfirmBox, 16); Stroke(ConfirmBox, accentColor, 1.2, 0.25)
    Label(ConfirmBox, { Text = "Xác nhận đóng hoàn toàn UI", Size = UDim2.new(1, -28, 0, 22), Position = UDim2.fromOffset(16, 14), Font = Enum.Font.GothamBold, TextSize = 15, ZIndex = 42 })
    Label(ConfirmBox, { Text = "Bạn có muốn xóa giao diện khỏi màn hình không?", Size = UDim2.new(1, -32, 0, 42), Position = UDim2.fromOffset(16, 40), Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Theme.TextSub, TextWrapped = true, ZIndex = 42 })
    local CancelDestroyBtn = NewInst("TextButton", { Size = UDim2.fromOffset(142, 36), Position = UDim2.new(0, 16, 1, -50), BackgroundColor3 = Theme.BgRow, Text = "Hủy", TextColor3 = Theme.TextMain, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 42 }, ConfirmBox)
    Round(CancelDestroyBtn, 10)
    local AcceptDestroyBtn = NewInst("TextButton", { Size = UDim2.fromOffset(156, 36), Position = UDim2.new(1, -172, 1, -50), BackgroundColor3 = Theme.DangerRed, Text = "Xác nhận", TextColor3 = Theme.TextMain, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 42 }, ConfirmBox)
    Round(AcceptDestroyBtn, 10)

    -- Đóng/Mở trực tiếp gọn gàng (Đã bỏ animation giọt nước)
    local function SetMinimized(flag)
        if isClosed or State.IsMinimized == flag then return end
        State.IsMinimized = flag
        ConfirmBackdrop.Visible = false
        MainFrame.Visible = not flag
        MiniBar.Visible = flag
        MenuLbl.Text = flag and "Menu: Thu nhỏ" or "Menu: Đang mở"
        if not flag then
            State.MenuOpen = true
            ScreenGui.Enabled = true
            ApplyScale()
        else
            UpdateMiniBarWidth()
        end
    end

    local function SetAllMenuOpen(openFlag)
        if isClosed then return end
        State.MenuOpen = openFlag == true
        ScreenGui.Enabled = State.MenuOpen
        if State.MenuOpen then
            State.IsMinimized = false
            MainFrame.Visible = true
            MiniBar.Visible = false
            MenuLbl.Text = "Menu: Đang mở"
            ApplyScale()
        else
            MiniBar.Visible = true
            UpdateMiniBarWidth()
        end
    end

    MinBtn.MouseButton1Click:Connect(function() SetMinimized(true) end)
    ExpandBtn.MouseButton1Click:Connect(function() SetMinimized(false) end)
    CloseBtn.MouseButton1Click:Connect(function() if not isClosed then ConfirmBackdrop.Visible = true end end)
    CancelDestroyBtn.MouseButton1Click:Connect(function() ConfirmBackdrop.Visible = false end)
    AcceptDestroyBtn.MouseButton1Click:Connect(function()
        if isClosed then return end
        isClosed = true; ConfirmBackdrop.Visible = false; MainFrame.Visible = false; MiniBar.Visible = false; CleanupAll()
        if ScreenGui.Parent then ScreenGui:Destroy() end
        if MiniStatusGui.Parent then MiniStatusGui:Destroy() end
    end)

    LocalTrackConn(Services.UserInputService.InputBegan:Connect(function(inp, gp)
        if not gp and not isClosed and toggleKey and inp.KeyCode == toggleKey then
            SetAllMenuOpen(not State.MenuOpen)
            if UI.UpdateOpenBtnVisual then UI.UpdateOpenBtnVisual() end
        end
    end))

    local tabs, activeTab, bannerLabels = {}, nil, {}
    local tabCounter = 1
    local function SelectTab(name)
        activeTab = name; HeaderTitle.Text = string.upper(brandTitle) .. " • " .. name
        for tName, item in pairs(tabs) do
            local sel = (tName == name); item.Page.Visible = sel
            Tween(item.Btn, { BackgroundColor3 = sel and Theme.BgActiveTab or Color3.new(0, 0, 0), BackgroundTransparency = sel and 0 or 1, TextColor3 = sel and Theme.TextMain or Theme.TextSub }, 0.14)
            item.Btn.Font = sel and Enum.Font.GothamBold or Enum.Font.GothamMedium
            item.Bar.Visible = sel; item.SetIcon(sel and accentColor or Theme.TextSub)
        end
    end

    local api = {}
    function api:SetStatus(s, miniText, dotColor)
        if s then StatusLbl.Text = "• " .. tostring(s) end
        if miniText then MiniStatusLabel.Text = tostring(miniText); UpdateMiniBarWidth() end
        if dotColor then MiniDot.BackgroundColor3 = dotColor end
    end
    function api:SetAllMenuOpen(openFlag) SetAllMenuOpen(openFlag) end
    function api:ToggleAllMenu() SetAllMenuOpen(not State.MenuOpen) end
    function api:Destroy()
        if isClosed then return end
        isClosed = true; CleanupAll()
        if ScreenGui.Parent then ScreenGui:Destroy() end
        if MiniStatusGui.Parent then MiniStatusGui:Destroy() end
    end

    function api:AddTab(tabName, tOpts)
        tOpts = tOpts or {}
        local isFirst = (string.lower(tostring(tabName)) == "kaitun")
        local order = isFirst and 1 or (tabCounter + 1)
        if not isFirst then tabCounter = tabCounter + 1 end
        local btn = NewInst("TextButton", { LayoutOrder = order, Size = UDim2.new(1, 0, 0, UIConfig.Sidebar.TabHeight), BackgroundColor3 = Theme.BgActiveTab, BackgroundTransparency = 1, Text = "", TextColor3 = Theme.TextSub, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 6 }, TabList)
        Round(btn, UIConfig.Sidebar.TabCorner)
        local setIcon, hasIcon = CreateTabIcon(btn, tabName, tOpts.Icon, Theme.TextSub)
        btn.Text = (hasIcon and "          " or "    ") .. tabName
        local bar = NewInst("Frame", { Size = UDim2.fromOffset(3, 20), Position = UDim2.new(1, -6, 0.5, -10), BackgroundColor3 = accentColor, BorderSizePixel = 0, Visible = false, ZIndex = 7 }, btn)
        Round(bar, 4)
        local page = NewInst("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScrollBarThickness = 3, ScrollBarImageColor3 = accentColor, CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ElasticBehavior = Enum.ElasticBehavior.Never, BorderSizePixel = 0, Visible = false, ZIndex = 4 }, PagesHolder)
        NewInst("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, page)
        NewInst("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, page)
        if tOpts.Banner then
            local _, noteLabel = Components.CreateBanner(page, { Title = tabName, BrandTitle = brandTitle, BannerSub = bannerSub, BannerNote = bannerNote, AccentColor = accentColor, Decorate = tOpts.Decorate == true })
            table.insert(bannerLabels, noteLabel)
        end
        tabs[tabName] = { Btn = btn, Page = page, Bar = bar, SetIcon = setIcon }
        btn.MouseButton1Click:Connect(function() SelectTab(tabName) end)
        if not activeTab or isFirst then SelectTab(tabName) end
        local tabApi = {}
        function tabApi:AddSection(secTitle)
            local box = Components.CreateSectionContainer(page, secTitle, accentColor)
            local itemOrder = 0
            local function nextOrder() itemOrder += 1; return itemOrder end
            local secApi = {}
            function secApi:AddLabel(o) return Components.CreateLabel(box, o) end
            function secApi:AddParagraph(title, content) return Components.CreateParagraph(box, title, content, nextOrder()) end
            function secApi:AddTextBox(title, placeholder, cb) return Components.CreateTextBox(box, title, placeholder, cb, nextOrder()) end
            function secApi:AddButton(title, desc, cb) return Components.CreateButton(box, title, desc, cb, nextOrder(), LocalTrackConn) end
            function secApi:AddToggle(title, desc, defaultVal, cb) return Components.CreateToggle(box, title, desc, defaultVal, cb, nextOrder(), LocalTrackConn) end
            function secApi:AddSlider(title, minV, maxV, defaultV, decimals, cb) return Components.CreateSlider(box, title, minV, maxV, defaultV, decimals, cb, nextOrder(), LocalTrackConn) end
            function secApi:AddDropdown(title, options, defaultVal, multi, cb) return Components.CreateDropdown(box, title, options, defaultVal, multi, cb, nextOrder(), LocalTrackConn) end
            return secApi
        end
        return tabApi
    end

    return api
end

local Window = Library:CreateWindow({
    Title = "NL HUB",
    SubTitle = "Sea 1 • Kaitun Edition",
    BannerSub = "Donate & Credits",
    BannerNote = "Cảm ơn bạn đã sử dụng NL HUB! Mọi sự ủng hộ giúp nhóm tiếp tục phát triển.",
    DiscordLink = Constants.DISCORD_LINK,
    ToggleKey = Enum.KeyCode.LeftControl,
})

local function ShowNotification(title, msg)
    task.spawn(function()
        local parent = GetGuiParent()
        local noticeGui = parent:FindFirstChild("NHATCO_MENU_NOTICE_UI")
        if not noticeGui then noticeGui = NewInst("ScreenGui", { Name = "NHATCO_MENU_NOTICE_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 220 }, parent) end
        local toast = NewInst("Frame", { Size = UDim2.fromOffset(290, 58), Position = UDim2.new(1, 20, 1, -78), BackgroundColor3 = ComponentConfig.Colors.CardBg, BorderSizePixel = 0, ZIndex = 50 }, noticeGui)
        Round(toast, 10); GlassStroke(toast, 1, 0.45)
        Label(toast, { Text = tostring(title), Size = UDim2.new(1, -20, 0, 18), Position = UDim2.fromOffset(12, 8), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = ComponentConfig.Colors.Accent, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 51 })
        Label(toast, { Text = tostring(msg), Size = UDim2.new(1, -20, 0, 22), Position = UDim2.fromOffset(12, 27), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = ComponentConfig.Colors.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 51 })
        Tween(toast, { Position = UDim2.new(1, -306, 1, -78) }, 0.22)
        task.wait(2.6)
        if toast and toast.Parent then Tween(toast, { Position = UDim2.new(1, 20, 1, -78) }, 0.22); task.wait(0.24); if toast and toast.Parent then toast:Destroy() end end
    end)
end

-- ==========================================
-- 5. NÚT OPEN MENU (ID: 80472688402943)
-- ==========================================
do
    local openGui = NewInst("ScreenGui", { Name = "NLHub_OpenButton_Gui", ResetOnSpawn = false, DisplayOrder = 999 }, GetGuiParent())
    UI.OpenGui = openGui
    local openBtn = NewInst("ImageButton", {
        Name = "OpenMenuButton", AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 42, 0.5, 0), Size = UDim2.fromOffset(56, 56),
        BackgroundColor3 = Color3.fromRGB(14, 20, 34), Image = Constants.OPEN_MENU_ICON,
        ScaleType = Enum.ScaleType.Crop, AutoButtonColor = false
    }, openGui)
    UI.OpenBtn = openBtn; Round(openBtn, 28)
    local stroke = NewInst("UIStroke", { Color = Color3.fromRGB(56, 189, 248), Thickness = 2.4 }, openBtn)
    AccentGradient(stroke, 45)

    local function UpdateOpenBtnVisual()
        Tween(openBtn, { Size = State.MenuOpen and UDim2.fromOffset(56, 56) or UDim2.fromOffset(42, 42) }, 0.18)
        Tween(stroke, { Thickness = State.MenuOpen and 2.4 or 1.6 }, 0.18)
    end
    UI.UpdateOpenBtnVisual = UpdateOpenBtnVisual

    local dragging, moved, dragStart, startPos = false, false, nil, nil
    TrackConn(openBtn.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging, moved, dragStart, startPos = true, false, inp.Position, openBtn.Position end end))
    TrackConn(Services.UserInputService.InputChanged:Connect(function(inp) if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then local d = inp.Position - dragStart; if d.Magnitude > 6 then moved = true end; openBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end))
    TrackConn(Services.UserInputService.InputEnded:Connect(function(inp) if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then dragging = false; if not moved then Window:ToggleAllMenu(); UpdateOpenBtnVisual() end end end))
end

-- ==========================================
-- 6. QUÉT LEVEL, BELI, MASTERY, QUEST & ENEMIES
-- ==========================================
local function FormatTime(sec) sec = math.max(0, math.floor(sec)); return string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60) end
local function FindChildCI(parent, targetName)
    if not parent then return nil end
    local exact = parent:FindFirstChild(targetName); if exact then return exact end
    local lt = string.lower(targetName); for _, c in ipairs(parent:GetChildren()) do if string.lower(c.Name) == lt then return c end end
    return nil
end
local function GetLevelValueObject()
    local d = FindChildCI(LocalPlayer, "Level"); if d and (d:IsA("IntValue") or d:IsA("NumberValue")) then return d end
    local dataFolder = FindChildCI(LocalPlayer, "Data")
    if dataFolder then local dl = FindChildCI(dataFolder, "Level"); if dl and (dl:IsA("IntValue") or dl:IsA("NumberValue")) then return dl end end
    local ls = FindChildCI(LocalPlayer, "leaderstats"); local ll = FindChildCI(ls, "Level")
    if ll and (ll:IsA("IntValue") or ll:IsA("NumberValue")) then return ll end
    return nil
end
local function GetPlayerLevel() local lv = GetLevelValueObject(); return lv and lv.Value or 1 end
local function GetPlayerBeli()
    local ok, val = pcall(function() return LocalPlayer.Data.Beli.Value end)
    if ok and type(val) == "number" then return val end
    local df = FindChildCI(LocalPlayer, "Data"); local b = df and FindChildCI(df, "Beli"); return (b and b.Value) or 0
end
local function GetToolMastery(toolName)
    local ln = string.lower(toolName)
    for _, container in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack") }) do
        if container then
            for _, t in ipairs(container:GetChildren()) do
                if t:IsA("Tool") and string.find(string.lower(t.Name), ln, 1, true) then
                    local lvl = t:FindFirstChild("Level") or t:FindFirstChild("Mastery")
                    if lvl and (lvl:IsA("IntValue") or lvl:IsA("NumberValue")) then return lvl.Value, true end
                    return 0, true
                end
            end
        end
    end
    return 0, false
end
local function HasOwnedItem(itemName)
    local ln = string.lower(itemName)
    for _, container in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack") }) do
        if container then for _, t in ipairs(container:GetChildren()) do if string.find(string.lower(t.Name), ln, 1, true) then return true end end end
    end
    local char = LocalPlayer.Character
    if char and itemName == "Buso" and char:FindFirstChild("HasBuso") then return true end
    return false
end
local function GetAllChests()
    local chests, seen = {}, {}
    local function tryAdd(obj)
        if not obj or seen[obj] then return end
        if string.find(string.lower(obj.Name), "chest") then
            local part = (obj:IsA("BasePart") and obj) or obj:FindFirstChildWhichIsA("BasePart", true)
            if part and part.Transparency < 1 then seen[obj] = true; seen[part] = true; table.insert(chests, { Object = obj, Part = part, Name = obj.Name }) end
        end
    end
    local cm = workspace:FindFirstChild("ChestModels") or workspace:FindFirstChild("Chests")
    if cm then for _, c in ipairs(cm:GetChildren()) do tryAdd(c) end end
    return chests
end
local function GetAllFruits()
    local fruits = {}
    for _, obj in ipairs(workspace:GetChildren()) do
        if string.find(string.lower(obj.Name), "fruit") then
            local handle = obj:FindFirstChild("Handle") or (obj:IsA("BasePart") and obj) or obj:FindFirstChildWhichIsA("BasePart", true)
            if handle then table.insert(fruits, { Object = obj, Part = handle, Name = obj.Name }) end
        end
    end
    return fruits
end
local function IsLegendaryOrHigherFruit(fruitName)
    if DataTables.LegendaryAndMythicalFruits[fruitName] then return true end
    for k, _ in pairs(DataTables.LegendaryAndMythicalFruits) do if string.find(string.lower(fruitName), string.lower(k), 1, true) then return true end end
    return false
end
local function GetQuestForLevel(lvl)
    if lvl >= Config.MaxLevel then return nil end
    for _, q in ipairs(DataTables.Sea1Quests) do if lvl >= q.Min and lvl <= q.Max then return q end end
    return DataTables.Sea1Quests[#DataTables.Sea1Quests]
end
local function InvokeStartQuest(questData) pcall(function() local qr = RemotesFolder and RemotesFolder:FindFirstChild("QuestRequest"); if qr then qr:InvokeServer("StartQuest", { Number = questData.QuestLevel, Table = questData.QuestName }) end end) end
local function InvokeAbandonQuest()
    pcall(function()
        local qr = RemotesFolder and RemotesFolder:FindFirstChild("QuestRequest")
        if qr then qr:InvokeServer("AbandonQuest") elseif RemotesFolder and RemotesFolder:FindFirstChild("CommF_") then RemotesFolder.CommF_:InvokeServer("AbandonQuest") end
    end)
end
local function CheckQuestStatus(expectedMobName)
    local main = PlayerGui and PlayerGui:FindFirstChild("Main"); local qf = main and main:FindFirstChild("Quest")
    if not qf or not qf.Visible then return "NONE" end
    local tl = qf:FindFirstChild("Container") and qf.Container:FindFirstChild("QuestTitle") and qf.Container.QuestTitle:FindFirstChild("Title")
    if tl and tl.Text ~= "" then return string.find(tl.Text, expectedMobName, 1, true) and "MATCH" or "WRONG" end
    return "NONE"
end
local function IsValidNPC(npc)
    if not npc or not npc.Parent then return false end
    local hum = npc:FindFirstChildOfClass("Humanoid"); local hrp = npc:FindFirstChild("HumanoidRootPart")
    return (hum and hrp and hum.Health > 0) and true or false
end
local function GetEnemiesFolder()
    if not EnemiesFolder or not EnemiesFolder.Parent then EnemiesFolder = workspace:FindFirstChild("Enemies") end
    return EnemiesFolder
end
local function GetIslandCFrame(island)
    if not island then return nil end
    if island:IsA("BasePart") then return island.CFrame + Vector3.new(0, 45, 0)
    elseif island:IsA("Model") then
        local sp = island:FindFirstChild("Spawn") or island:FindFirstChild("Center")
        if sp and sp:IsA("BasePart") then return sp.CFrame + Vector3.new(0, 15, 0) end
        if island.PrimaryPart then return island.PrimaryPart.CFrame + Vector3.new(0, 45, 0) end
        local cf, size = island:GetBoundingBox(); return CFrame.new(cf.Position + Vector3.new(0, (size.Y * 0.5) + 15, 0))
    end
    return nil
end

-- ==========================================
-- 7. XÂY DỰNG CÁC TAB
-- ==========================================
local Tabs = {
    Kaitun = Window:AddTab("Kaitun", { Icon = "swords" }),
    Info = Window:AddTab("Thông Tin", { Icon = "info" }),
    Farm = Window:AddTab("Cày Cấp", { Icon = "swords" }),
    Smart = Window:AddTab("Thông Minh", { Icon = "cpu" }),
    Server = Window:AddTab("Server", { Icon = "server" }),
    Shop = Window:AddTab("Cửa Hàng", { Icon = "shopping-bag" }),
    Item = Window:AddTab("Boss & Saber", { Icon = "package" }),
    Stats = Window:AddTab("Chỉ Số", { Icon = "sliders" }),
    Fruits = Window:AddTab("Trái Ác Quỷ", { Icon = "gift" }),
    Islands = Window:AddTab("Dịch Chuyển", { Icon = "map-pin" }),
    ESP = Window:AddTab("Định Vị ESP", { Icon = "eye" }),
    Local = Window:AddTab("Nhân Vật", { Icon = "user" }),
    Settings = Window:AddTab("Cài Đặt", { Icon = "settings" }),
    Donate = Window:AddTab("Donate", { Banner = true, Icon = "heart", Decorate = true }),
}

local function DisableOtherFarmModes(exceptMode)
    if exceptMode ~= "Kaitun" and Config.KaitunEnabled then Config.KaitunEnabled = false; if UI.KaitunToggle then pcall(function() UI.KaitunToggle:SetValue(false) end) end end
    if exceptMode ~= "Level" and Config.AutoFarmLevel then Config.AutoFarmLevel = false; if UI.AutoLevelToggle then pcall(function() UI.AutoLevelToggle:SetValue(false) end) end end
    if exceptMode ~= "Chest" and Config.AutoFarmChest then Config.AutoFarmChest = false; if UI.AutoChestToggle then pcall(function() UI.AutoChestToggle:SetValue(false) end) end end
    if exceptMode ~= "Surrounding" and Config.SurroundingCombat then Config.SurroundingCombat = false; if UI.SurroundingToggle then pcall(function() UI.SurroundingToggle:SetValue(false) end) end end
    if exceptMode ~= "Boss" and Config.AutoFarmBoss then Config.AutoFarmBoss = false; if UI.AutoBossToggle then pcall(function() UI.AutoBossToggle:SetValue(false) end) end end
    if exceptMode ~= "Saber" and Config.AutoSaberPuzzle then Config.AutoSaberPuzzle = false; if UI.AutoSaberToggle then pcall(function() UI.AutoSaberToggle:SetValue(false) end) end end
end

-- TAB KAITUN: CHỈ 1 CHỨC NĂNG DUY NHẤT, KHÔNG CẤU HÌNH THỦ CÔNG
local KaitunSec = Tabs.Kaitun:AddSection("Kaitun Tự Động Toàn Tập")
UI.KaitunStatusParagraph = KaitunSec:AddParagraph("Trạng Thái Kaitun", "Đang chờ kích hoạt Kaitun...")
UI.KaitunToggle = KaitunSec:AddToggle("Kaitun Mode", "Tự động hoàn toàn (Farm, Saber Lv.200+, Võ 300 Mastery, Item 0/5, Ăn Trái xịn)", false, function(state)
    Config.KaitunEnabled = state
    if state then
        DisableOtherFarmModes("Kaitun")
        Config.AttackEnabled = true
        Config.AutoStat = true
        Config.StatTargets = { Defense = true, Melee = true, Sword = false, Gun = false, ["Blox Fruit"] = false }
        if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(true) end) end
        if UI.AutoStatToggle then pcall(function() UI.AutoStatToggle:SetValue(true) end) end
        SaveAutoExecFlag("Kaitun")
        ShowNotification("Kaitun", "Đã bật Kaitun tự động điều chỉnh!")
    else
        Config.AttackEnabled = false
        if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(false) end) end
        ResetAllStates()
        Config.KaitunStatus = "Đã tạm dừng"
        UI.KaitunStatusParagraph:SetDesc("Đã tạm dừng Kaitun")
    end
end)

-- TAB THÔNG TIN
local InfoSec = Tabs.Info:AddSection("Thông Tin Nhân Vật & Server")
UI.InfoServerParagraph = InfoSec:AddParagraph("Trạng Thái Server", "Đang tải...")
UI.InfoActiveParagraph = InfoSec:AddParagraph("Tính Năng Đang Chạy", "Chưa bật chức năng nào")

-- TAB CÀY CẤP
local FarmSec = Tabs.Farm:AddSection("Cày Cấp & Nhiệm Vụ")
UI.QuestParagraph = FarmSec:AddParagraph("Nhiệm vụ hiện tại", "Đang quét...")
UI.FarmWeaponDropdown = FarmSec:AddDropdown("Loại vũ khí", DataTables.WeaponTypes, Config.SelectedWeaponType, false, function(selected)
    if State.SyncingWeapon then return end
    State.SyncingWeapon = true; Config.SelectedWeaponType = selected
    if UI.SettingWeaponDropdown then pcall(function() UI.SettingWeaponDropdown:SetValue(selected) end) end
    SaveSettings(); State.SyncingWeapon = false
end)
UI.AutoLevelToggle = FarmSec:AddToggle("Tự Động Cày Cấp (<= Lv.750)", "Nhận nhiệm vụ & đánh quái tự động", false, function(state)
    Config.AutoFarmLevel = state
    if state then
        DisableOtherFarmModes("Level"); Config.AttackEnabled = true
        if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(true) end) end
        SaveAutoExecFlag("Farm")
    else ResetAllStates() end
end)
UI.AutoChestToggle = FarmSec:AddToggle("Tự Động Nhặt Rương", "Dịch chuyển tới rương gần nhất", false, function(s) Config.AutoFarmChest = s; if s then DisableOtherFarmModes("Chest") else ResetAllStates() end end)
UI.SurroundingToggle = FarmSec:AddToggle("Đánh Quái Xung Quanh", "Đánh quái gần không cần nhiệm vụ", false, function(s)
    Config.SurroundingCombat = s
    if s then DisableOtherFarmModes("Surrounding"); Config.AttackEnabled = true; if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(true) end) end
    else ResetAllStates() end
end)

-- TAB THÔNG MINH: CHỈ CÓ 1 CHỨC NĂNG LÀ AUTO ĐIỀU CHỈNH ĐỘ CAO
local SmartSec = Tabs.Smart:AddSection("Thông Minh")
SmartSec:AddToggle("Auto Điều Chỉnh Độ Cao", "Tự chỉnh độ cao thuận tiện khi đánh quái", Config.Smart.AutoHeight, function(s)
    Config.Smart.AutoHeight = s; SaveSettings()
end)

-- TAB SERVER (ĐẦY ĐỦ CHỨC NĂNG SERVER & SERVER HOP HOẠT ĐỘNG THỰC TẾ)
local function ExecuteServerHop(lowPlayerMode)
    SetupQueueOnTeleport()
    SaveAutoExecFlag(Config.KaitunEnabled and "Kaitun" or (Config.AutoFarmLevel and "Farm" or "None"))
    ShowNotification("Server Hop", lowPlayerMode and "Đang tìm server ít người..." or "Đang tìm server mới...")
    task.spawn(function()
        local sortOrder = lowPlayerMode and "Asc" or "Desc"
        local ok, raw = pcall(function()
            return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=" .. sortOrder .. "&limit=100")
        end)
        if not ok or not raw then ShowNotification("Lỗi Server", "Không thể lấy danh sách server!"); return end
        local okDec, res = pcall(function() return Services.HttpService:JSONDecode(raw) end)
        if not okDec or type(res) ~= "table" or type(res.data) ~= "table" then ShowNotification("Lỗi Server", "Dữ liệu server không hợp lệ!"); return end

        local candidates = {}
        for _, srv in ipairs(res.data) do
            if type(srv) == "table" and srv.id and srv.id ~= game.JobId and (srv.playing or 0) < (srv.maxPlayers or 12) then
                table.insert(candidates, srv)
            end
        end
        if #candidates == 0 then ShowNotification("Server Hop", "Không tìm thấy server phù hợp!"); return end

        local target = lowPlayerMode and candidates[1] or candidates[math.random(1, #candidates)]
        Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, target.id, LocalPlayer)
    end)
end

local ServerSec1 = Tabs.Server:AddSection("Thông Tin & Tham Gia Server")
UI.ServerInfoParagraph = ServerSec1:AddParagraph("Server Hiện Tại", "PlaceId: " .. tostring(game.PlaceId) .. "\nJobId: " .. tostring(game.JobId))
ServerSec1:AddButton("Sao Chép JobId Server", "Copy ID server hiện tại", function()
    CopyToClipboard(game.JobId)
    ShowNotification("Server", "Đã sao chép JobId!")
end)
ServerSec1:AddTextBox("Nhập JobId Server", "Dán JobId vào đây...", function(txt)
    State.JobIdInput = string.gsub(tostring(txt or ""), "%s+", "")
end)
ServerSec1:AddButton("Vào Server Theo JobId", "Teleport tới JobId đã nhập", function()
    if State.JobIdInput == "" then ShowNotification("Server", "Vui lòng nhập JobId trước!"); return end
    SetupQueueOnTeleport()
    SaveAutoExecFlag(Config.KaitunEnabled and "Kaitun" or (Config.AutoFarmLevel and "Farm" or "None"))
    Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, State.JobIdInput, LocalPlayer)
end)

local ServerSec2 = Tabs.Server:AddSection("Đổi Server & Rejoin")
ServerSec2:AddButton("Rejoin Server Hiện Tại", "Vào lại đúng server này", function()
    SetupQueueOnTeleport()
    SaveAutoExecFlag(Config.KaitunEnabled and "Kaitun" or (Config.AutoFarmLevel and "Farm" or "None"))
    Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)
ServerSec2:AddButton("Server Hop (Ngẫu Nhiên)", "Chuyển sang server khác còn chỗ", function()
    ExecuteServerHop(false)
end)
ServerSec2:AddButton("Server Hop Ít Người (Low Server)", "Tìm server ít người chơi nhất", function()
    ExecuteServerHop(true)
end)

-- TAB CỬA HÀNG
local function InvokeRemote(remoteName, ...)
    local r = RemotesFolder and RemotesFolder:FindFirstChild(remoteName)
    if not r then ShowNotification("Lỗi Remote", "Không tìm thấy Remotes." .. remoteName); return false end
    local args = { ... }
    local ok, res = pcall(function() return r:InvokeServer(table.unpack(args)) end)
    ShowNotification(remoteName, ok and ("Thành công: " .. tostring(res or "OK")) or ("Lỗi: " .. tostring(res)))
    return ok
end
local MeleeShopSec = Tabs.Shop:AddSection("Cửa Hàng Võ Thuật")
for _, m in ipairs(DataTables.Sea1MeleeProgression) do
    MeleeShopSec:AddButton("Học " .. m.Display .. " (" .. tostring(m.Price / 1000) .. "k)", "Tele NPC & Mua", function()
        MoveToCFrame(m.NPC); task.wait(0.35); InvokeRemote("FightStyleRequest", "Buy", m.Name)
    end)
end
local SkillShopSec = Tabs.Shop:AddSection("Kỹ Năng & Trang Bị Sea 1")
for _, item in ipairs(DataTables.Sea1BuyItems) do
    SkillShopSec:AddButton("Mua " .. item.Name, "Tele NPC & Mua", function()
        if item.NPC then MoveToCFrame(item.NPC); task.wait(0.35) end
        if item.Type == "Teacher" then InvokeRemote("AbilityTeacherRequest", "Buy", item.Arg)
        elseif item.Type == "Ken" then InvokeRemote("COMMMMMM", item.Cmd, item.Arg)
        else InvokeRemote("CommF_", item.Cmd, item.Arg) end
    end)
end

-- TAB BOSS & SABER
local Saber = {
    Config = { BossNames = { "Saber Expert", "Shanks", "Shank" }, MobLeaderNames = { "Mob Leader" }, SickManFallbackCF = CFrame.new(1454, 88, -1391), RichManFallbackCF = CFrame.new(-1147, 15, 3828), PirateMobFallbackCF = CFrame.new(-2856, 15, 5342) },
    StepDone = { Plates = false, BurnedDoor = false, CupFilled = false, ShankPuzzle = false, RichManStarted = false, MobLeaderKilled = false, FinalOpened = false, Completed = false },
    PickupAttempts = { Torch = 0, Cup = 0, Max = 5 }
}
local BossSec = Tabs.Item:AddSection("Săn Boss Sea 1")
BossSec:AddDropdown("Chọn Boss cần săn", DataTables.Sea1BossList, Config.SelectedBoss, false, function(s) Config.SelectedBoss = s; SaveSettings() end)
UI.AutoBossToggle = BossSec:AddToggle("Tự Động Săn Boss Sea 1", "Tìm & đánh Boss đã chọn", false, function(s)
    Config.AutoFarmBoss = s
    if s then DisableOtherFarmModes("Boss"); Config.AttackEnabled = true; if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(true) end) end
    else ResetAllStates() end
end)
local SaberSec = Tabs.Item:AddSection("Nhiệm Vụ Kiếm Saber (Lv. 200+)")
UI.SaberParagraph = SaberSec:AddParagraph("Tiến độ Saber", "Chờ bật Auto Saber (Lv.200+)")
function Saber.SetPlan(txt) pcall(function() UI.SaberParagraph:SetDesc("Định làm: " .. tostring(txt)) end) end
UI.AutoSaberToggle = SaberSec:AddToggle("Tự Động Làm Nhiệm Vụ Saber", "Hoàn thành 7 bước mở khóa Saber", false, function(state)
    if state then
        local lvl = GetPlayerLevel()
        if lvl < 200 then Config.AutoSaberPuzzle = false; pcall(function() UI.AutoSaberToggle:SetValue(false) end); ShowNotification("Từ chối Saber", "Yêu cầu Lv.200+"); return end
        Saber.StepDone.Completed = false; Config.AutoSaberPuzzle = true; DisableOtherFarmModes("Saber"); Config.AttackEnabled = true
        if UI.AttackToggle then pcall(function() UI.AttackToggle:SetValue(true) end) end
    else Config.AutoSaberPuzzle = false; ResetAllStates(); Saber.SetPlan("Đã tạm dừng Auto Saber") end
end)

-- TAB CHỈ SỐ
local StatSec = Tabs.Stats:AddSection("Tự Động Cộng Chỉ Số")
UI.AutoStatToggle = StatSec:AddToggle("Tự Động Cộng Điểm Chỉ Số", "Mặc định ưu tiên Máu & Võ", Config.AutoStat, function(state) Config.AutoStat = state; SaveSettings() end)
StatSec:AddSlider("Số điểm cộng mỗi lần", 1, 50, Config.StatPoints, 0, function(val) Config.StatPoints = math.max(1, math.floor(val)); SaveSettings() end)
for _, sInfo in ipairs({
    { Key = "Defense", Label = "Ưu Tiên Máu & Giáp (Defense)" },
    { Key = "Melee", Label = "Ưu Tiên Võ Thuật (Melee)" },
    { Key = "Sword", Label = "Cộng Kiếm (Sword)" },
    { Key = "Gun", Label = "Cộng Súng (Gun)" },
    { Key = "Blox Fruit", Label = "Cộng Trái Ác Quỷ (Blox Fruit)" }
}) do
    StatSec:AddToggle(sInfo.Label, nil, Config.StatTargets[sInfo.Key] == true, function(state) Config.StatTargets[sInfo.Key] = state; SaveSettings() end)
end

-- TAB TRÁI ÁC QUỶ
local FruitSec = Tabs.Fruits:AddSection("Trái Ác Quỷ & Stock")
FruitSec:AddToggle("Tự Động Nhặt Trái Rơi", "Tự bay tới trái khi xuất hiện", Config.AutoTeleFruits, function(s) Config.AutoTeleFruits = s; if not s then StopTween() end end)
FruitSec:AddButton("Quay Trái Ngẫu Nhiên (BFRandom)", "Dùng Beli quay trái", function() InvokeRemote("BFRandom", "Buy") end)
FruitSec:AddDropdown("Chọn Trái Stock muốn mua", DataTables.AllFruitsList, Config.SelectedStockFruit, false, function(val) Config.SelectedStockFruit = val; SaveSettings() end)
FruitSec:AddButton("Mua Trái Stock Đã Chọn", "FruitStockRequest", function()
    local fName = Config.SelectedStockFruit
    pcall(function() local sr = RemotesFolder and RemotesFolder:FindFirstChild("FruitStockRequest"); if sr then sr:InvokeServer("BuyBeli", { Fruit = fName }); sr:InvokeServer("Buy", fName) end end)
    ShowNotification("Mua Trái Stock", "Đã gửi yêu cầu mua: " .. tostring(fName))
end)

-- TAB DỊCH CHUYỂN
local IslandSec = Tabs.Islands:AddSection("Dịch Chuyển Đảo Sea 1")
IslandSec:AddButton("Dừng Di Chuyển Ngay", "Hủy Tween & mở khóa vật lý", function() StopTween(); local c = LocalPlayer.Character; if c then SetPhysicsLock(c:FindFirstChild("HumanoidRootPart"), false) end end)
do
    local mapFolder = workspace:FindFirstChild("Map")
    if mapFolder then
        for _, island in ipairs(mapFolder:GetChildren()) do
            IslandSec:AddButton("Đi tới Đảo: " .. island.Name, "Teleport / Tween", function() local cf = GetIslandCFrame(island); if cf then DisableOtherFarmModes("None"); MoveToCFrame(cf) end end)
        end
    end
end

-- TAB ESP
local function ClearESP(espType)
    for _, obj in ipairs(workspace:GetDescendants()) do if obj:IsA("BillboardGui") and obj.Name == "NLHud_ESP" and (not espType or obj:GetAttribute("ESPType") == espType) then obj:Destroy() end end
end
local EspSec = Tabs.ESP:AddSection("Định Vị (ESP)")
EspSec:AddToggle("Định Vị Người Chơi (ESP Player)", "Hiển thị tên & khoảng cách", Config.ESP.Player, function(s) Config.ESP.Player = s; if not s then ClearESP("Player") end; SaveSettings() end)
EspSec:AddToggle("Định Vị Trái Ác Quỷ (ESP Fruit)", "Hiển thị trái rơi trên map", Config.ESP.Fruits, function(s) Config.ESP.Fruits = s; if not s then ClearESP("Fruit") end; SaveSettings() end)
EspSec:AddToggle("Định Vị Rương Báu (ESP Chest)", "Hiển thị vị trí rương", Config.ESP.Chests, function(s) Config.ESP.Chests = s; if not s then ClearESP("Chest") end; SaveSettings() end)
EspSec:AddToggle("Định Vị Các Đảo (ESP Island)", "Hiển thị tên đảo & khoảng cách", Config.ESP.Islands, function(s) Config.ESP.Islands = s; if not s then ClearESP("Island") end; SaveSettings() end)

-- TAB NHÂN VẬT
local MoveSec = Tabs.Local:AddSection("Di Chuyển Nhân Vật")
MoveSec:AddToggle("Bay Tự Do (Fly)", "Hỗ trợ PC & Mobile", Config.Local.FlyEnabled, function(s) Config.Local.FlyEnabled = s; SaveSettings() end)
MoveSec:AddSlider("Tốc độ bay", 20, 300, Config.Local.FlySpeed, 0, function(v) Config.Local.FlySpeed = v; SaveSettings() end)
MoveSec:AddToggle("Tăng Tốc Độ Chạy", "Bật WalkSpeed", Config.Local.SpeedEnabled, function(s) Config.Local.SpeedEnabled = s; SaveSettings() end)
MoveSec:AddSlider("Chỉ số Speed", 16, 300, Config.Local.WalkSpeed, 0, function(v) Config.Local.WalkSpeed = v; SaveSettings() end)
MoveSec:AddToggle("Nhảy Vô Hạn (Inf Jump)", "Nhảy liên tục trên không", Config.Local.InfJump, function(s) Config.Local.InfJump = s; SaveSettings() end)

-- TAB CÀI ĐẶT
local CombatCfgSec = Tabs.Settings:AddSection("Cấu Hình Chiến Đấu")
CombatCfgSec:AddDropdown("Kiểu di chuyển", DataTables.MoveModes, Config.MoveMode, false, function(v) Config.MoveMode = v; SaveSettings() end)
CombatCfgSec:AddDropdown("Tư thế đánh quái", DataTables.BodyPostures, Config.BodyPosture, false, function(v) Config.BodyPosture = v; SaveSettings() end)
UI.HeightSlider = CombatCfgSec:AddSlider("Độ cao đứng đánh quái", 3.0, 18.0, Config.Height, 1, function(v) Config.Height = v; SaveSettings() end)
UI.AttackToggle = CombatCfgSec:AddToggle("Tự Động Đánh M1 (M1Remote)", "Dùng M1Remote:FireServer(1)", Config.AttackEnabled, function(s) Config.AttackEnabled = s end)
UI.SettingWeaponDropdown = CombatCfgSec:AddDropdown("Loại vũ khí", DataTables.WeaponTypes, Config.SelectedWeaponType, false, function(selected)
    if State.SyncingWeapon then return end
    State.SyncingWeapon = true; Config.SelectedWeaponType = selected
    if UI.FarmWeaponDropdown then pcall(function() UI.FarmWeaponDropdown:SetValue(selected) end) end
    SaveSettings(); State.SyncingWeapon = false
end)
CombatCfgSec:AddToggle("Đi Trên Mặt Nước", "Tạo sàn ẩn trên mặt biển", Config.WalkOnWater, function(s) Config.WalkOnWater = s; SaveSettings() end)
CombatCfgSec:AddToggle("Tự Động Bật Haki Vũ Trang", "Tự kích hoạt Buso Haki", Config.AutoHaki, function(s) Config.AutoHaki = s; SaveSettings() end)

local SysSec = Tabs.Settings:AddSection("Bảo Vệ & Tiện Ích")
SysSec:AddToggle("Anti-Ban & Chống AFK", "Giới hạn tốc độ an toàn & chống AFK", Config.AntiBan, function(s) Config.AntiBan = s; Config.AntiAfk = s; SaveSettings() end)
SysSec:AddToggle("Auto Executor (Tự Chạy Khi Hop)", "Tự chạy lại script khi đổi/hop server", Config.AutoExecutor, function(s) Config.AutoExecutor = s; SaveSettings() end)
SysSec:AddButton("Nhập Toàn Bộ Code EXP & Beli", "Redeem Codes Sea 1", function()
    task.spawn(function()
        local r = RemotesFolder and (RemotesFolder:FindFirstChild("Redeem") or RemotesFolder:FindFirstChild("CommF_"))
        if not r then ShowNotification("Code", "Không tìm thấy Remote nhập Code!"); return end
        for _, code in ipairs(DataTables.Sea1Codes) do pcall(function() r:InvokeServer(code) end); task.wait(0.25) end
        ShowNotification("Code", "Đã thử nhập toàn bộ Code!")
    end)
end)
SysSec:AddButton("Tối Ưu FPS (Giảm Lag)", "Tắt bóng & hiệu ứng nặng", function()
    pcall(function() Services.Lighting.GlobalShadows = false; for _, v in ipairs(workspace:GetDescendants()) do if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end end end)
    ShowNotification("FPS Boost", "Đã tối ưu đồ họa!")
end)

-- TAB DONATE
local CreatorSec = Tabs.Donate:AddSection("Người Sáng Tạo")
CreatorSec:AddLabel({ Icon = "crown", IconColor = Theme.Gold, StrokeColor = Theme.Gold, Title = "chillkid", TitleColor = Theme.Gold, Subtitle = "- người tạo chính." })
local DonateSec = Tabs.Donate:AddSection("Ủng Hộ & Cộng Đồng")
DonateSec:AddButton("Ủng hộ qua Link (Ko-fi)", Constants.DONATE_LINK_URL, function() CopyToClipboard(Constants.DONATE_LINK_URL); ShowNotification("Donate", "Đã sao chép link Donate!") end)
DonateSec:AddButton("Tham gia Discord Nhóm", Constants.DISCORD_LINK, function() CopyToClipboard(Constants.DISCORD_LINK); ShowNotification("Discord", "Đã sao chép link Discord!") end)

-- ==========================================
-- 8. LOGIC SABER PUZZLE
-- ==========================================
function Saber.GetHRP() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") end
function Saber.FindTool(toolName)
    local ln = string.lower(toolName)
    for _, c in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack") }) do
        if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") and string.find(string.lower(t.Name), ln, 1, true) then return t end end end
    end
    return nil
end
function Saber.EquipTool(toolName)
    local t = Saber.FindTool(toolName); local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if t and hum and t.Parent ~= LocalPlayer.Character then pcall(function() hum:EquipTool(t) end); task.wait(0.15) end; return t
end
function Saber.AntiFlingTeleport(cf)
    local char = LocalPlayer.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not cf then return false end
    PreventCharacterFling(char, hum); SetPhysicsLock(hrp, true, cf); ZeroVelocity(hrp)
    pcall(function() hrp.CFrame = cf end); task.wait(0.06); ZeroVelocity(hrp); return true
end
function Saber.TriggerObject(obj, holdTime, extraTouchPart)
    if not obj then return false end
    local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true); local hrp = Saber.GetHRP()
    if part and hrp then
        Saber.AntiFlingTeleport(part.CFrame * CFrame.new(0, 3, 0)); task.wait(0.06)
        if firetouchinterest then
            pcall(function() firetouchinterest(hrp, part, 0); task.wait(holdTime or 0.15); firetouchinterest(hrp, part, 1) end)
            if extraTouchPart then pcall(function() firetouchinterest(extraTouchPart, part, 0); task.wait(holdTime or 0.18); firetouchinterest(extraTouchPart, part, 1) end) end
        end
        if holdTime and holdTime > 0 then task.wait(holdTime) end
    end
    SetPhysicsLock(hrp, false); return true
end
function Saber.IsCurtainBurned(desert)
    local burn = desert and desert:FindFirstChild("Burn"); if not burn then return true end
    for _, d in ipairs(burn:GetDescendants()) do if d:IsA("BasePart") and d.Name ~= "Fire" and (d.CanCollide == false or d.Transparency >= 0.8) then return true end end
    return false
end
function Saber.IsCupFilled(cup)
    if not cup then return false end; local ln = string.lower(cup.Name)
    return (string.find(ln, "water") or string.find(ln, "filled")) and true or false
end
function Saber.FindEnemyByNames(namesList)
    local f = GetEnemiesFolder(); if not f then return nil end
    for _, mob in ipairs(f:GetChildren()) do
        local hum = mob:FindFirstChildOfClass("Humanoid"); local hrp = mob:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then for _, tn in ipairs(namesList) do if string.find(string.lower(mob.Name), string.lower(tn), 1, true) then return mob end end end
    end
    return nil
end
function Saber.KillEnemy(enemy)
    EquipBestWeapon()
    while (Config.AutoSaberPuzzle or Config.KaitunEnabled) and enemy and enemy.Parent do
        local hum = enemy:FindFirstChildOfClass("Humanoid"); local eHrp = enemy:FindFirstChild("HumanoidRootPart")
        if not hum or not eHrp or hum.Health <= 0 then State.LockedCombatCFrame = nil; local hrp = Saber.GetHRP(); if hrp then SetPhysicsLock(hrp, false) end; return true end
        local cf = GetCombatCFrame(eHrp.Position); State.LockedCombatCFrame = cf; Saber.AntiFlingTeleport(cf); FireM1Once(); task.wait(0.09)
    end
    return false
end
function Saber.RunStep()
    if Saber.StepDone.Completed then return true end
    local map = workspace:FindFirstChild("Map"); local jungle = map and map:FindFirstChild("Jungle"); local desert = map and map:FindFirstChild("Desert"); local ice = map and map:FindFirstChild("Ice"); local finalObj = jungle and jungle:FindFirstChild("Final")
    if Saber.FindTool("Saber") then Saber.StepDone.Completed = true; Saber.SetPlan("Đã có Saber!"); return true end
    local boss = Saber.FindEnemyByNames(Saber.Config.BossNames)
    if boss or (finalObj and ((finalObj:IsA("BasePart") and not finalObj.CanCollide) or not finalObj.Parent)) then
        Saber.StepDone.FinalOpened = true
        if boss then Saber.SetPlan("Đang hạ Boss Saber Expert..."); if Saber.KillEnemy(boss) then Saber.StepDone.Completed = true; return true end
        else Saber.SetPlan("Cửa đã mở, chờ Boss Saber spawn...") end
        return false
    end
    if Saber.FindTool("Relic") then local relic = Saber.EquipTool("Relic"); if finalObj then Saber.TriggerObject(finalObj, 0.3, relic and relic:FindFirstChild("Handle")) end; return false end
    if not Saber.StepDone.Plates then
        local pf = jungle and jungle:FindFirstChild("QuestPlates"); if pf then for _, p in ipairs(pf:GetChildren()) do Saber.TriggerObject(p, 0.2) end end; Saber.StepDone.Plates = true
    elseif not Saber.StepDone.BurnedDoor then
        if Saber.IsCurtainBurned(desert) then Saber.StepDone.BurnedDoor = true; return false end
        local torch = Saber.FindTool("Torch")
        if not torch and Saber.PickupAttempts.Torch < Saber.PickupAttempts.Max then Saber.PickupAttempts.Torch += 1; local holder = jungle and jungle:FindFirstChild("Holder"); if holder then Saber.TriggerObject(holder, 0.2) end
        elseif not torch then Saber.StepDone.BurnedDoor = true
        else Saber.EquipTool("Torch"); local fire = desert and desert:FindFirstChild("Burn") and desert.Burn:FindFirstChild("Fire"); if fire then Saber.TriggerObject(fire, 0.3, torch:FindFirstChild("Handle")) end; if Saber.IsCurtainBurned(desert) then Saber.StepDone.BurnedDoor = true end end
    elseif not Saber.StepDone.CupFilled then
        local cup = Saber.FindTool("Cup")
        if not cup and Saber.PickupAttempts.Cup < Saber.PickupAttempts.Max then Saber.PickupAttempts.Cup += 1; local dc = desert and desert:FindFirstChild("Cup"); if dc then Saber.TriggerObject(dc, 0.2) end
        elseif not cup or Saber.IsCupFilled(cup) then Saber.StepDone.CupFilled = true
        else Saber.EquipTool("Cup"); local drop = ice and ice:FindFirstChild("ParticleDrop"); if drop then Saber.AntiFlingTeleport(drop.CFrame * CFrame.new(0, -4, 0)); task.wait(0.8) end end
    elseif not Saber.StepDone.ShankPuzzle then
        Saber.AntiFlingTeleport(Saber.Config.SickManFallbackCF); Saber.EquipTool("Cup"); pcall(function() RemotesFolder.ShankPuzzleRequest:InvokeServer() end); Saber.StepDone.ShankPuzzle = true
    elseif not Saber.StepDone.RichManStarted then
        Saber.AntiFlingTeleport(Saber.Config.RichManFallbackCF * CFrame.new(0, 2.5, -3)); pcall(function() RemotesFolder.RichManRequest:InvokeServer("Talk") end); Saber.StepDone.RichManStarted = true
    elseif not Saber.StepDone.MobLeaderKilled then
        local ml = Saber.FindEnemyByNames(Saber.Config.MobLeaderNames); if ml then if Saber.KillEnemy(ml) then Saber.StepDone.MobLeaderKilled = true end else Saber.AntiFlingTeleport(Saber.Config.PirateMobFallbackCF) end
    else
        Saber.AntiFlingTeleport(Saber.Config.RichManFallbackCF * CFrame.new(0, 2.5, -3)); pcall(function() RemotesFolder.RichManRequest:InvokeServer("Talk") end)
    end
    return false
end

-- ==========================================
-- 9. VÒNG LẶP THÔNG MINH, CÁCH GOM CŨ & KAITUN
-- ==========================================
local function RunSmartCombatAdvisor(targetModel, myHum)
    if not Config.Smart.AutoHeight or not targetModel then return end
    local now = os.clock()
    local tHum = targetModel:FindFirstChildOfClass("Humanoid")
    if tHum and tHum.Health > 0 then
        if State.SmartLastTarget ~= targetModel then
            State.SmartLastTarget = targetModel; State.SmartLastTargetHP = tHum.Health; State.SmartLastDmgTime = now
        elseif (now - State.SmartLastDmgTime) >= 1.25 then
            if tHum.Health >= (State.SmartLastTargetHP or tHum.Health) then
                Config.Height = math.max(Config.Smart.MinHeight, math.floor((Config.Height - 0.5) * 10 + 0.5) / 10)
                if UI.HeightSlider then pcall(function() UI.HeightSlider:SetValue(Config.Height) end) end
            end
            State.SmartLastTargetHP = tHum.Health; State.SmartLastDmgTime = now
        end
    end
    if myHum and myHum.Health > 0 then
        if State.SmartLastMyHP and myHum.Health < State.SmartLastMyHP then
            Config.Height = math.min(Config.Smart.MaxHeight, math.floor((Config.Height + 1.0) * 10 + 0.5) / 10)
            if UI.HeightSlider then pcall(function() UI.HeightSlider:SetValue(Config.Height) end) end
        end
        State.SmartLastMyHP = myHum.Health
    end
end

-- Sử dụng lại cách gom quái cũ (TaggedMobs + isSweepingHits + MobGrouper)
local function FarmLevelStep(targetMaxLv)
    local char = LocalPlayer.Character
    local myHRP = char and char:FindFirstChild("HumanoidRootPart")
    local myHum = char and char:FindFirstChildOfClass("Humanoid")
    local folder = GetEnemiesFolder()
    if not myHRP or not folder then return false end

    local lvl = GetPlayerLevel()
    if lvl >= targetMaxLv then return true end
    local q = GetQuestForLevel(lvl)
    if not q then return true end

    local qKey = q.QuestName .. tostring(q.QuestLevel)
    if State.lastQuestName ~= qKey then
        State.lastQuestName = qKey; Config.LockedTarget = nil; table.clear(State.TaggedMobs); State.remoteQuestAttempts = 0
        if UI.QuestParagraph then UI.QuestParagraph:SetTitle(string.format("Lv.%d | Quái: %s", lvl, q.Mob)) end
    end

    local qState = CheckQuestStatus(q.Mob)
    if qState == "WRONG" then
        State.LockedCombatCFrame = nil; Config.LockedTarget = nil; State.CurrentCombatTarget = nil; table.clear(State.TaggedMobs); StopTween()
        if tick() - State.lastQuestTick > 1 then State.lastQuestTick = tick(); State.remoteQuestAttempts = 0; InvokeAbandonQuest() end
    elseif qState == "NONE" then
        State.LockedCombatCFrame = nil; State.CurrentCombatTarget = nil
        if Config.RemoteQuest and State.remoteQuestAttempts < 3 then
            MoveToCFrame(q.Spawn + Vector3.new(0, 15, 0))
            if tick() - State.lastQuestTick > 1.0 then State.lastQuestTick = tick(); State.remoteQuestAttempts += 1; InvokeStartQuest(q) end
        else
            local dist = (myHRP.Position - q.NPC.Position).Magnitude
            MoveToCFrame(q.NPC)
            if dist <= 25 and (tick() - State.lastQuestTick > 1.0) then State.lastQuestTick = tick(); InvokeStartQuest(q) end
        end
    else
        State.remoteQuestAttempts = 0; EquipBestWeapon()
        local candidates, group = {}, {}
        for _, npc in ipairs(folder:GetChildren()) do
            if (npc.Name == q.Mob or string.find(npc.Name, q.Mob, 1, true)) and IsValidNPC(npc) then
                local d = (npc.HumanoidRootPart.Position - myHRP.Position).Magnitude
                if d <= Config.PullRadius then table.insert(candidates, { npc = npc, dist = d }) end
            end
        end
        table.sort(candidates, function(a, b) return a.dist < b.dist end)
        for i = 1, math.min(#candidates, Config.MaxHitMobs) do table.insert(group, candidates[i].npc) end

        if #group == 0 then
            State.LockedCombatCFrame = nil; Config.LockedTarget = nil; State.CurrentCombatTarget = nil
            MoveToCFrame(q.Spawn + Vector3.new(0, 15, 0))
        else
            local untagged = {}
            if Config.MultiHitEnabled then
                for _, npc in ipairs(group) do if not State.TaggedMobs[npc] and IsValidNPC(npc) then table.insert(untagged, npc) end end
            end
            if #untagged > 0 then
                State.isSweepingHits = true; StopTween()
                for _, npc in ipairs(untagged) do
                    if not (Config.AutoFarmLevel or Config.KaitunEnabled) then break end
                    if IsValidNPC(npc) then
                        State.CurrentCombatTarget = npc
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        local startHP, hitStart, okHit = hum and hum.Health or 0, tick(), false
                        while (Config.AutoFarmLevel or Config.KaitunEnabled) and IsValidNPC(npc) do
                            local cf = GetCombatCFrame(npc.HumanoidRootPart.Position)
                            State.LockedCombatCFrame = cf; SetPhysicsLock(myHRP, true, cf); myHRP.CFrame = cf
                            ExecuteAnyEnabledAttack()
                            if (hum and hum.Health or 0) < startHP then okHit = true; break end
                            if tick() - hitStart >= 1.8 then break end
                            task.wait(math.max(Config.AttackDelay, 0.06))
                        end
                        if okHit or not IsValidNPC(npc) then State.TaggedMobs[npc] = true end
                        task.wait(Config.HitStepDelay)
                    end
                end
                State.isSweepingHits = false
                for _, npc in ipairs(group) do if IsValidNPC(npc) then Config.LockedTarget = npc; break end end
            else
                if not IsValidNPC(Config.LockedTarget) then Config.LockedTarget = group[1] end
                local target = Config.LockedTarget; State.CurrentCombatTarget = target
                if IsValidNPC(target) then
                    RunSmartCombatAdvisor(target, myHum)
                    if Config.Smart.MobGrouper then
                        for _, m in ipairs(group) do
                            if m ~= target and IsValidNPC(m) then
                                pcall(function() m.HumanoidRootPart.CFrame = target.HumanoidRootPart.CFrame; ZeroVelocity(m.HumanoidRootPart) end)
                            end
                        end
                    end
                    local cf = GetCombatCFrame(target.HumanoidRootPart.Position)
                    if (myHRP.Position - cf.Position).Magnitude > 25 then State.LockedCombatCFrame = nil; MoveToCFrame(cf)
                    else StopTween(); State.LockedCombatCFrame = cf; SetPhysicsLock(myHRP, true, cf); myHRP.CFrame = cf end
                else State.LockedCombatCFrame = nil end
            end
        end
    end
    return false
end

local function ProcessKaitunStep()
    local lvl = GetPlayerLevel()
    local beli = GetPlayerBeli()

    -- 1. Nhặt & Ăn Trái Huyền Thoại trở lên
    local fruits = GetAllFruits()
    for _, f in ipairs(fruits) do
        if IsLegendaryOrHigherFruit(f.Name) then
            Config.KaitunStatus = "Nhặt & Ăn Trái: " .. f.Name
            MoveToCFrame(f.Part.CFrame); task.wait(0.35)
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if bp then
                for _, item in ipairs(bp:GetChildren()) do
                    if item:IsA("Tool") and IsLegendaryOrHigherFruit(item.Name) then
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then pcall(function() hum:EquipTool(item); task.wait(0.2); item:Activate() end) end
                        pcall(function() local eatR = item:FindFirstChild("EatRemote") or item:FindFirstChildWhichIsA("RemoteEvent", true); if eatR then eatR:FireServer() end end)
                    end
                end
            end
            return
        end
    end

    -- 2. Tele NPC mua toàn bộ Item (thử tối đa 0/5 lần)
    for _, item in ipairs(DataTables.Sea1BuyItems) do
        if not State.ItemBuyDone[item.Id] and not HasOwnedItem(item.Arg) then
            local attempts = State.ItemBuyAttempts[item.Id] or 0
            if attempts < 5 and beli >= item.Price then
                State.ItemBuyAttempts[item.Id] = attempts + 1
                Config.KaitunStatus = string.format("Mua %s [%d/5]", item.Name, State.ItemBuyAttempts[item.Id])
                if item.NPC then MoveToCFrame(item.NPC); task.wait(0.45) end
                pcall(function()
                    if item.Type == "Teacher" then RemotesFolder.AbilityTeacherRequest:InvokeServer("Buy", item.Arg)
                    elseif item.Type == "Ken" then RemotesFolder.COMMMMMM:InvokeServer(item.Cmd, item.Arg)
                    else RemotesFolder.CommF_:InvokeServer(item.Cmd, item.Arg) end
                end)
                task.wait(0.25)
                if HasOwnedItem(item.Arg) or GetPlayerBeli() < beli or State.ItemBuyAttempts[item.Id] >= 5 then State.ItemBuyDone[item.Id] = true end
                return
            elseif attempts >= 5 then State.ItemBuyDone[item.Id] = true end
        end
    end

    -- 3. Tự mua Võ (Black Leg 150k -> Electric 500k -> Water Kung Fu 750k) & Farm Mastery 300
    Config.SelectedWeaponType = "Melee"
    for _, melee in ipairs(DataTables.Sea1MeleeProgression) do
        local mastery, owned = GetToolMastery(melee.Name)
        if owned then
            if mastery < melee.MasteryTarget then
                Config.KaitunStatus = string.format("Farm Mastery %s (%d/300) • Lv.%d", melee.Name, mastery, lvl)
                break
            end
        elseif beli >= melee.Price then
            Config.KaitunStatus = "Tele NPC mua " .. melee.Name
            MoveToCFrame(melee.NPC); task.wait(0.45)
            pcall(function() RemotesFolder.FightStyleRequest:InvokeServer("Buy", melee.Name) end)
            task.wait(0.25); return
        end
    end

    -- 4. Lv >= 200 ưu tiên lấy Saber
    if lvl >= 200 and not Saber.StepDone.Completed and not Saber.FindTool("Saber") then
        Config.KaitunStatus = "Ưu tiên lấy Saber (Lv.200+)"
        Saber.RunStep(); return
    end

    -- 5. Farm Level đến 750
    if lvl < Config.MaxLevel then
        if not string.find(Config.KaitunStatus, "Mastery", 1, true) then
            Config.KaitunStatus = string.format("Kaitun Farm Lv.%d / %d", lvl, Config.MaxLevel)
        end
        FarmLevelStep(Config.MaxLevel)
    else
        Config.KaitunStatus = "Hoàn thành Kaitun Lv.750!"
        Config.KaitunEnabled = false; Config.AttackEnabled = false
        if UI.KaitunToggle then pcall(function() UI.KaitunToggle:SetValue(false) end) end
        ResetAllStates()
    end
end

task.spawn(function()
    while not State.Unloaded do
        if Config.KaitunEnabled then
            pcall(ProcessKaitunStep)
            if UI.KaitunStatusParagraph then UI.KaitunStatusParagraph:SetDesc(Config.KaitunStatus .. " | Beli: " .. tostring(GetPlayerBeli())) end
        elseif Config.AutoFarmLevel then
            pcall(function()
                if FarmLevelStep(Config.MaxLevel) then
                    Config.AutoFarmLevel = false; if UI.AutoLevelToggle then pcall(function() UI.AutoLevelToggle:SetValue(false) end) end; ResetAllStates()
                end
            end)
        end
        task.wait(0.06)
    end
end)

task.spawn(function() while not State.Unloaded do if Config.AttackEnabled and not State.isSweepingHits then FireM1Once() end; task.wait(Config.AttackDelay) end end)
task.spawn(function() while not State.Unloaded do if Config.AutoSaberPuzzle and not Saber.StepDone.Completed then pcall(Saber.RunStep) end; task.wait(0.35) end end)
task.spawn(function()
    while not State.Unloaded do
        if Config.AutoFarmChest then
            pcall(function()
                local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if myHRP then
                    local chests = GetAllChests()
                    if #chests > 0 then
                        table.sort(chests, function(a, b) return (a.Part.Position - myHRP.Position).Magnitude < (b.Part.Position - myHRP.Position).Magnitude end)
                        MoveToCFrame(chests[1].Part.CFrame)
                        if firetouchinterest then firetouchinterest(myHRP, chests[1].Part, 0); task.wait(0.05); firetouchinterest(myHRP, chests[1].Part, 1) end
                    end
                end
            end)
        end
        task.wait(0.25)
    end
end)
task.spawn(function()
    while not State.Unloaded do
        if Config.AutoTeleFruits then pcall(function() local f = GetAllFruits(); if #f > 0 then MoveToCFrame(f[1].Part.CFrame) end end) end
        if Config.AutoHaki then
            local char = LocalPlayer.Character
            if char and not char:FindFirstChild("HasBuso") then pcall(function() local eb = RemotesFolder and RemotesFolder:FindFirstChild("EquipBuso"); if eb then eb:FireServer() end end) end
        end
        task.wait(1.0)
    end
end)
task.spawn(function()
    while not State.Unloaded do
        if Config.AutoStat then
            local df = FindChildCI(LocalPlayer, "Data"); local pv = (df and FindChildCI(df, "Points")) or FindChildCI(LocalPlayer, "Points")
            if (not pv) or (pv.Value > 0) then
                local rs = RemotesFolder and RemotesFolder:FindFirstChild("RequestAddStat")
                if rs then
                    for _, statName in ipairs({ "Defense", "Melee", "Sword", "Gun", "Blox Fruit" }) do
                        if Config.StatTargets[statName] and Config.AutoStat then
                            pcall(function() if rs:IsA("RemoteEvent") then rs:FireServer(statName, Config.StatPoints) elseif rs:IsA("RemoteFunction") then rs:InvokeServer(statName, Config.StatPoints) end end)
                            task.wait(0.15)
                        end
                    end
                end
            end
        end
        task.wait(0.45)
    end
end)

TrackConn(Services.RunService.Heartbeat:Connect(function()
    if State.Unloaded then return end
    local char = LocalPlayer.Character; local myHRP = char and char:FindFirstChild("HumanoidRootPart"); local myHum = char and char:FindFirstChildOfClass("Humanoid")
    if not myHRP or not myHum then return end
    if Config.KaitunEnabled or Config.AutoFarmLevel or Config.AutoFarmChest or Config.AutoFarmBoss or Config.AutoSaberPuzzle or Config.SurroundingCombat or Config.Local.FlyEnabled then
        PreventCharacterFling(char, myHum); if not Config.Local.FlyEnabled then ZeroVelocity(myHRP) end
    end
    if Config.Local.SpeedEnabled then myHum.WalkSpeed = Config.Local.WalkSpeed end
    if Config.WalkOnWater and not Config.KaitunEnabled and not Config.AutoFarmLevel and not Config.Local.FlyEnabled and myHRP.Position.Y <= 4.5 then
        waterPlatform.CanCollide = true; waterPlatform.CFrame = CFrame.new(myHRP.Position.X, -0.6, myHRP.Position.Z)
    else waterPlatform.CanCollide = false end
    if (Config.KaitunEnabled or Config.AutoFarmLevel or Config.AutoSaberPuzzle) and State.LockedCombatCFrame and not State.activeTween then
        SetPhysicsLock(myHRP, true, State.LockedCombatCFrame); myHRP.CFrame = State.LockedCombatCFrame; ZeroVelocity(myHRP)
    end
    if Config.AutoFarmBoss then
        EquipBestWeapon(); local folder = GetEnemiesFolder(); local bossTarget = nil
        if folder then for _, npc in ipairs(folder:GetChildren()) do if IsValidNPC(npc) and (Config.SelectedBoss == "Tất cả Boss Sea 1" or string.find(npc.Name, Config.SelectedBoss, 1, true)) then bossTarget = npc; break end end end
        if bossTarget then RunSmartCombatAdvisor(bossTarget, myHum); MoveToCFrame(GetCombatCFrame(bossTarget.HumanoidRootPart.Position)) end
    elseif Config.SurroundingCombat then
        EquipBestWeapon(); local folder = GetEnemiesFolder()
        if folder then for _, npc in ipairs(folder:GetChildren()) do if IsValidNPC(npc) then RunSmartCombatAdvisor(npc, myHum); local cf = GetCombatCFrame(npc.HumanoidRootPart.Position); SetPhysicsLock(myHRP, true, cf); myHRP.CFrame = cf; ZeroVelocity(myHRP); break end end end
    end
end))

TrackConn(LocalPlayer.Idled:Connect(function() if Config.AntiAfk then pcall(function() Services.VirtualUser:CaptureController(); Services.VirtualUser:ClickButton2(Vector2.new()) end) end end))
TrackConn(Services.UserInputService.JumpRequest:Connect(function() if Config.Local.InfJump then local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end))

-- ==========================================
-- 10. CẬP NHẬT TRẠNG THÁI MINI UI (KHÔNG THIẾU CHỮ) & INFO
-- ==========================================
task.spawn(function()
    while not State.Unloaded do
        pcall(function()
            local lvl = GetPlayerLevel(); local beli = GetPlayerBeli()
            local statusShort = "Sẵn sàng"; local dotCol = Theme.Green

            if Config.KaitunEnabled then statusShort = Config.KaitunStatus; dotCol = Theme.AccentCyan
            elseif Config.AutoFarmLevel then statusShort = "Đang Cày Cấp Lv." .. tostring(lvl); dotCol = Theme.AccentCyan
            elseif Config.AutoFarmBoss then statusShort = "Đang Săn Boss"; dotCol = Theme.Gold
            elseif Config.AutoSaberPuzzle then statusShort = "Đang Làm Nhiệm Vụ Saber"; dotCol = Theme.Gold
            elseif Config.AutoFarmChest then statusShort = "Đang Nhặt Rương"; dotCol = Theme.Gold end

            Window:SetStatus(statusShort, "NL HUB • " .. statusShort, dotCol)
            UI.InfoServerParagraph:SetDesc(string.format("Player: %d/%d | Lv.%d | Beli: %s\nĐộ cao: %.1f | Ping: %s | Thời gian: %s", #Services.Players:GetPlayers(), Services.Players.MaxPlayers, lvl, tostring(beli), Config.Height, Services.Stats.Network.ServerStatsItem["Data Ping"]:GetValueString(), FormatTime(os.clock() - SessionStartTime)))

            local act = {}
            if Config.KaitunEnabled then table.insert(act, "Kaitun") end
            if Config.AutoFarmLevel then table.insert(act, "Cày Cấp") end
            if Config.AntiBan then table.insert(act, "Anti-Ban") end
            if Config.AutoExecutor then table.insert(act, "Auto Executor") end
            if Config.Smart.AutoHeight then table.insert(act, "Auto Độ Cao") end
            UI.InfoActiveParagraph:SetDesc((#act > 0) and table.concat(act, ", ") or "Chưa bật chức năng nào")
        end)
        task.wait(0.6)
    end
end)

if Config.AutoExecutor then
    SetupQueueOnTeleport()
    if isfile and readfile and isfile(Constants.AUTOEXEC_FILE) then
        pcall(function()
            local data = Services.HttpService:JSONDecode(readfile(Constants.AUTOEXEC_FILE))
            if type(data) == "table" and (os.time() - (data.Timestamp or 0)) < 300 then
                if data.ResumeKaitun then UI.KaitunToggle:SetState(true, true)
                elseif data.ResumeFarm then UI.AutoLevelToggle:SetState(true, true) end
            end
        end)
    end
end

ShowNotification("NL HUB", "Đã tải Full Script hoàn chỉnh!")
