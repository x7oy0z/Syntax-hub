local SERVER = "https://gather-eosin-ten.vercel.app"
local HttpService = game:GetService("HttpService")

local _env = (getgenv and getgenv()) or _G
local _key = _env.key or _env.script_key

if type(_key) ~= "string" or _key == "" or _key == "ใส่คีย์ของคุณ" then
    return
end

local _hwid = (gethwid and gethwid()) or game:GetService("RbxAnalyticsService"):GetClientId()

local _ok, _resp = pcall(function()
    return game:HttpGet(SERVER .. "/api/script?key=" .. HttpService:UrlEncode(_key)
        .. "&hwid=" .. HttpService:UrlEncode(_hwid))
end)

if not _ok or type(_resp) ~= "string" or #_resp == 0 then
    return
end

local _respLower = _resp:lower()
if _respLower:find("rejected") or _respLower:find("invalid") or _respLower:find("unauthorized") or _respLower:find("banned") or _respLower:find("expired") then
    return
end

local _head = _resp:sub(1, 50):lower()
if _head:find("<!doctype") or _head:find("<html") then
    return
end

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local GUIParent = (gethui and gethui()) or game:GetService("CoreGui")

for _, old in ipairs(GUIParent:GetChildren()) do
    if old.Name == "XenoLoadingScreen" then old:Destroy() end
end

local LoadGui = Instance.new("ScreenGui")
LoadGui.Name = "XenoLoadingScreen"
LoadGui.ResetOnSpawn = false
LoadGui.IgnoreGuiInset = true
LoadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
LoadGui.DisplayOrder = 9999
LoadGui.Parent = GUIParent

local LoadFrame = Instance.new("Frame")
LoadFrame.Size = UDim2.new(1, 0, 1, 0)
LoadFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
LoadFrame.BackgroundTransparency = 0.45
LoadFrame.BorderSizePixel = 0
LoadFrame.Parent = LoadGui

local LoadText = Instance.new("TextLabel")
LoadText.Size = UDim2.new(0, 300, 0, 50)
LoadText.Position = UDim2.new(0.5, -150, 0.5, -25)
LoadText.BackgroundTransparency = 1
LoadText.Text = "กำลังโหลดข้อมูล"
LoadText.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadText.TextSize = 22
LoadText.Font = Enum.Font.GothamBold
LoadText.Parent = LoadFrame

task.delay(6, function()
    if LoadGui and LoadGui.Parent then
        pcall(function() LoadGui:Destroy() end)
    end
end)

task.wait(0.1)

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PathfindingService = game:GetService("PathfindingService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local PlayerGui = LP:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera
local LOGO_ID = "rbxassetid://114768579129821"

local _version = "1.6.66"
local okUI, WindUI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/" .. _version .. "/main.lua"))()
end)

if not okUI or not WindUI then
    if LoadGui and LoadGui.Parent then pcall(function() LoadGui:Destroy() end) end
    return
end

local finalTheme = "Dark"
if WindUI.Themes and WindUI.Themes["Dark"] then
    local newTheme = {}
    for k, v in pairs(WindUI.Themes["Dark"]) do newTheme[k] = v end
    newTheme.Name = "PureBlack"
    newTheme.Background = Color3.fromRGB(15, 15, 15)
    newTheme.Accent = Color3.fromRGB(35, 35, 35)
    newTheme.Toggle = Color3.fromRGB(255, 255, 255)
    newTheme.Slider = Color3.fromRGB(255, 255, 255)
    newTheme.Button = Color3.fromRGB(30, 30, 30)
    newTheme.Text = Color3.fromRGB(255, 255, 255)
    newTheme.Icon = Color3.fromRGB(255, 255, 255)
    WindUI:AddTheme(newTheme)
    finalTheme = "PureBlack"
end

local Window = WindUI:CreateWindow({
    Title = "ซินแท็กซ์ฮับ",
    Author = "ผู้พัฒนา",
    Icon = LOGO_ID,
    Folder = "Xeno_Hub",
    Size = UDim2.fromOffset(690, 560),
    Transparent = false,
    Theme = finalTheme,
    Acrylic = false,
    Resizable = true,
    SideBarWidth = 160,
    HideSearchBar = false,
})

task.spawn(function()
    task.wait(0.35)
    local windGui = nil
    for _, gui in pairs(GUIParent:GetChildren()) do
        if gui:IsA("ScreenGui") and string.find(gui.Name, "WindUI") then windGui = gui break end
    end
    if not windGui and LP:FindFirstChild("PlayerGui") then
        for _, gui in pairs(LP.PlayerGui:GetChildren()) do
            if gui:IsA("ScreenGui") and string.find(gui.Name, "WindUI") then windGui = gui break end
        end
    end
    if windGui then
        for _, obj in pairs(windGui:GetDescendants()) do
            if obj:IsA("ImageLabel") and obj.Name == "Background" then
                obj.Image = ""
                obj.ImageTransparency = 1
                obj.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                obj.BackgroundTransparency = 0
            end
        end
    end

    if LoadGui and LoadGui.Parent then
        pcall(function() LoadGui:Destroy() end)
    end
end)

pcall(function() Window:SetToggleButtonVisible(false) end)
pcall(function() Window:EditOpenButton({ Enabled = false }) end)

local SmallToggleGui = Instance.new("ScreenGui")
SmallToggleGui.Name = "XenoSmallToggle"
SmallToggleGui.ResetOnSpawn = false
SmallToggleGui.IgnoreGuiInset = true
SmallToggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SmallToggleGui.DisplayOrder = 999
SmallToggleGui.Parent = GUIParent

local SMALL_SIZE = 35
local SmallBtn = Instance.new("ImageButton")
SmallBtn.Size = UDim2.new(0, SMALL_SIZE, 0, SMALL_SIZE)
SmallBtn.Position = UDim2.new(0.94, 0, 0.35, 0)
SmallBtn.AnchorPoint = Vector2.new(0.5, 0.5)
SmallBtn.Image = LOGO_ID
SmallBtn.ImageTransparency = 0.1
SmallBtn.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
SmallBtn.BackgroundTransparency = 0.2
SmallBtn.BorderSizePixel = 0
SmallBtn.AutoButtonColor = false
SmallBtn.Draggable = true
SmallBtn.Parent = SmallToggleGui
Instance.new("UICorner", SmallBtn).CornerRadius = UDim.new(0, 11)

SmallBtn.MouseButton1Click:Connect(function()
    pcall(function() Window:Toggle() end)
end)

task.spawn(function()
    task.wait(0.5)
    local windGui = nil
    for _, gui in pairs(GUIParent:GetChildren()) do
        if gui:IsA("ScreenGui") and string.find(gui.Name, "WindUI") then windGui = gui break end
    end
    if windGui then
        for _, obj in pairs(windGui:GetDescendants()) do
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                if obj.TextSize < 20 then
                    obj.TextSize = math.floor(obj.TextSize * 1.1)
                end
            end
        end
    end
end)

local Settings = {
    SilentAim = false,
    FOV = 180,
    AimPart = "Head",
    TeamCheck = false,
    WallCheck = false,
    ESP3D = false,
    ESPSkeleton = false,
    ESPHealth = false,
    AntiAFK = false,
}

local ignoredPlayers = {}
local currentTargetPart = nil
local currentTargetPlayer = nil

local cachedCrosshairContainer = nil
local defaultCrosshairPos = nil
local _lastCrosshairScan = 0
local _aimSmoothPos = nil

-- ตรวจสอบว่าตัวละครกำลังถืออาวุธปืนอยู่หรือไม่
local function isHoldingGun()
    local char = LP.Character
    if not char then return false end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return false end

    -- กรองไอเทมที่ไม่ใช่ปืนออก
    local lowerName = tool.Name:lower()
    local nonGunKeywords = { "มือถือ", "phone", "หมัด", "fist", "มีด", "knife", "ง้าว", "สปาต้า", "ข้าว", "แหนม", "ปูน", "อิฐ" }
    for _, kw in ipairs(nonGunKeywords) do
        if lowerName:find(kw, 1, true) then
            return false
        end
    end

    -- เช็กจุดยิงหรือค่ากระสุนใน Tool (รองรับปืนทุกกระบอกในเกม)
    if tool:FindFirstChild("GunFirePoint", true)
        or tool:FindFirstChild("FirePoint", true)
        or tool:FindFirstChild("Muzzle", true)
        or tool:FindFirstChild("Ammo", true)
        or tool:FindFirstChild("Mag", true)
        or tool:GetAttribute("Ammo") ~= nil
        or tool:GetAttribute("MaxAmmo") ~= nil then
        return true
    end

    -- เช็กชื่อปืนทั่วไป
    local gunKeywords = { "gun", "pistol", "m1911", "glock", "ak", "m4", "smg", "shotgun", "sniper", "revolver", "uzi", "deagle", "ปืน" }
    for _, kw in ipairs(gunKeywords) do
        if lowerName:find(kw, 1, true) then
            return true
        end
    end

    return false
end

local function findGameGunCrosshair()
    if cachedCrosshairContainer and cachedCrosshairContainer.Parent then
        return cachedCrosshairContainer
    end

    -- หน่วงเวลาสแกนทุก 1 วินาที เพื่อไม่ให้กิน FPS
    local now = tick()
    if now - _lastCrosshairScan < 1.0 then
        return nil
    end
    _lastCrosshairScan = now

    local vp = Camera.ViewportSize
    local expectedX, expectedY = vp.X * 0.5, vp.Y * 0.35

    local bestObj = nil
    local closestDist = 140

    for _, gui in ipairs(PlayerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Enabled and gui.Name ~= "XenoLoadingScreen" and gui.Name ~= "XenoSmallToggle" then
            for _, obj in ipairs(gui:GetDescendants()) do
                if (obj:IsA("Frame") or obj:IsA("ImageLabel")) and obj.Visible then
                    local size = obj.AbsoluteSize
                    if size.X > 8 and size.X < 180 and size.Y > 8 and size.Y < 180 then
                        local center = obj.AbsolutePosition + (size / 2)
                        local dist = (center - Vector2.new(expectedX, expectedY)).Magnitude
                        if dist < closestDist then
                            local childCount = 0
                            for _, ch in ipairs(obj:GetChildren()) do
                                if ch:IsA("Frame") or ch:IsA("ImageLabel") then
                                    childCount = childCount + 1
                                end
                            end
                            local lower = obj.Name:lower()
                            if childCount >= 3 or lower:find("cross") or lower:find("aim") or lower:find("reticle") or lower:find("cursor") then
                                closestDist = dist
                                bestObj = obj
                            end
                        end
                    end
                end
            end
        end
    end

    if bestObj then
        cachedCrosshairContainer = bestObj
        defaultCrosshairPos = bestObj.Position
    end
    return bestObj
end

-- ไม่ขยับมุมกล้องผู้เล่น
local function updatePCStyleCrosshairAim(_dt)
end

-- ขยับเป้าปืน + เมาส์จำลองเฉพาะตอนถือปืนเท่านั้น
local function updateGunCrosshairToPlayer(dt)
    local crosshairUI = findGameGunCrosshair()
    local holdingGun = isHoldingGun()

    if not Settings.SilentAim or not holdingGun or not currentTargetPart or not currentTargetPart.Parent then
        _aimSmoothPos = nil
        if crosshairUI and defaultCrosshairPos then
            crosshairUI.Position = defaultCrosshairPos
        end
        return
    end

    local screenVec, onScreen = Camera:WorldToViewportPoint(currentTargetPart.Position)
    if not onScreen or screenVec.Z <= 0 then
        _aimSmoothPos = nil
        return
    end

    local targetScreenPos = Vector2.new(screenVec.X, screenVec.Y)
    local alpha = math.clamp((dt or 0.016) * 28, 0, 1)

    if _aimSmoothPos then
        _aimSmoothPos = _aimSmoothPos:Lerp(targetScreenPos, alpha)
    else
        _aimSmoothPos = targetScreenPos
    end

    if crosshairUI then
        local parent = crosshairUI.Parent
        local halfSize = crosshairUI.AbsoluteSize / 2
        if parent and parent:IsA("GuiObject") then
            local pPos = parent.AbsolutePosition
            crosshairUI.Position = UDim2.fromOffset(
                (_aimSmoothPos.X - pPos.X) - halfSize.X,
                (_aimSmoothPos.Y - pPos.Y) - halfSize.Y
            )
        else
            crosshairUI.Position = UDim2.fromOffset(
                _aimSmoothPos.X - halfSize.X,
                _aimSmoothPos.Y - halfSize.Y
            )
        end
    end

    -- อนุญาตให้จำลองขยับเมาส์เฉพาะตอนถือปืนอยู่เท่านั้น
    pcall(function()
        VirtualInputManager:SendMouseMoveEvent(_aimSmoothPos.X, _aimSmoothPos.Y, game)
    end)
end

local TracerConfig = {
    TotalLifetime = 5.0,
    ShrinkDelay = 3.5,
    ShrinkDuration = 1.5,
    Thickness = 0.06,
    ColorStart = Color3.fromRGB(40, 80, 160),
    ColorMid = Color3.fromRGB(100, 40, 120),
    ColorEnd = Color3.fromRGB(160, 60, 130),
    MaxPerSec = 100,
    MaxRange = 2000,
}

local _tracerCount = 0
local _tracerResetAt = tick()

local function createTracer(from, to)
    if not Settings.SilentAim then return end
    if not from or not to then return end
    if (to - from).Magnitude < 0.5 then return end

    local now = tick()
    if now - _tracerResetAt >= 1 then
        _tracerCount = 0
        _tracerResetAt = now
    end
    if _tracerCount >= TracerConfig.MaxPerSec then return end
    _tracerCount = _tracerCount + 1

    pcall(function()
        local folder = Instance.new("Folder")
        folder.Name = "XenoTracer"

        local p0 = Instance.new("Part")
        p0.Anchored = true; p0.CanCollide = false; p0.CanQuery = false; p0.CanTouch = false
        p0.CastShadow = false; p0.Transparency = 1
        p0.Size = Vector3.new(0.05, 0.05, 0.05)
        p0.CFrame = CFrame.new(from)
        p0.Parent = folder

        local a0 = Instance.new("Attachment"); a0.Parent = p0

        local p1 = Instance.new("Part")
        p1.Anchored = true; p1.CanCollide = false; p1.CanQuery = false; p1.CanTouch = false
        p1.CastShadow = false; p1.Transparency = 1
        p1.Size = Vector3.new(0.05, 0.05, 0.05)
        p1.CFrame = CFrame.new(to)
        p1.Parent = folder

        local a1 = Instance.new("Attachment"); a1.Parent = p1

        local beam = Instance.new("Beam")
        beam.Attachment0 = a0
        beam.Attachment1 = a1
        beam.Width0 = TracerConfig.Thickness
        beam.Width1 = TracerConfig.Thickness
        beam.Segments = 1
        beam.FaceCamera = true
        beam.LightEmission = 0.6
        beam.LightInfluence = 0
        beam.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, TracerConfig.ColorStart),
            ColorSequenceKeypoint.new(0.50, TracerConfig.ColorMid),
            ColorSequenceKeypoint.new(1.00, TracerConfig.ColorEnd),
        })
        beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 0.3),
        })
        beam.Parent = p0

        folder.Parent = Workspace

        task.spawn(function()
            task.wait(TracerConfig.ShrinkDelay)
            if p0 and p0.Parent then
                local tweenInfo = TweenInfo.new(TracerConfig.ShrinkDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                local shrinkTween = TweenService:Create(p0, tweenInfo, { CFrame = CFrame.new(to) })
                shrinkTween:Play()
            end
        end)

        Debris:AddItem(folder, TracerConfig.TotalLifetime + 0.05)
    end)
end

local function drawTracers(origin, dirs)
    if not origin then return end
    local seen = {}
    local function traceOne(dir)
        if typeof(dir) ~= "Vector3" then return end
        if dir.Magnitude < 0.001 then return end
        local key = string.format("%.1f_%.1f_%.1f", dir.X, dir.Y, dir.Z)
        if seen[key] then return end
        seen[key] = true

        pcall(function()
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = {LP.Character}
            params.IgnoreWater = true
            local hit = Workspace:Raycast(origin, dir.Unit * TracerConfig.MaxRange, params)
            local hitPos = hit and hit.Position or (origin + dir.Unit * TracerConfig.MaxRange)
            createTracer(origin, hitPos)
        end)
    end

    if typeof(dirs) == "table" then
        for _, d in pairs(dirs) do traceOne(d) end
    else
        traceOne(dirs)
    end
end

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.NumSides = 64
FOVCircle.Radius = Settings.FOV
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.Color = Color3.fromRGB(255, 255, 255)
FOVCircle.Transparency = 1

local InfoText = Drawing.new("Text")
InfoText.Size = 18
InfoText.Center = true
InfoText.Outline = true
InfoText.Color = Color3.fromRGB(255, 255, 255)
InfoText.Transparency = 1
InfoText.Visible = false

local boxes3D = {}
local skeletons = {}
local healthBars2D = {}

local function create3DBox()
    local lines = {}
    for i = 1, 12 do
        local line = Drawing.new("Line")
        line.Thickness = 0.5
        line.Color = Color3.fromRGB(255, 255, 255)
        line.Transparency = 0.8
        line.Visible = false
        lines[i] = line
    end
    return lines
end

local function remove3DBox(player)
    if boxes3D[player] then
        for _, line in ipairs(boxes3D[player]) do line:Destroy() end
        boxes3D[player] = nil
    end
end

local function createSkeleton()
    local lines = {}
    for i = 1, 5 do
        local line = Drawing.new("Line")
        line.Thickness = 1
        line.Color = Color3.fromRGB(0, 255, 255)
        line.Transparency = 0.8
        line.Visible = false
        lines[i] = line
    end
    return lines
end

local function removeSkeleton(player)
    if skeletons[player] then
        for _, line in ipairs(skeletons[player]) do line:Destroy() end
        skeletons[player] = nil
    end
end

local function create2DHealthBar()
    local bg = Drawing.new("Line")
    bg.Thickness = 4.0
    bg.Color = Color3.fromRGB(0, 0, 0)
    bg.Transparency = 0.7
    bg.Visible = false

    local fill = Drawing.new("Line")
    fill.Thickness = 3.0
    fill.Color = Color3.fromRGB(0, 255, 0)
    fill.Transparency = 0.9
    fill.Visible = false

    return {Bg = bg, Fill = fill}
end

local function remove2DHealthBar(player)
    if healthBars2D[player] then
        healthBars2D[player].Bg:Destroy()
        healthBars2D[player].Fill:Destroy()
        healthBars2D[player] = nil
    end
end

local function isVisible(targetPart)
    if not Settings.WallCheck then return true end
    if not targetPart or not targetPart.Parent then return false end
    local origin = Camera.CFrame.Position
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {LP.Character, Camera}
    params.IgnoreWater = true
    local hit = Workspace:Raycast(origin, targetPart.Position - origin, params)
    return (hit and hit.Instance:IsDescendantOf(targetPart.Parent)) or false
end

local function getTargetPart(char)
    if not char then return nil end
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    if Settings.AimPart == "Nearest" then
        local validPartNames = {"Head", "Torso", "HumanoidRootPart", "Left Arm", "Right Arm"}
        local bestPart = nil
        local shortestDist = math.huge

        for _, pName in ipairs(validPartNames) do
            local part = char:FindFirstChild(pName)
            if part and part:IsA("BasePart") then
                if isVisible(part) then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if screenPos.Z > 0 then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                        if dist < shortestDist then
                            shortestDist = dist
                            bestPart = part
                        end
                    end
                end
            end
        end

        return bestPart or char:FindFirstChild("Head") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    end

    return char:FindFirstChild(Settings.AimPart)
        or char:FindFirstChild("Head")
        or char:FindFirstChild("Torso")
        or char:FindFirstChild("HumanoidRootPart")
end

local function updateTarget()
    if not Settings.SilentAim then
        currentTargetPart = nil
        currentTargetPlayer = nil
        if InfoText then InfoText.Visible = false end
        return nil
    end

    local closestPart, closestPlayer = nil, nil
    local minFov = Settings.FOV
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local myChar = LP.Character

    if not myChar then
        if InfoText then InfoText.Visible = false end
        return nil
    end

    local countInFOV = 0

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character and not ignoredPlayers[player] then
            local char = player.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local aimPart = getTargetPart(char)

            if hum and hum.Health > 0 and aimPart then
                if Settings.TeamCheck and player.Team and LP.Team and player.Team == LP.Team then continue end
                if not isVisible(aimPart) then continue end

                local screenPos, onScreen = Camera:WorldToViewportPoint(aimPart.Position)
                if screenPos.Z > 0 then
                    local distToCenter = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if distToCenter <= Settings.FOV then
                        countInFOV = countInFOV + 1
                        if distToCenter < minFov then
                            minFov = distToCenter
                            closestPart = aimPart
                            closestPlayer = player
                        end
                    end
                end
            end
        end
    end

    if InfoText then
        InfoText.Text = "FOV Targets: " .. countInFOV
        InfoText.Position = Vector2.new(center.X, center.Y - Settings.FOV - 25)
        InfoText.Visible = true
    end

    currentTargetPart = closestPart
    currentTargetPlayer = closestPlayer
    return closestPart
end

task.spawn(function()
    local v250, v251 = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("ProjectileHandler", 5))
    end)

    if v250 and v251 and v251.SimulateProjectile then
        local originalSimulate = v251.SimulateProjectile
        v251.SimulateProjectile = function(...)
            local args = {...}

            local isLocalShooter = false
            pcall(function()
                if args[4] and LP.Character and args[4]:IsDescendantOf(LP.Character) then
                    isLocalShooter = true
                elseif args[8] and LP.Character then
                    local originPos = args[8].WorldPosition
                    if originPos and LP.Character:FindFirstChild("HumanoidRootPart") then
                        if (originPos - LP.Character.HumanoidRootPart.Position).Magnitude < 10 then
                            isLocalShooter = true
                        end
                    end
                end
            end)

            if Settings.SilentAim then
                local target = updateTarget()
                if target then
                    local v401 = args[8] and args[8].WorldPosition
                    if not v401 and args[4] then
                        local v441 = args[4]:FindFirstChild("GunFirePoint") or args[4]:FindFirstChild("FirePoint")
                        if v441 then v401 = v441.WorldPosition end
                    end
                    if not v401 and LP.Character then
                        local v442 = LP.Character:FindFirstChild("HumanoidRootPart")
                        if v442 then v401 = v442.Position end
                    end

                    if v401 then
                        local v443 = target.Position
                        if v443 then
                            local v450 = v443 - v401
                            if v450.Magnitude > 0.001 then
                                v450 = v450.Unit
                                if type(args[6]) == "table" then for i = 1, #args[6] do args[6][i] = v450 end
                                elseif type(args[6]) == "Vector3" then args[6] = v450 end

                                if type(args[7]) == "table" then for i = 1, #args[7] do args[7][i] = v450 end
                                elseif type(args[7]) == "Vector3" then args[7] = v450 end
                            end
                        end
                    end
                end
            end

            pcall(function()
                if isLocalShooter and Settings.SilentAim and currentTargetPlayer then
                    local muzzleOrigin
                    if args[4] then
                        local gp = args[4]:FindFirstChild("GunFirePoint") or args[4]:FindFirstChild("FirePoint")
                        if gp then muzzleOrigin = gp.WorldPosition end
                    end
                    if not muzzleOrigin and args[8] and args[8].WorldPosition then
                        muzzleOrigin = args[8].WorldPosition
                    end
                    if not muzzleOrigin and LP.Character then
                        local head = LP.Character:FindFirstChild("Head")
                        local hrp = LP.Character:FindFirstChild("HumanoidRootPart")
                        local ref = head or hrp
                        if ref then muzzleOrigin = ref.Position end
                    end

                    if muzzleOrigin then
                        drawTracers(muzzleOrigin, args[6])
                        if type(args[7]) == "table" and args[7] ~= args[6] then
                            drawTracers(muzzleOrigin, args[7])
                        elseif type(args[7]) == "Vector3" and type(args[6]) ~= "Vector3" then
                            drawTracers(muzzleOrigin, args[7])
                        end
                    end
                end
            end)

            return originalSimulate(table.unpack(args))
        end
    end
end)

local function update3DBoxESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local torso = char and (char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart"))

            if char and hum and hum.Health > 0 and torso then
                if Settings.TeamCheck and player.Team and LP.Team and (player.Team == LP.Team) then
                    remove3DBox(player)
                    remove2DHealthBar(player)
                    continue
                end

                local cf = torso.CFrame
                local size = Vector3.new(3.2, 5.2, 2.2)
                local offset = Vector3.new(0, -0.2, 0)

                local points = {
                    cf * CFrame.new(-size.X/2 + offset.X, size.Y/2 + offset.Y, -size.Z/2 + offset.Z),
                    cf * CFrame.new( size.X/2 + offset.X, size.Y/2 + offset.Y, -size.Z/2 + offset.Z),
                    cf * CFrame.new( size.X/2 + offset.X, size.Y/2 + offset.Y, size.Z/2 + offset.Z),
                    cf * CFrame.new(-size.X/2 + offset.X, size.Y/2 + offset.Y, -size.Z/2 + offset.Z),
                    cf * CFrame.new(-size.X/2 + offset.X, -size.Y/2 + offset.Y, -size.Z/2 + offset.Z),
                    cf * CFrame.new( size.X/2 + offset.X, -size.Y/2 + offset.Y, -size.Z/2 + offset.Z),
                    cf * CFrame.new( size.X/2 + offset.X, -size.Y/2 + offset.Y, size.Z/2 + offset.Z),
                    cf * CFrame.new(-size.X/2 + offset.X, -size.Y/2 + offset.Y, -size.Z/2 + offset.Z)
                }

                local screenPoints = {}
                local minX, maxX = math.huge, -math.huge
                local minY, maxY = math.huge, -math.huge
                local allOnScreen = true

                for i, pt in ipairs(points) do
                    local vec, onScreen = Camera:WorldToViewportPoint(pt.Position)
                    if not onScreen then allOnScreen = false break end
                    screenPoints[i] = Vector2.new(vec.X, vec.Y)

                    if vec.X < minX then minX = vec.X end
                    if vec.X > maxX then maxX = vec.X end
                    if vec.Y < minY then minY = vec.Y end
                    if vec.Y > maxY then maxY = vec.Y end
                end

                if Drawing and Settings.ESP3D and allOnScreen then
                    if not boxes3D[player] then boxes3D[player] = create3DBox() end
                    local lines = boxes3D[player]
                    local isTarget = (currentTargetPlayer == player)
                    local boxColor = isTarget and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)
                    local dist = (Camera.CFrame.Position - torso.Position).Magnitude
                    local calculatedThickness = math.clamp(10 / dist, 0.1, 0.8)

                    local connections = {
                        {1, 2}, {2, 3}, {3, 4}, {4, 1},
                        {5, 6}, {6, 7}, {7, 8}, {8, 5},
                        {1, 5}, {2, 6}, {3, 7}, {4, 8}
                    }

                    for i, conn in ipairs(connections) do
                        local l = lines[i]
                        l.From = screenPoints[conn[1]]
                        l.To = screenPoints[conn[2]]
                        l.Color = boxColor
                        l.Thickness = calculatedThickness
                        l.Transparency = 0.8
                        l.Visible = true
                    end
                else
                    remove3DBox(player)
                end

                if Drawing and Settings.ESPHealth and allOnScreen then
                    if not healthBars2D[player] then healthBars2D[player] = create2DHealthBar() end
                    local hbar = healthBars2D[player]

                    local barY = maxY + 6
                    local startVec = Vector2.new(minX, barY)
                    local endVec = Vector2.new(maxX, barY)

                    local healthPercent = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                    local currentFillVec = startVec:Lerp(endVec, healthPercent)
                    local barColor = Color3.fromRGB(255 * (1 - healthPercent), 255 * healthPercent, 0)

                    hbar.Bg.From = startVec
                    hbar.Bg.To = endVec
                    hbar.Bg.Visible = true

                    hbar.Fill.From = startVec
                    hbar.Fill.To = currentFillVec
                    hbar.Fill.Color = barColor
                    hbar.Fill.Visible = true
                else
                    remove2DHealthBar(player)
                end
            else
                remove3DBox(player)
                remove2DHealthBar(player)
            end
        end
    end
end

local function updateSkeletonESP()
    if not Drawing or not Settings.ESPSkeleton then
        for plr, lines in pairs(skeletons) do
            for _, line in ipairs(lines) do line.Visible = false end
        end
        return
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")

            if char and hum and hum.Health > 0 then
                if Settings.TeamCheck and player.Team and LP.Team and (player.Team == LP.Team) then
                    removeSkeleton(player)
                    continue
                end

                local head = char:FindFirstChild("Head")
                local torso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
                local leftArm = char:FindFirstChild("Left Arm") or char:FindFirstChild("LeftUpperArm")
                local rightArm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightUpperArm")
                local leftLeg = char:FindFirstChild("Left Leg") or char:FindFirstChild("LeftUpperLeg")
                local rightLeg = char:FindFirstChild("Right Leg") or char:FindFirstChild("RightUpperLeg")

                if head and torso and leftArm and rightArm and leftLeg and rightLeg then
                    if not skeletons[player] then skeletons[player] = createSkeleton() end
                    local lines = skeletons[player]
                    local isTarget = (currentTargetPlayer == player)

                    local skelColor = Color3.fromRGB(0, 255, 255)
                    if isTarget then skelColor = Color3.fromRGB(255, 0, 0)
                    elseif ignoredPlayers[player] then skelColor = Color3.fromRGB(0, 255, 0) end

                    local dist = (Camera.CFrame.Position - torso.Position).Magnitude
                    local calculatedThickness = math.clamp(12 / dist, 0.3, 1.2)

                    local joints = {
                        Head = Camera:WorldToViewportPoint(head.Position),
                        Torso = Camera:WorldToViewportPoint(torso.Position),
                        LeftArm = Camera:WorldToViewportPoint(leftArm.Position),
                        RightArm = Camera:WorldToViewportPoint(rightArm.Position),
                        LeftLeg = Camera:WorldToViewportPoint(leftLeg.Position),
                        RightLeg = Camera:WorldToViewportPoint(rightLeg.Position)
                    }

                    local connections = {
                        {joints.Head, joints.Torso}, {joints.Torso, joints.LeftArm}, {joints.Torso, joints.RightArm},
                        {joints.Torso, joints.LeftLeg}, {joints.Torso, joints.RightLeg}
                    }

                    for i, conn in ipairs(connections) do
                        local p1, p2 = conn[1], conn[2]
                        local l = lines[i]
                        if p1.Z > 0 and p2.Z > 0 then
                            l.From = Vector2.new(p1.X, p1.Y)
                            l.To = Vector2.new(p2.X, p2.Y)
                            l.Color = skelColor
                            l.Thickness = calculatedThickness
                            l.Transparency = 0.8
                            l.Visible = true
                        else l.Visible = false end
                    end
                else removeSkeleton(player) end
            else removeSkeleton(player) end
        end
    end
end

Players.PlayerRemoving:Connect(function(plr)
    remove3DBox(plr)
    removeSkeleton(plr)
    remove2DHealthBar(plr)
    ignoredPlayers[plr] = nil
end)

RunService.RenderStepped:Connect(function(dt)
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    if FOVCircle then
        FOVCircle.Position = center
        FOVCircle.Radius = Settings.FOV
        FOVCircle.Visible = Settings.SilentAim
    end

    updateTarget()
    updatePCStyleCrosshairAim(dt)
    updateGunCrosshairToPlayer(dt)

    update3DBoxESP()
    updateSkeletonESP()
end)

RunService.Heartbeat:Connect(function(dt)
    if Settings.SilentAim and currentTargetPart and isHoldingGun() then
        updateGunCrosshairToPlayer(dt)
    end
end)

task.spawn(function()
    while true do
        task.wait(1200)
        if Settings.AntiAFK then
            pcall(function()
                VirtualUser:Button1Down(Vector2.new(0,0))
                task.wait(0.1)
                VirtualUser:Button1Up(Vector2.new(0,0))
            end)
        end
    end
end)

local CombatTab = Window:Tab({ Title = "ต่อสู้", Icon = "crosshair" })
local VisualsTab = Window:Tab({ Title = "มองเห็น", Icon = "eye" })
local FarmTab = Window:Tab({ Title = "ฟาร์ม", Icon = "briefcase" })
local SettingsTab = Window:Tab({ Title = "ตั้งค่า", Icon = "settings" })

CombatTab:Toggle({
    Title = "เปิดระบบกระสุนคต",
    Desc = "เปิดใช้งานระบบดักจับกระสุนและขยับเป้าเล็งหาเป้าหมายเฉพาะตอนถือปืน",
    Value = false,
    Callback = function(v) Settings.SilentAim = v end,
})

CombatTab:Slider({
    Title = "ขนาดขอบเขตการล็อค",
    Desc = "ปรับขนาดวงกลมสำหรับค้นหาเป้าหมาย",
    Step = 5,
    Value = { Min = 50, Max = 600, Default = 180 },
    Callback = function(v) Settings.FOV = v end,
})

CombatTab:Dropdown({
    Title = "ตำแหน่งที่ล็อค",
    Desc = "เลือกส่วนร่างกายที่ต้องการให้กระสุนพุ่งไปหา",
    Values = { "หัว", "ลำตัว", "แขนซ้าย", "แขนขวา", "ขาซ้าย", "ขาขวา", "ใกล้ที่สุด" },
    Multi = false,
    Default = "หัว",
    Callback = function(v)
        if v == "หัว" then Settings.AimPart = "Head"
        elseif v == "ลำตัว" then Settings.AimPart = "Torso"
        elseif v == "แขนซ้าย" then Settings.AimPart = "Left Arm"
        elseif v == "แขนขวา" then Settings.AimPart = "Right Arm"
        elseif v == "ขาซ้าย" then Settings.AimPart = "Left Leg"
        elseif v == "ขาขวา" then Settings.AimPart = "Right Leg"
        elseif v == "ใกล้ที่สุด" then Settings.AimPart = "Nearest"
        end
    end,
})

CombatTab:Toggle({
    Title = "เช็คกำแพง",
    Desc = "ไม่ล็อคเป้าหมายหากมีสิ่งกีดขวางหรือกำแพงกั้น",
    Value = false,
    Callback = function(s) Settings.WallCheck = s end,
})

CombatTab:Toggle({
    Title = "เช็คทีม",
    Desc = "ไม่ทำการล็อคเป้าหมายที่อยู่ทีมเดียวกัน",
    Value = false,
    Callback = function(s) Settings.TeamCheck = s end,
})

VisualsTab:Toggle({
    Title = "เปิดกล่องรอบตัว",
    Desc = "แสดงกรอบกล่องรอบตัวผู้เล่นอื่น",
    Value = false,
    Callback = function(v) Settings.ESP3D = v end,
})

VisualsTab:Toggle({
    Title = "เปิดโครงกระดูก",
    Desc = "แสดงเส้นโครงกระดูกของตัวละครศัตรู",
    Value = false,
    Callback = function(v) Settings.ESPSkeleton = v end,
})

VisualsTab:Toggle({
    Title = "เปิดหลอดเลือด",
    Desc = "แสดงแถบพลังชีวิตของผู้เล่นอื่น",
    Value = false,
    Callback = function(v) Settings.ESPHealth = v end,
})

local currentMode = "MoneyPC"
local isFarming = false
local farmCooldowns = {}

local ModeKeywords = {
    MoneyPC = { "moneypc", "pc", "computer", "คอม" },
    DigCement = { "cement", "concrete", "mix", "ปูน", "ตัก", "จก", "ผสม" },
    Plaster = { "plaster", "brick", "wall", "ฉาบ", "อิฐ", "ก่อ", "ผนัง", "apply", "ปาด" }
}

local BuyActions = { "buy", "purchase", "ซื้อ", "order", "pay", "checkout" }
local function isPurchasePrompt(prompt)
    local action = (prompt.ActionText or ""):lower()
    for _, kw in ipairs(BuyActions) do
        if action:find(kw, 1, true) then return true end
    end
    return false
end

local function setDropdownLocked(dd, locked)
    if not dd then return end
    local ok = false

    pcall(function()
        if dd.SetEnabled then dd:SetEnabled(not locked); ok = true end
    end)

    if not ok then
        pcall(function()
            if locked and dd.Lock then dd:Lock() end
            if not locked and dd.Unlock then dd:Unlock() end
        end)
        pcall(function()
            if locked and dd.Disable then dd:Disable() end
            if not locked and dd.Enable then dd:Enable() end
        end)
    end
end

local farmModeDropdown

farmModeDropdown = FarmTab:Dropdown({
    Title = "โหมดออโต้ฟาร์ม",
    Desc = "เลือกประเภทงานที่ต้องการฟาร์ม",
    Values = { "ฟาร์มคอม", "จกปูน", "ฉาบปูน" },
    Multi = false,
    Default = "ฟาร์มคอม",
    Callback = function(v)
        if isFarming then
            local displayVal
            if currentMode == "MoneyPC" then displayVal = "ฟาร์มคอม"
            elseif currentMode == "DigCement" then displayVal = "จกปูน"
            elseif currentMode == "Plaster" then displayVal = "ฉาบปูน" end
            pcall(function() farmModeDropdown:SetValue(displayVal) end)
            return
        end
        if v == "ฟาร์มคอม" then currentMode = "MoneyPC"
        elseif v == "จกปูน" then currentMode = "DigCement"
        elseif v == "ฉาบปูน" then currentMode = "Plaster" end
    end
})

local function getObjectPos(obj)
    if obj:IsA("BasePart") then return obj.Position end
    if obj:IsA("Model") then return obj:GetPivot().Position end
    local part = obj:FindFirstChildWhichIsA("BasePart", true)
    if part then return part.Position end
    if obj.Parent then
        if obj.Parent:IsA("BasePart") then return obj.Parent.Position end
        if obj.Parent:IsA("Model") then return obj.Parent:GetPivot().Position end
    end
    return nil
end

local function lookAtTarget(pos)
    if Camera and pos then Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, pos) end
end

local function moveToTarget(targetPos)
    local char = LP.Character
    local hum, hrp = char and char:FindFirstChildWhichIsA("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not hrp or not targetPos then return false end

    local dirToTarget = (targetPos - hrp.Position)
    dirToTarget = Vector3.new(dirToTarget.X, 0, dirToTarget.Z).Unit
    local safeStopPos = targetPos - (dirToTarget * 2.5)

    local path = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 4 })
    local success = pcall(function() path:ComputeAsync(hrp.Position, safeStopPos) end)
    if success and path.Status == Enum.PathStatus.Success then
        for _, wp in ipairs(path:GetWaypoints()) do
            if not isFarming then break end
            if wp.Action == Enum.PathWaypointAction.Jump then hum.Jump = true end
            lookAtTarget(targetPos)
            hum:MoveTo(wp.Position)
            local reached = false
            local conn = hum.MoveToFinished:Connect(function() reached = true end)
            local t = 0
            while not reached and isFarming and t < 2 do
                lookAtTarget(targetPos)
                if (hrp.Position - wp.Position).Magnitude <= 4 then break end
                task.wait(0.1)
                t = t + 0.1
            end
            if conn then conn:Disconnect() end
        end
    end

    local startTick, lastPos = tick(), hrp.Position
    while isFarming and (hrp.Position - safeStopPos).Magnitude > 4 do
        lookAtTarget(targetPos)
        hum:MoveTo(safeStopPos)
        if (hrp.Position - lastPos).Magnitude < 0.5 then hum.Jump = true end
        lastPos = hrp.Position
        if (tick() - startTick) > 10 then return false end
        task.wait(0.2)
    end
    return true
end

local function matchesKeywords(text, keywords)
    if not text or text == "" then return false end
    local lowerText = text:lower()
    local cleanText = lowerText:gsub("[%[%]%(%)%-]+", " ")
    for _, kw in ipairs(keywords) do
        if cleanText:find(kw, 1, true) then return true end
    end
    return false
end

local function findNearestTask()
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil, nil end

    local nearestPrompt, nearestPos, minDist, now = nil, nil, math.huge, tick()
    local keywords = ModeKeywords[currentMode] or ModeKeywords.MoneyPC

    for _, prompt in ipairs(Workspace:GetDescendants()) do
        if prompt:IsA("ProximityPrompt") and prompt.Enabled then
            if currentMode == "Plaster" and isPurchasePrompt(prompt) then
                continue
            end

            local parentName = prompt.Parent and prompt.Parent.Name or ""
            local grandParentName = (prompt.Parent and prompt.Parent.Parent) and prompt.Parent.Parent.Name or ""

            local isMatch = matchesKeywords(prompt.ActionText, keywords)
                or matchesKeywords(prompt.ObjectText, keywords)
                or matchesKeywords(parentName, keywords)
                or matchesKeywords(grandParentName, keywords)

            if isMatch and (not farmCooldowns[prompt] or (now - farmCooldowns[prompt]) > 8) then
                local pos = getObjectPos(prompt.Parent)
                if pos then
                    local dist = (hrp.Position - pos).Magnitude
                    if dist < minDist then
                        minDist = dist
                        nearestPrompt = prompt
                        nearestPos = pos
                    end
                end
            end
        end
    end

    return nearestPrompt, nearestPos
end

FarmTab:Toggle({
    Title = "เริ่มทำงาน",
    Desc = "เปิดหรือปิดระบบออโต้ฟาร์มจำลองการกดมือถือ",
    Value = false,
    Callback = function(state)
        isFarming = state

        setDropdownLocked(farmModeDropdown, state)

        if state then
            task.spawn(function()
                while isFarming do
                    local char = LP.Character
                    local hum, hrp = char and char:FindFirstChildWhichIsA("Humanoid"),
                                      char and char:FindFirstChild("HumanoidRootPart")
                    if not char or not hum or not hrp then
                        task.wait(1); continue
                    end

                    local prompt, targetPos = findNearestTask()
                    if not prompt or not targetPos then
                        task.wait(1.5); continue
                    end

                    if not moveToTarget(targetPos) or not isFarming then
                        farmCooldowns[prompt] = tick()
                        task.wait(0.5)
                        continue
                    end

                    hum:MoveTo(hrp.Position)
                    hrp.CFrame = CFrame.lookAt(
                        hrp.Position,
                        Vector3.new(targetPos.X, hrp.Position.Y, targetPos.Z)
                    )
                    lookAtTarget(targetPos)
                    task.wait(0.3)

                    if prompt and prompt.Enabled then
                        pcall(function()
                            prompt:InputHoldBegin()
                        end)

                        local holdTime = (prompt.HoldDuration or 2) + 0.5
                        local elapsed = 0

                        while isFarming and prompt.Enabled and elapsed < holdTime do
                            lookAtTarget(targetPos)
                            task.wait(0.1)
                            elapsed = elapsed + 0.1
                        end

                        pcall(function()
                            prompt:InputHoldEnd()
                        end)
                    end

                    farmCooldowns[prompt] = tick()
                    task.wait(0.4)
                end
            end)
        end
    end
})

FarmTab:Toggle({
    Title = "เปิดระบบกันเตะยี่สิบนาที",
    Desc = "ป้องกันการถูกเตะออกจากห้องเมื่อไม่ได้ขยับนานเกินไป",
    Value = false,
    Callback = function(v) Settings.AntiAFK = v end,
})

local function refreshPlayerList()
    local playerList = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then table.insert(playerList, plr.Name) end
    end
    return playerList
end

local ignoreDropdown = SettingsTab:Dropdown({
    Title = "ผู้เล่นที่ไม่ต้องการล็อค",
    Desc = "เลือกรายชื่อผู้เล่นที่ต้องการยกเว้นไม่ให้ระบบล็อคใส่",
    Values = refreshPlayerList(),
    Multi = true,
    Default = {},
    Callback = function(selectedList)
        for plr, _ in pairs(ignoredPlayers) do
            ignoredPlayers[plr] = false
        end

        if selectedList then
            for _, name in pairs(selectedList) do
                local plr = Players:FindFirstChild(name)
                if plr then
                    ignoredPlayers[plr] = true
                end
            end
        end
    end,
})

SettingsTab:Button({
    Title = "รีเฟรชรายชื่อผู้เล่น",
    Desc = "กดเพื่ออัปเดตรายชื่อคนเข้าและออกเกมใหม่ทันทีแบบเงียบๆ",
    Callback = function()
        ignoreDropdown:SetValues(refreshPlayerList())
    end,
})

Players.PlayerAdded:Connect(function() ignoreDropdown:SetValues(refreshPlayerList()) end)
Players.PlayerRemoving:Connect(function(plr)
    ignoredPlayers[plr] = nil
    ignoreDropdown:SetValues(refreshPlayerList())
end)
