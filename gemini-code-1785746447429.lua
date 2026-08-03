-- ====================================================================
-- KAITUN BLOX FRUITS - FULL AUTO QUEST (LEVEL 1 -> MAX 2800)
-- CR7 & PORTUGAL EDITION (FIXED WATERMARK VISIBILITY)
-- ====================================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

-- --------------------------------------------------------------------
-- 0. AUTO RECONNECT (24/7 AFK SUPPORT)
-- --------------------------------------------------------------------
pcall(function()
    if CoreGui:FindFirstChild("RobloxPromptGui") and CoreGui.RobloxPromptGui:FindFirstChild("promptOverlay") then
        CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(child)
            if child.Name == "ErrorPrompt" then
                task.spawn(function()
                    while task.wait(2) do
                        pcall(function()
                            if #Players:GetPlayers() <= 1 then
                                TeleportService:Teleport(game.PlaceId, LocalPlayer)
                            else
                                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
                            end
                        end)
                    end
                end)
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 1. ULTRA LAG FIX: MAP & EFFECT CLEANUP (FPS BOOST)
-- --------------------------------------------------------------------
pcall(function()
    if not LocalPlayer.Team or LocalPlayer.Team.Name == "Neutral" then
        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
        task.wait(1)
    end
end)

pcall(function()
    local Lighting = game:GetService("Lighting")
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    Lighting.Brightness = 0

    if LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Notifications") then
        LocalPlayer.PlayerGui.Notifications:Destroy()
    end

    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and not v:IsDescendantOf(LocalPlayer.Character) then
            v.Material = Enum.Material.SmoothPlastic
            v.CastShadow = false
            if v.Name:find("Tree") or v.Name:find("Rock") or v.Name:find("Grass") or v.Name:find("Bush") then
                v:Destroy()
            end
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Explosion") or v:IsA("Sparkles") or v:IsA("Fire") then
            v.Enabled = false
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v:Destroy()
        end
    end
end)

-- --------------------------------------------------------------------
-- 2. FIXED UI & VISIBLE CR7 PORTUGAL WATERMARK
-- --------------------------------------------------------------------
if CoreGui:FindFirstChild("KaitunUnifiedUI") then CoreGui.KaitunUnifiedUI:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
local ToggleBtn = Instance.new("ImageButton")
local ToggleCorner = Instance.new("UICorner")
local MainFrame = Instance.new("Frame")
local MainCorner = Instance.new("UICorner")
local MainStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")

ScreenGui.Name = "KaitunUnifiedUI"
ScreenGui.Parent = CoreGui

ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Position = UDim2.new(0.015, 0, 0.15, 0)
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Image = "rbxassetid://6023426915"
ToggleBtn.Active = true
ToggleBtn.Draggable = true

ToggleCorner.CornerRadius = UDim.new(0, 10)
ToggleCorner.Parent = ToggleBtn

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 22)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.45, 0)
MainFrame.Size = UDim2.new(0, 360, 0, 310)
MainFrame.Active = true
MainFrame.Draggable = true

MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

MainStroke.Parent = MainFrame
MainStroke.Color = Color3.fromRGB(120, 60, 190)
MainStroke.Thickness = 1.5

-- [ĐÃ FIX] Hiển thị rõ ảnh CR7 / Bồ Đào Nha làm nền ở khung giao diện
local CR7Watermark = Instance.new("ImageLabel")
CR7Watermark.Parent = MainFrame
CR7Watermark.BackgroundTransparency = 1
CR7Watermark.Position = UDim2.new(0, 20, 0, 50)
CR7Watermark.Size = UDim2.new(1, -40, 1, -60)
CR7Watermark.Image = "rbxassetid://6031075931"
CR7Watermark.ImageTransparency = 0.65 -- Chỉnh độ mờ vừa phải để vừa thấy hình CR7 vừa đọc được chữ rõ ràng
CR7Watermark.ScaleType = Enum.ScaleType.Fit
CR7Watermark.ZIndex = 1

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(25, 18, 38)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 38)
Title.Font = Enum.Font.GothamBold
Title.Text = "KAITUN BLOX FRUITS (CR7 EDITION)"
Title.TextColor3 = Color3.fromRGB(210, 160, 255)
Title.TextSize = 13
Title.ZIndex = 4

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = Title

function CreateAbsoluteStatusLabel(iconAssetId, defaultText, textColor, yPos)
    local Container = Instance.new("Frame")
    Container.Parent = MainFrame
    Container.BackgroundColor3 = Color3.fromRGB(20, 16, 30)
    Container.BackgroundTransparency = 0.2
    Container.BorderSizePixel = 0
    Container.Position = UDim2.new(0.03, 0, 0, yPos)
    Container.Size = UDim2.new(0.94, 0, 0, 42)
    Container.ZIndex = 3

    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 8)
    FrameCorner.Parent = Container

    local Icon = Instance.new("ImageLabel")
    Icon.Parent = Container
    Icon.BackgroundTransparency = 1
    Icon.Position = UDim2.new(0, 10, 0.5, -11)
    Icon.Size = UDim2.new(0, 22, 0, 22)
    Icon.Image = "rbxassetid://" .. tostring(iconAssetId)
    Icon.ZIndex = 3

    local Label = Instance.new("TextLabel")
    Label.Parent = Container
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 40, 0, 0)
    Label.Size = UDim2.new(1, -45, 1, 0)
    Label.Font = Enum.Font.GothamMedium
    Label.Text = defaultText
    Label.TextColor3 = textColor or Color3.fromRGB(240, 240, 240)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 3

    return Label
end

local LblLevel  = CreateAbsoluteStatusLabel("6023426915", "Level: Loading...", Color3.fromRGB(255, 255, 255), 48)
local LblBeli   = CreateAbsoluteStatusLabel("6023426915", "Beli: Loading...", Color3.fromRGB(255, 215, 0), 96)
local LblFrag   = CreateAbsoluteStatusLabel("6023426915", "Fragments: Loading...", Color3.fromRGB(210, 110, 255), 144)
local LblMelee  = CreateAbsoluteStatusLabel("6023426915", "Melee: Loading...", Color3.fromRGB(130, 200, 255), 192)
local LblStatus = CreateAbsoluteStatusLabel("6023426915", "Status: Initializing...", Color3.fromRGB(120, 255, 160), 240)

-- --------------------------------------------------------------------
-- 3. SMOOTH TWEEN & NOCLIP SYSTEM
-- --------------------------------------------------------------------
local CurrentTween = nil

RunService.Stepped:Connect(function()
    if LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

function TweenTo(targetCFrame)
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    local HRP = LocalPlayer.Character.HumanoidRootPart
    
    if not HRP:FindFirstChild("KaitunBV") then
        local BV = Instance.new("BodyVelocity")
        BV.Name = "KaitunBV"
        BV.Parent = HRP
        BV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        BV.Velocity = Vector3.zero
    end

    local Distance = (HRP.Position - targetCFrame.Position).Magnitude
    local Speed = 250
    local Time = Distance / Speed

    if CurrentTween then CurrentTween:Cancel() end
    CurrentTween = TweenService:Create(HRP, TweenInfo.new(Time, Enum.EasingStyle.Linear), {CFrame = targetCFrame})
    CurrentTween:Play()
    return CurrentTween
end

-- --------------------------------------------------------------------
-- 4. AUTO STATS UPGRADE
-- --------------------------------------------------------------------
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local Data = LocalPlayer:FindFirstChild("Data")
            if Data and Data:FindFirstChild("Points") and Data.Points.Value > 0 then
                local MeleeVal = Data.Stats.Melee.Level.Value
                local DefenseVal = Data.Stats.Defense.Level.Value
                local PointsToUse = math.min(Data.Points.Value, 5)

                if MeleeVal < 100 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Melee", PointsToUse)
                elseif DefenseVal < 50 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Defense", PointsToUse)
                elseif MeleeVal < 2800 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Melee", PointsToUse)
                else
                    if DefenseVal < 2800 then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Defense", PointsToUse)
                    else
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Sword", PointsToUse)
                    end
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 5. AUTO BUY ABILITIES
-- --------------------------------------------------------------------
task.spawn(function()
    while task.wait(3) do
        pcall(function()
            local Beli = LocalPlayer.Data.Beli.Value

            if Beli >= 10000 and not LocalPlayer.Character:FindFirstChild("Geppo") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
            end

            if Beli >= 25000 and not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
            end

            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
            end

            if Beli >= 100000 and not LocalPlayer.Character:FindFirstChild("Soru") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 6. FAST ATTACK & NO ANIMATION
-- --------------------------------------------------------------------
local RegisterAttack = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack")
local RegisterHit = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                    if track.Animation and (track.Animation.AnimationId:find("attack") or track.Animation.AnimationId:find("slash") or track.Animation.AnimationId:find("melee")) then
                        track:Stop()
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.005)
        pcall(function()
            local Char = LocalPlayer.Character
            if Char and Char:FindFirstChild("HumanoidRootPart") and Char.Humanoid.Health > 0 then
                local Tool = Char:FindFirstChildOfClass("Tool")
                if Tool and (Tool.ToolTip == "Melee" or Tool.ToolTip == "Sword") then
                    RegisterAttack:FireServer(0)

                    if Workspace:FindFirstChild("Enemies") then
                        for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
                            if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                                local Dist = (enemy.HumanoidRootPart.Position - Char.HumanoidRootPart.Position).Magnitude
                                if Dist <= 60 then
                                    RegisterHit:FireServer(enemy.HumanoidRootPart, {enemy.HumanoidRootPart})
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 7. DEVIL FRUIT ESP & AUTO STORE
-- --------------------------------------------------------------------
local LastRandomTime = 0

function StoreAllFruits()
    pcall(function()
        for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.Name:find("Fruit") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", tool.Name, tool)
            end
        end
        if LocalPlayer.Character then
            for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                if tool:IsA("Tool") and tool.Name:find("Fruit") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", tool.Name, tool)
                end
            end
        end
    end)
end

task.spawn(function()
    while task.wait(5) do
        pcall(function()
            for _, v in pairs(Workspace:GetChildren()) do
                if v:IsA("Tool") and v.Name:find("Fruit") and v:FindFirstChild("Handle") then
                    LblStatus.Text = "Status: Collecting " .. v.Name
                    TweenTo(v.Handle.CFrame)
                    task.wait(1)
                    StoreAllFruits()
                end
            end

            local Beli = LocalPlayer.Data.Beli.Value
            if (tick() - LastRandomTime >= 7200) and Beli >= 100000 then
                LblStatus.Text = "Status: Randoming Devil Fruit..."
                local Res = ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
                if Res then
                    LastRandomTime = tick()
                    task.wait(1)
                    StoreAllFruits()
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 8. AUTO BUY & GRIND MELEE MASTERY TO 400
-- --------------------------------------------------------------------
function GetCurrentMeleeMastery()
    local CurrentTool = nil
    for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.ToolTip == "Melee" then CurrentTool = tool break end
    end
    if not CurrentTool and LocalPlayer.Character then
        for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Melee" then CurrentTool = tool break end
        end
    end

    if CurrentTool and CurrentTool:FindFirstChild("Level") then
        return CurrentTool.Name, CurrentTool.Level.Value
    end
    return "Combat", 0
end

task.spawn(function()
    while task.wait(5) do
        pcall(function()
            local MeleeName, Mastery = GetCurrentMeleeMastery()
            local Beli = LocalPlayer.Data.Beli.Value
            local Frag = LocalPlayer.Data.Fragments.Value

            if Mastery >= 400 or MeleeName == "Combat" then
                if Beli >= 150000 and not LocalPlayer.Backpack:FindFirstChild("Dark Step") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                elseif Beli >= 500000 and not LocalPlayer.Backpack:FindFirstChild("Electro") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro")
                elseif Beli >= 750000 and not LocalPlayer.Backpack:FindFirstChild("Fishman Karate") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                elseif Frag >= 1500 and not LocalPlayer.Backpack:FindFirstChild("Dragon Claw") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                elseif Beli >= 3000000 and not LocalPlayer.Backpack:FindFirstChild("Superhuman") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySuperhuman")
                elseif Beli >= 2500000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Death Step") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDeathStep")
                elseif Beli >= 2500000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Sharkman Karate") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                elseif Beli >= 3000000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Electric Claw") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw")
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 9. UI STATUS UPDATE & ANTI-AFK
-- --------------------------------------------------------------------
LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
end)

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local Data = LocalPlayer:FindFirstChild("Data")
            if Data then
                LblLevel.Text = "Level: " .. tostring(Data.Level.Value)
                LblBeli.Text = "Beli: $" .. tostring(Data.Beli.Value)
                LblFrag.Text = "Fragments: " .. tostring(Data.Fragments.Value)
            end

            local MeleeName, Mastery = GetCurrentMeleeMastery()
            LblMelee.Text = "Melee: " .. MeleeName .. " (" .. Mastery .. "/400)"
        end)
    end
end)

-- --------------------------------------------------------------------
-- 10. REFINED QUEST DATA
-- --------------------------------------------------------------------
function GetLevelQuestData()
    local Level = LocalPlayer.Data.Level.Value

    if Level < 10 then
        return "BanditQuest1", 1, "Bandit", "Bandit Quest Giver"
    elseif Level < 15 then
        return "JungleQuest", 1, "Monkey", "Adventurer"
    elseif Level < 20 then
        return "JungleQuest", 2, "Gorilla", "Adventurer"
    elseif Level < 30 then
        return "JungleQuest", 3, "Gorilla King", "Adventurer"
    elseif Level < 40 then
        return "BuggyQuest1", 1, "Pirate", "Pirate Adventurer"
    elseif Level < 55 then
        return "BuggyQuest1", 2, "Brute", "Pirate Adventurer"
    elseif Level < 60 then
        return "BuggyQuest1", 3, "Chef", "Pirate Adventurer"
    elseif Level < 75 then
        return "DesertQuest", 1, "Desert Bandit", "Desert Adventurer"
    elseif Level < 90 then
        return "DesertQuest", 2, "Desert Officer", "Desert Adventurer"
    elseif Level < 100 then
        return "SnowQuest", 1, "Snow Bandit", "Villager"
    elseif Level < 105 then
        return "SnowQuest", 2, "Snowman", "Villager"
    elseif Level < 120 then
        return "SnowQuest", 3, "Yeti", "Villager"
    elseif Level < 130 then
        return "MarineQuest2", 1, "Chief Petty Officer", "Marine"
    elseif Level < 150 then
        return "MarineQuest2", 2, "Vice Admiral", "Marine"
    elseif Level < 175 then
        return "SkyQuest", 1, "Sky Bandit", "Sky Adventurer"
    elseif Level < 190 then
        return "SkyQuest", 2, "Dark Master", "Sky Adventurer"
    elseif Level < 210 then
        return "PrisonerQuest", 1, "Prisoner", "Jail Keeper"
    elseif Level < 220 then
        return "PrisonerQuest", 2, "Dangerous Prisoner", "Jail Keeper"
    elseif Level < 230 then
        return "PrisonerQuest", 3, "Warden", "Head Jailer"
    elseif Level < 250 then
        return "PrisonerQuest", 4, "Chief Warden", "Head Jailer"
    elseif Level < 275 then
        return "ColosseumQuest", 1, "Toga Warrior", "Colosseum Quest Giver"
    elseif Level < 300 then
        return "ColosseumQuest", 2, "Gladiator", "Colosseum Quest Giver"
    elseif Level < 325 then
        return "MagmaQuest", 1, "Military Soldier", "The Mayor"
    elseif Level < 350 then
        return "MagmaQuest", 2, "Military Spy", "The Mayor"
    elseif Level < 375 then
        return "MagmaQuest", 3, "Magma Admiral", "The Mayor"
    elseif Level < 400 then
        return "FishmanQuest", 1, "Fishman Warrior", "King Neptune"
    elseif Level < 425 then
        return "FishmanQuest", 2, "Fishman Commando", "King Neptune"
    elseif Level < 450 then
        return "FishmanQuest", 3, "Fishman Lord", "King Neptune"
    elseif Level < 475 then
        return "SkyQuest2", 1, "God's Guard", "Mole"
    elseif Level < 500 then
        return "SkyQuest2", 2, "Shanda", "Mole"
    elseif Level < 525 then
        return "SkyQuest2", 3, "Wysper", "Mole"
    elseif Level < 550 then
        return "SkyQuest3", 1, "Royal Squad", "Sky Quest Giver 2"
    elseif Level < 575 then
        return "SkyQuest3", 2, "Royal Soldier", "Sky Quest Giver 2"
    elseif Level < 625 then
        return "SkyQuest3", 3, "Thunder God", "Sky Quest Giver 2"
    elseif Level < 650 then
        return "FountainQuest", 1, "Galley Pirate", "Freezeburg Quest Giver"
    elseif Level < 700 then
        return "FountainQuest", 2, "Galley Captain", "Freezeburg Quest Giver"
    elseif Level < 725 then
        return "Area1Quest", 1, "Raider", "Area 1 Quest Giver"
    elseif Level < 750 then
        return "Area1Quest", 2, "Mercenary", "Area 1 Quest Giver"
    elseif Level < 775 then
        return "Area1Quest", 3, "Diamond", "Area 1 Quest Giver"
    elseif Level < 800 then
        return "Area2Quest", 1, "Swan Pirate", "Area 2 Quest Giver"
    elseif Level < 850 then
        return "Area2Quest", 2, "Factory Staff", "Area 2 Quest Giver"
    elseif Level < 875 then
        return "Area2Quest", 3, "Jeremy", "Area 2 Quest Giver"
    elseif Level < 900 then
        return "MarineQuest3", 1, "Marine Lieutenant", "Marine Quest Giver"
    elseif Level < 925 then
        return "MarineQuest3", 2, "Marine Captain", "Marine Quest Giver"
    elseif Level < 950 then
        return "MarineQuest3", 3, "Orbitus", "Marine Quest Giver"
    elseif Level < 975 then
        return "ZombieQuest", 1, "Zombie", "Graveyard Quest Giver"
    elseif Level < 1000 then
        return "ZombieQuest", 2, "Vampire", "Graveyard Quest Giver"
    elseif Level < 1050 then
        return "SnowMountainQuest", 1, "Snow Trooper", "Snow Quest Giver"
    elseif Level < 1100 then
        return "SnowMountainQuest", 2, "Winter Warrior", "Snow Quest Giver"
    elseif Level < 1125 then
        return "IceSideQuest", 1, "Lab Subordinate", "Ice Quest Giver"
    elseif Level < 1150 then
        return "IceSideQuest", 2, "Horned Warrior", "Ice Quest Giver"
    elseif Level < 1175 then
        return "IceSideQuest", 3, "Smoke Admiral", "Ice Quest Giver"
    elseif Level < 1200 then
        return "FireSideQuest", 1, "Magma Ninja", "Fire Quest Giver"
    elseif Level < 1250 then
        return "FireSideQuest", 2, "Lava Pirate", "Fire Quest Giver"
    elseif Level < 1275 then
        return "ShipQuest1", 1, "Ship Deckhand", "Rear Crew Quest Giver"
    elseif Level < 1300 then
        return "ShipQuest1", 2, "Ship Engineer", "Rear Crew Quest Giver"
    elseif Level < 1325 then
        return "ShipQuest2", 1, "Ship Steward", "Front Crew Quest Giver"
    elseif Level < 1350 then
        return "ShipQuest2", 2, "Ship Officer", "Front Crew Quest Giver"
    elseif Level < 1375 then
        return "IceCastleQuest", 1, "Arctic Warrior", "Frost Quest Giver"
    elseif Level < 1400 then
        return "IceCastleQuest", 2, "Snow Lurker", "Frost Quest Giver"
    elseif Level < 1425 then
        return "IceCastleQuest", 3, "Awakened Ice Admiral", "Frost Quest Giver"
    elseif Level < 1450 then
        return "ForgottenQuest", 1, "Sea Soldier", "Forgotten Quest Giver"
    elseif Level < 1475 then
        return "ForgottenQuest", 2, "Water Fighter", "Forgotten Quest Giver"
    elseif Level < 1500 then
        return "ForgottenQuest", 3, "Tide Keeper", "Forgotten Quest Giver"
    elseif Level < 1525 then
        return "PiratePortQuest", 1, "Pirate Millionaire", "Pirate Port Quest Giver"
    elseif Level < 1550 then
        return "PiratePortQuest", 2, "Pistol Billionaire", "Pirate Port Quest Giver"
    elseif Level < 1575 then
        return "PiratePortQuest", 3, "Stone", "Pirate Port Quest Giver"
    elseif Level < 1600 then
        return "AmazonQuest", 1, "Dragon Crew Warrior", "Dragon Crew Quest Giver"
    elseif Level < 1625 then
        return "AmazonQuest", 2, "Dragon Crew Archer", "Dragon Crew Quest Giver"
    elseif Level < 1650 then
        return "AmazonQuest2", 1, "Hydra Enforcer", "Hydra Town Quest Giver"
    elseif Level < 1675 then
        return "AmazonQuest2", 2, "Venomous Assailant", "Hydra Town Quest Giver"
    elseif Level < 1700 then
        return "AmazonQuest2", 3, "Hydra Leader", "Hydra Town Quest Giver"
    elseif Level < 1725 then
        return "MarineTreeQuest", 1, "Marine Commodore", "Marine Tree Quest Giver"
    elseif Level < 1750 then
        return "MarineTreeQuest", 2, "Marine Rear Admiral", "Marine Tree Quest Giver"
    elseif Level < 1775 then
        return "MarineTreeQuest", 3, "Kilo Admiral", "Marine Tree Quest Giver"
    elseif Level < 1800 then
        return "TurtleQuest", 1, "Fishman Raider", "Turtle Adventure Quest Giver"
    elseif Level < 1825 then
        return "TurtleQuest", 2, "Fishman Captain", "Turtle Adventure Quest Giver"
    elseif Level < 1850 then
        return "DeepForestIslandQuest", 1, "Forest Pirate", "Deep Forest Quest Giver"
    elseif Level < 1875 then
        return "DeepForestIslandQuest", 2, "Mythological Pirate", "Deep Forest Quest Giver"
    elseif Level < 1900 then
        return "DeepForestIslandQuest", 3, "Captain Elephant", "Deep Forest Quest Giver"
    elseif Level < 1925 then
        return "DeepForestIslandQuest2", 1, "Jungle Pirate", "Deep Forest Area 2 Quest Giver"
    elseif Level < 1950 then
        return "DeepForestIslandQuest2", 2, "Musketeer Pirate", "Deep Forest Area 2 Quest Giver"
    elseif Level < 1975 then
        return "DeepForestIslandQuest2", 3, "Beautiful Pirate", "Deep Forest Area 2 Quest Giver"
    elseif Level < 2000 then
        return "HauntedQuest1", 1, "Reborn Skeleton", "Haunted Castle Quest Giver 1"
    elseif Level < 2025 then
        return "HauntedQuest1", 2, "Living Zombie", "Haunted Castle Quest Giver 1"
    elseif Level < 2050 then
        return "HauntedQuest2", 1, "Demonic Soul", "Haunted Castle Quest Giver 2"
    elseif Level < 2075 then
        return "HauntedQuest2", 2, "Possessed Mummy", "Haunted Castle Quest Giver 2"
    elseif Level < 2100 then
        return "IceCreamIslandQuest", 1, "Peanut Scout", "Peanut Quest Giver"
    elseif Level < 2125 then
        return "IceCreamIslandQuest", 2, "Peanut President", "Peanut Quest Giver"
    elseif Level < 2150 then
        return "IceCreamIslandQuest", 3, "Ice Cream Chef", "Ice Cream Quest Giver"
    elseif Level < 2175 then
        return "IceCreamIslandQuest2", 1, "Ice Cream Commander", "Ice Cream Quest Giver"
    elseif Level < 2200 then
        return "IceCreamIslandQuest2", 2, "Cake Queen", "Ice Cream Quest Giver"
    elseif Level < 2225 then
        return "CakeQuest1", 1, "Cookie Crafter", "Cake Quest Giver 1"
    elseif Level < 2250 then
        return "CakeQuest1", 2, "Cake Guard", "Cake Quest Giver 1"
    elseif Level < 2275 then
        return "CakeQuest2", 1, "Baking Staff", "Cake Quest Giver 2"
    elseif Level < 2300 then
        return "CakeQuest2", 2, "Head Baker", "Cake Quest Giver 2"
    elseif Level < 2325 then
        return "ChocolateQuest1", 1, "Cocoa Warrior", "Chocolate Quest Giver 1"
    elseif Level < 2350 then
        return "ChocolateQuest1", 2, "Chocolate Bar Battler", "Chocolate Quest Giver 1"
    elseif Level < 2375 then
        return "ChocolateQuest2", 1, "Sweet Thief", "Chocolate Quest Giver 2"
    elseif Level < 2400 then
        return "ChocolateQuest2", 2, "Candy Rebel", "Chocolate Quest Giver 2"
    elseif Level < 2425 then
        return "CandyCaneQuest", 1, "Candy Pirate", "Candy Cane Quest Giver"
    elseif Level < 2450 then
        return "CandyCaneQuest", 2, "Snow Demon", "Candy Cane Quest Giver"
    elseif Level < 2475 then
        return "TikiQuest1", 1, "Isle Outlaw", "Tiki Quest Giver 1"
    elseif Level < 2500 then
        return "TikiQuest1", 2, "Island Boy", "Tiki Quest Giver 1"
    elseif Level < 2525 then
        return "TikiQuest", 1, "Sun-kissed Warrior", "Tiki Quest Giver 2"
    elseif Level < 2550 then
        return "TikiQuest", 2, "Isle Champion", "Tiki Quest Giver 2"
    elseif Level < 2575 then
        return "TikiQuest2", 1, "Serpent Hunter", "Tiki Quest Giver 3"
    elseif Level < 2600 then
        return "TikiQuest2", 2, "Skull Slayer", "Tiki Quest Giver 3"
    elseif Level < 2625 then
        return "SubmergedQuest1", 1, "Reef Bandit", "Submerged Quest Giver 1"
    elseif Level < 2650 then
        return "SubmergedQuest1", 2, "Coral Pirate", "Submerged Quest Giver 1"
    elseif Level < 2675 then
        return "SubmergedQuest2", 1, "Sea Chanter", "Submerged Quest Giver 2"
    elseif Level < 2700 then
        return "SubmergedQuest2", 2, "Ocean Prophet", "Submerged Quest Giver 2"
    else
        return "SubmergedQuest3", 1, "High Disciple", "Submerged Quest Giver 3"
    end
end

-- --------------------------------------------------------------------
-- 11. DYNAMIC & SMART ENEMY FINDER
-- --------------------------------------------------------------------
function FindNPCByName(npcName)
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and (v.Name == npcName or v.Name:lower():find(npcName:lower())) then
            local humanoidRootPart = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChild("Head")
            if humanoidRootPart then
                return humanoidRootPart.CFrame
            end
        end
    end
    return nil
end

function FindClosestEnemy(monName)
    local closestEnemy = nil
    local shortestDist = math.huge
    local char = LocalPlayer.Character
    
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    local hrpPos = char.HumanoidRootPart.Position

    if Workspace:FindFirstChild("Enemies") then
        for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
            if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                local isMatch = false
                if enemy.Name == monName or enemy.Name:lower():find(monName:lower()) or monName:lower():find(enemy.Name:lower()) then
                    isMatch = true
                end

                if isMatch then
                    local dist = (enemy.HumanoidRootPart.Position - hrpPos).Magnitude
                    if dist < shortestDist then
                        shortestDist = dist
                        closestEnemy = enemy
                    end
                end
            end
        end
    end

    if not closestEnemy and Workspace:FindFirstChild("Enemies") then
        for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
            if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                local dist = (enemy.HumanoidRootPart.Position - hrpPos).Magnitude
                if dist < 150 and dist < shortestDist then
                    shortestDist = dist
                    closestEnemy = enemy
                end
            end
        end
    end

    return closestEnemy
end

-- --------------------------------------------------------------------
-- 12. AUTO SEA TRAVEL SYSTEM
-- --------------------------------------------------------------------
function CheckTravelSea()
    local Level = LocalPlayer.Data.Level.Value
    if Level >= 700 and game.PlaceId == 2753915549 then
        LblStatus.Text = "Status: Traveling to Sea 2..."
        ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")
        task.wait(2)
        return true
    end
    if Level >= 1500 and game.PlaceId == 4442272183 then
        LblStatus.Text = "Status: Traveling to Sea 3..."
        ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
        task.wait(2)
        return true
    end
    return false
end

-- --------------------------------------------------------------------
-- 13. ROBUST FIXED QUEST CHECKER & FARM LOOP
-- --------------------------------------------------------------------
function HasQuest()
    local success, active = pcall(function()
        local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if playerGui then
            local main = playerGui:FindFirstChild("Main")
            if main then
                local quest = main:FindFirstChild("Quest")
                if quest and quest.Visible then
                    return true
                end
            end
        end
        return false
    end)
    return success and active
end

task.spawn(function()
    while task.wait(0.05) do
        pcall(function()
            if CheckTravelSea() then return end

            local QuestName, QuestLevel, TargetMon, NPCName = GetLevelQuestData()

            for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                if tool:IsA("Tool") and tool.ToolTip == "Melee" then
                    LocalPlayer.Character.Humanoid:EquipTool(tool)
                    break
                end
            end

            if not HasQuest() then
                LblStatus.Text = "Status: Finding NPC [" .. NPCName .. "]"
                local npcCFrame = FindNPCByName(NPCName)
                
                if npcCFrame then
                    local dist = (LocalPlayer.Character.HumanoidRootPart.Position - npcCFrame.Position).Magnitude
                    if dist > 15 then
                        TweenTo(npcCFrame)
                    else
                        if CurrentTween then CurrentTween:Cancel() end
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", QuestName, QuestLevel)
                        task.wait(0.5)
                    end
                else
                    LblStatus.Text = "Status: NPC not found: " .. NPCName
                end
            else
                local enemy = FindClosestEnemy(TargetMon)

                if enemy and enemy:FindFirstChild("HumanoidRootPart") then
                    if CurrentTween then CurrentTween:Cancel() end
                    LblStatus.Text = "Status: Attacking [" .. TargetMon .. "]"
                    
                    local targetCFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 9, 0)
                    LocalPlayer.Character.HumanoidRootPart.CFrame = targetCFrame
                    LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                else
                    LblStatus.Text = "Status: Searching for mob [" .. TargetMon .. "]"
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local pos = char.HumanoidRootPart.Position
                        TweenTo(CFrame.new(pos.X, math.max(pos.Y, 10), pos.Z))
                    end
                end
            end
        end)
    end
end)

print("[KAITUN CR7 EDITION] -> Background Watermark & Smart Finder Loaded Successfully!")