-- PrisonHub v3.7 | WindUI | Cuộc Sống Trong Nhà Tù
-- v3.7: Door Unlock (mở mọi cửa phía client), Auto Eat (tự ăn khi HP thấp, hết đồ thì tự đi lấy)
-- v3.6: X-Ray (nhìn xuyên tường, mờ 0.6–0.7), Auto Punch + Loop Teleport đấm tay thật (cơ chế đấm của game), chọn người cho Loop súng / Loop đấm (tab Lists), Loop teleport tới người đã chọn (tab Players)
-- v3.5: Loop TP + Auto Gun tự chọn mục tiêu theo team (Inmates/Criminals → Guards), nhặt súng ở Guard base cho mọi team (Remington → M4A1/MP5/Revolver/M700), Server Hop chỉ vào server ≥ N người (mặc định 10)
-- v3.4: Leo thang dùng súng khi bắt hụt N lần (Remington 870 ưu tiên, tự nhặt ở Guard base), Blacklist/Whitelist, Loop Teleport + Auto Gun
-- v3.3: Server Hop + Rejoin (tab Utility), Auto Arrest/Aura tự Taser cả Criminals và Trespassing Inmates trước khi bắt
-- v3.2: Arrest Aura (không teleport), Auto Arrest tự dùng Taser bắn Hostile Inmates rồi bắt ngay
--       (Hostile Inmates chỉ bắt được khi có attribute "Tased" - xác nhận từ HandcuffsClient)
-- v3.1: tab Players (dropdown chọn người, Ô NHẬP TÊN để chọn/teleport, teleport tới người đã chọn, spectate),
--       Anti-Arrest (né Guards cầm Handcuffs + khôi phục di chuyển khi bị còng)
-- v2.9+: Car tab (Car Fly), Auto Arrest, Spin Bot, Bunny Hop, Teleport, Aimlock, Auto-Shoot, Auto-Invisible <35HP
local CONFIG = {
    Title = "PrisonHub", Author = "vxmpingz_", Folder = "PrisonHub",
    ExpectedPlaceId = 155615604, StatsInterval = 1, KillLogSize = 50, KillLogShown = 12,
    RosterNamesPerTeam = 8, DefaultFOV = 70, KillAuraRange = 20, KillAuraInterval = 0.15,
    PickupSettle = 0.4, InvisDepth = 75, InvisTransparency = 0.5, TaseWindow = 10,
    TeamStepWait = 1.5, TeamAttemptWait = 2.5, TeamAttempts = 5,
    AimlockRange = 300, AimlockSmoothing = 0.18,
    AutoShootInterval = 0.12, AutoShootRange = 80,
    AutoInvisHP = 35,
    WindUIUrl = "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
}

if getgenv and getgenv().PrisonHubUnload then pcall(getgenv().PrisonHubUnload) end

local Players       = game:GetService("Players")
local Teams         = game:GetService("Teams")
local RunService    = game:GetService("RunService")
local Lighting      = game:GetService("Lighting")
local Stats         = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser   = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera      = workspace.CurrentCamera
local startTime   = os.clock()

local connections, killLog, espObjects = {}, {}, {}
local running = true
local originals = { lighting=nil, fov=Camera and Camera.FieldOfView or CONFIG.DefaultFOV, zoom=LocalPlayer.CameraMaxZoomDistance }
local state = {
    godMode=false, invisible=false, fly=false, noclip=false, killAura=false, esp=false, espNames=false,
    antiTaser=false, aimlock=false, fovCircle=false, autoShoot=false, autoShootTrespassing=false, autoInvis=false
}
local flyBV, flyBG, flyConn, noclipConn, killAuraConn, godModeConn, invisConn
local autoShootConn, aimlockConn, autoInvisConn
local hoverTargetY
local setInvisible
local flySpeed = 50

local meleeEvent   = ReplicatedStorage:FindFirstChild("meleeEvent")
local Remotes      = ReplicatedStorage:FindFirstChild("Remotes")
local GunRemotes   = ReplicatedStorage:FindFirstChild("GunRemotes")
local pickupRemote = Remotes and Remotes:FindFirstChild("InteractWithItem")
local giverRemote  = Remotes and Remotes:FindFirstChild("GiverPressed")
local teamRemote   = Remotes and Remotes:FindFirstChild("RequestTeamChange")
local taseRemote   = GunRemotes and GunRemotes:FindFirstChild("PlayerTased")
local shootEvent   = GunRemotes and GunRemotes:FindFirstChild("ShootEvent")

local function log(level, msg) print(string.format("[PrisonHub][%s] %s", level, tostring(msg))) end
local function safe(label, fn, ...)
    local ok, result = pcall(fn, ...)
    if not ok then log("ERROR", label .. ": " .. tostring(result)) return nil end
    return result
end
local function divider(tab) pcall(function() tab:Divider() end) end
local function track(conn) connections[#connections+1] = conn return conn end

local WindUI = safe("load WindUI", function() return loadstring(game:HttpGet(CONFIG.WindUIUrl))() end)
if not WindUI then warn("[PrisonHub] WindUI failed to load.") return end
local function notify(title, content)
    safe("notify", function() WindUI:Notify({ Title=title, Content=content, Duration=4 }) end)
end

local Window      = WindUI:CreateWindow({ Title=CONFIG.Title, Author=CONFIG.Author, Folder=CONFIG.Folder, Size=UDim2.fromOffset(620,500), Theme="Dark", Transparent=true })
local OverviewTab = Window:Tab({ Title="Overview",  Icon="activity" })
local CombatTab   = Window:Tab({ Title="Combat",    Icon="sword" })
local AimTab      = Window:Tab({ Title="Aimlock",   Icon="crosshair" })
local MovementTab = Window:Tab({ Title="Movement",  Icon="zap" })
local CarTab      = Window:Tab({ Title="Car",       Icon="car" })
local TeleportTab = Window:Tab({ Title="Teleport",  Icon="map-pin" })
local PlayersTab  = Window:Tab({ Title="Players",   Icon="user" })
local ListTab     = Window:Tab({ Title="Lists",     Icon="list" })
local PickupTab   = Window:Tab({ Title="Pickups",   Icon="package" })
local TeamSwapTab = Window:Tab({ Title="Team Swap", Icon="refresh-cw" })
local ESPTab      = Window:Tab({ Title="ESP",       Icon="eye" })
local KillsTab    = Window:Tab({ Title="Kill Log",  Icon="skull" })
local TeamsTab    = Window:Tab({ Title="Teams",     Icon="users" })
local UtilTab     = Window:Tab({ Title="Utility",   Icon="wrench" })
local SettingsTab = Window:Tab({ Title="Settings",  Icon="settings" })

local API = {
    Window=Window, WindUI=WindUI, CONFIG=CONFIG, state=state, notify=notify, track=track, safe=safe, log=log,
    Tabs={ Overview=OverviewTab, Combat=CombatTab, Aim=AimTab, Movement=MovementTab, Car=CarTab, Teleport=TeleportTab, Players=PlayersTab,
           Pickups=PickupTab, TeamSwap=TeamSwapTab, ESP=ESPTab, Kills=KillsTab, Teams=TeamsTab, Utility=UtilTab, Settings=SettingsTab }
}
if getgenv then getgenv().PrisonHubAPI = API end

-- ===== OVERVIEW =====
local overview = OverviewTab:Paragraph({ Title="Server", Desc="Collecting..." })
local frames, acc, fps = 0, 0, 0
track(RunService.RenderStepped:Connect(function(dt)
    frames += 1; acc += dt
    if acc >= 1 then fps = math.floor(frames/acc+0.5); frames, acc = 0, 0 end
end))
local function getPing()
    local net = Stats:FindFirstChild("Network")
    local item = net and net:FindFirstChild("ServerStatsItem")
    local dp = item and item:FindFirstChild("Data Ping")
    return dp and math.floor(dp:GetValue()) or -1
end
local function fmtTime(s) return string.format("%02d:%02d:%02d", s//3600, (s%3600)//60, s%60) end
OverviewTab:Button({ Title="Copy Job ID", Callback=function()
    if setclipboard then safe("copy", setclipboard, game.JobId); notify("Copied", game.JobId) else notify("Unsupported","setclipboard unavailable") end
end })
OverviewTab:Button({ Title="Reset Character", Desc="Kills your character and respawns", Callback=function()
    safe("reset", function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end)
end })

-- ===== HOSTILE DETECTION =====
-- Team hostile logic (verified from game):
--   Guards     → hostile to: Criminals, Inmates (in restricted zone counted as trespassing)
--   Criminals  → hostile to: Guards
--   Inmates    → not hostile by default; may trespass
-- "Trespassing Inmate" = Inmate detected inside Guards-only zone (X < 850, Z < 2350 roughly)
local GUARD_ZONE = { xMin=650, xMax=900, zMin=2250, zMax=2380 } -- Guards base approximate zone

local function isInGuardZone(char)
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local p = hrp.Position
    return p.X > GUARD_ZONE.xMin and p.X < GUARD_ZONE.xMax and p.Z > GUARD_ZONE.zMin and p.Z < GUARD_ZONE.zMax
end

local function isHostileToMe(p)
    local myTeam = LocalPlayer.Team and LocalPlayer.Team.Name
    local theirTeam = p.Team and p.Team.Name
    if not myTeam or not theirTeam then return false end
    if myTeam == "Guards" then
        return theirTeam == "Criminals" or theirTeam == "Inmates"
    elseif myTeam == "Criminals" then
        return theirTeam == "Guards"
    elseif myTeam == "Inmates" then
        return theirTeam == "Guards" or theirTeam == "Criminals"
    end
    return false
end

local function isTrespassingInmate(p)
    return p.Team and p.Team.Name == "Inmates" and p.Character and p.Character:GetAttribute("Trespassing") == true
end

local function shouldAutoShoot(p)
    if p == LocalPlayer then return false end
    if not p.Character then return false end
    local hum = p.Character:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if isHostileToMe(p) then return true end
    if state.autoShootTrespassing and isTrespassingInmate(p) then return true end
    return false
end

-- ===== COMBAT =====
CombatTab:Toggle({ Title="God Mode", Desc="Keeps health at max every frame", Default=false, Callback=function(v)
    state.godMode = v
    if godModeConn then godModeConn:Disconnect(); godModeConn = nil end
    if v then
        godModeConn = track(RunService.Heartbeat:Connect(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
        end))
    end
end })

CombatTab:Toggle({ Title="Kill Aura", Desc="Gọi thẳng meleeEvent trên người trong tầm (không dùng animation đấm thật; xem Auto Punch bên dưới)", Default=false, Callback=function(v)
    state.killAura = v
    if killAuraConn then killAuraConn:Disconnect(); killAuraConn = nil end
    if not v then return end
    if not meleeEvent then notify("Kill Aura","meleeEvent not found") return end
    local last = 0
    killAuraConn = track(RunService.Heartbeat:Connect(function()
        if os.clock() - last < CONFIG.KillAuraInterval then return end
        last = os.clock()
        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 and (hrp.Position - myHRP.Position).Magnitude <= CONFIG.KillAuraRange then
                    safe("killaura", function() meleeEvent:FireServer(p, "Hammer") end)
                end
            end
        end
    end))
end })
CombatTab:Slider({ Title="Kill Aura Range", Step=1, Value={ Min=5, Max=60, Default=CONFIG.KillAuraRange }, Callback=function(v) CONFIG.KillAuraRange = v end })

-- ===== AUTO SHOOT (ShootEvent-based) =====
divider(CombatTab)
CombatTab:Paragraph({ Title="Auto Shoot", Desc="Tự động bắn dựa theo team (ShootEvent). Hostile = enemy theo team logic. Trespassing = Inmate vào zone Guards." })

local function getClosestHostile()
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil, nil end
    local closest, closestDist, closestHRP = nil, CONFIG.AutoShootRange, nil
    for _, p in ipairs(Players:GetPlayers()) do
        if shouldAutoShoot(p) then
            local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist = (hrp.Position - myHRP.Position).Magnitude
                if dist < closestDist then
                    closest = p; closestDist = dist; closestHRP = hrp
                end
            end
        end
    end
    return closest, closestHRP
end

CombatTab:Toggle({ Title="Auto Shoot (Hostile)", Desc="Tự động bắn Guards/Criminals/Inmates (theo team bạn đang ở)", Default=false, Callback=function(v)
    state.autoShoot = v
    if autoShootConn then autoShootConn:Disconnect(); autoShootConn = nil end
    if not v then return end
    if not shootEvent then notify("Auto Shoot","ShootEvent không tìm thấy") return end
    local last = 0
    autoShootConn = track(RunService.Heartbeat:Connect(function()
        if os.clock() - last < CONFIG.AutoShootInterval then return end
        last = os.clock()
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChildOfClass("Tool") then return end
        local target, hrp = getClosestHostile()
        if not target or not hrp then return end
        local aimPart = target.Character:FindFirstChild("Head") or hrp
        local origin = (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")).Position
        -- format xác nhận bằng remote-spy: FireServer({ {origin, hitPos, hitPart} })
        safe("autoshoot", function()
            shootEvent:FireServer({ { origin, aimPart.Position, aimPart } })
        end)
    end))
end })

CombatTab:Toggle({ Title="Bắn Trespassing Prisoner", Desc="Bật thêm: tự động bắn Inmates đang vào zone Guards (mặc định tắt)", Default=false, Callback=function(v)
    state.autoShootTrespassing = v
end })

CombatTab:Slider({ Title="Auto Shoot Range", Step=5, Value={ Min=20, Max=200, Default=CONFIG.AutoShootRange }, Callback=function(v) CONFIG.AutoShootRange = v end })

-- ===== ANTI TASER =====
local walkBaseline, taseUntil = 16, 0
local function mentionsMe(...)
    local sawInstance = false
    for _, a in ipairs({...}) do
        if typeof(a) == "Instance" then
            sawInstance = true
            local c = LocalPlayer.Character
            if a == LocalPlayer or a == c or (c and a:IsDescendantOf(c)) then return true end
        end
    end
    return not sawInstance
end
track(RunService.Heartbeat:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum and hum.WalkSpeed > 0.5 and os.clock() > taseUntil then walkBaseline = hum.WalkSpeed end
end))
if taseRemote then
    track(taseRemote.OnClientEvent:Connect(function(...)
        if state.antiTaser and mentionsMe(...) then
            taseUntil = os.clock() + CONFIG.TaseWindow
            notify("Anti Taser", "Phát hiện bị Taser, đang giữ WalkSpeed")
        end
    end))
end
track(RunService.Stepped:Connect(function()
    if not state.antiTaser or os.clock() > taseUntil then return end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    if hum.WalkSpeed < walkBaseline then hum.WalkSpeed = walkBaseline end
    if hum.PlatformStand and not state.fly then hum.PlatformStand = false end
end))
CombatTab:Toggle({ Title="Anti Taser", Desc="Bị Taser bắn thì giữ lại WalkSpeed", Default=false, Callback=function(v)
    state.antiTaser = v
    if not v then taseUntil = 0 end
end })

-- ===== AUTO INVISIBLE < 35 HP =====
divider(CombatTab)
local autoInvisFired = false
CombatTab:Toggle({ Title="Auto Invisible (dưới 35 HP)", Desc="Tự động bật Invisible khi HP ≤ 35, tự tắt khi full HP", Default=false, Callback=function(v)
    state.autoInvis = v
    if autoInvisConn then autoInvisConn:Disconnect(); autoInvisConn = nil end
    if not v then autoInvisFired = false return end
    autoInvisConn = track(RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if hum.Health > 0 and hum.Health <= CONFIG.AutoInvisHP then
            if not autoInvisFired then
                autoInvisFired = true
                safe("auto-invis-on", setInvisible, true)
                notify("⚠ Auto Invisible", "HP thấp ("..math.floor(hum.Health)..") - đã bật Invisible")
            end
        elseif hum.Health >= hum.MaxHealth * 0.9 then
            if autoInvisFired then
                autoInvisFired = false
                safe("auto-invis-off", setInvisible, false)
            end
        end
    end))
end })

-- ===== AIMLOCK =====
local fovCircle
local aimlockTarget = nil
local AIMLOCK_FOV = 80

local function destroyFOVCircle()
    if fovCircle then fovCircle:Remove(); fovCircle = nil end
end
local function createFOVCircle()
    destroyFOVCircle()
    if not Drawing then return end
    fovCircle = Drawing.new("Circle")
    fovCircle.Visible    = true
    fovCircle.Radius     = AIMLOCK_FOV
    fovCircle.Color      = Color3.fromRGB(255, 255, 255)
    fovCircle.Thickness  = 1.5
    fovCircle.Filled     = false
    fovCircle.Transparency = 0.8
    fovCircle.Position   = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
end

AimTab:Toggle({ Title="FOV Circle", Desc="Hiển thị vòng tròn FOV aimlock trên màn hình", Default=false, Callback=function(v)
    state.fovCircle = v
    if v then createFOVCircle() else destroyFOVCircle() end
end })
AimTab:Slider({ Title="FOV Radius", Step=5, Value={ Min=20, Max=250, Default=AIMLOCK_FOV }, Callback=function(v)
    AIMLOCK_FOV = v
    if fovCircle then fovCircle.Radius = v end
end })

local function getAimlockTarget()
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil end
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local best, bestDist = nil, CONFIG.AimlockRange
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            local head = p.Character:FindFirstChild("Head")
            if hum and hum.Health > 0 and head then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist2D < AIMLOCK_FOV and dist2D < bestDist then
                        best = p; bestDist = dist2D
                    end
                end
            end
        end
    end
    return best
end

AimTab:Toggle({ Title="Aimlock", Desc="Khóa aim vào đầu target gần nhất trong FOV circle", Default=false, Callback=function(v)
    state.aimlock = v
    if aimlockConn then aimlockConn:Disconnect(); aimlockConn = nil end
    if not v then aimlockTarget = nil return end
    aimlockConn = track(RunService.RenderStepped:Connect(function()
        aimlockTarget = getAimlockTarget()
        if not aimlockTarget or not aimlockTarget.Character then return end
        local head = aimlockTarget.Character:FindFirstChild("Head")
        if not head then return end
        local cf = Camera.CFrame
        local targetCF = CFrame.new(cf.Position, head.Position)
        Camera.CFrame = cf:Lerp(targetCF, CONFIG.AimlockSmoothing)
        -- update fov circle position
        if fovCircle then
            fovCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        end
    end))
end })
AimTab:Slider({ Title="Aimlock Smoothing", Desc="0.1=mượt, 1.0=snap ngay", Step=0.05, Value={ Min=0.05, Max=1.0, Default=CONFIG.AimlockSmoothing }, Callback=function(v) CONFIG.AimlockSmoothing = v end })
AimTab:Toggle({ Title="Aimlock chỉ Hostile", Desc="Bật = chỉ lock hostile; Tắt = lock tất cả player", Default=false, Callback=function(v)
    -- stored in state for getAimlockTarget to check
    state.aimlockHostileOnly = v
end })

-- override getAimlockTarget to respect hostile filter
local _baseGetAimlockTarget = getAimlockTarget
getAimlockTarget = function()
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil end
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local best, bestDist = nil, AIMLOCK_FOV
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            if state.aimlockHostileOnly and not isHostileToMe(p) then continue end
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            local head = p.Character:FindFirstChild("Head")
            if hum and hum.Health > 0 and head then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist2D < AIMLOCK_FOV and dist2D < bestDist then
                        best = p; bestDist = dist2D
                    end
                end
            end
        end
    end
    return best
end

-- ===== TELEPORT =====
local TELEPORT_LOCATIONS = {
    { name="Guards Base",       pos=Vector3.new(801,  99,  2299) },
    { name="Criminals Base",    pos=Vector3.new(-975, 107, 2058) },
    { name="Courtyard",         pos=Vector3.new(842,  97,  2478) },
    { name="Cells",             pos=Vector3.new(917,  99,  2435) },
    { name="Cafeteria",         pos=Vector3.new(949,  99,  2325) },
    { name="Roof (Cellblock)",  pos=Vector3.new(917,  148, 2458) },
    { name="Prison Gate",       pos=Vector3.new(505,  104, 2241) },
    { name="Outside Prison",    pos=Vector3.new(220,  63,  2347) },
    { name="Neutral Spawn",     pos=Vector3.new(842,  97,  2478) },
}

local function teleportTo(pos)
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then notify("Teleport","Chưa có nhân vật") return end
    hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
    if hoverTargetY then hoverTargetY = pos.Y + 3 end
    notify("📍 Teleport", "Đã tới " .. tostring(pos))
end

TeleportTab:Paragraph({ Title="Teleport nhanh", Desc="Dịch chuyển tới các khu vực chính trong game. Nếu đang Hover/Fly thì Y tự cập nhật." })
for _, loc in ipairs(TELEPORT_LOCATIONS) do
    TeleportTab:Button({ Title=loc.name, Callback=function() teleportTo(loc.pos) end })
end
divider(TeleportTab)
TeleportTab:Button({ Title="Teleport tới Target Aimlock", Desc="Tp ngay tới player đang bị aimlock lock", Callback=function()
    if aimlockTarget and aimlockTarget.Character then
        local hrp2 = aimlockTarget.Character:FindFirstChild("HumanoidRootPart")
        if hrp2 then teleportTo(hrp2.Position + Vector3.new(0,3,0)) end
    else
        notify("Teleport","Chưa có aimlock target") 
    end
end })
TeleportTab:Button({ Title="Teleport tới Player...", Desc="Nhập tên rồi tp", Callback=function()
    -- fallback: tp tới người gần nhất
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local closest, closestDist = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hrp2 = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp2 then
                local d = (hrp2.Position - myHRP.Position).Magnitude
                if d < closestDist then closest=p; closestDist=d end
            end
        end
    end
    if closest then
        local hrp2 = closest.Character:FindFirstChild("HumanoidRootPart")
        if hrp2 then teleportTo(hrp2.Position + Vector3.new(0,3,0)); notify("Teleport","→ "..closest.Name) end
    end
end })

-- ===== MOVEMENT: INVISIBLE =====
local invisParts, invisBusy = {}, false
local function collectInvisParts()
    invisParts = {}
    local char = LocalPlayer.Character
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and d.Transparency == 0 then
            invisParts[#invisParts+1] = d
        end
    end
end
local function applyInvisTransparency(v)
    for _, part in ipairs(invisParts) do
        if part.Parent then part.Transparency = v and CONFIG.InvisTransparency or 0 end
    end
end
-- forward declare so auto-invis toggle above can reference it
setInvisible = function(v)
    state.invisible = v
    if invisConn then invisConn:Disconnect(); invisConn = nil end
    if v then
        collectInvisParts()
        applyInvisTransparency(true)
        invisConn = track(RunService.Heartbeat:Connect(function()
            if invisBusy then return end
            local char = LocalPlayer.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum or hum.Health <= 0 then return end
            invisBusy = true
            pcall(function()
                local oldCF, oldOff = hrp.CFrame, hum.CameraOffset
                local target = oldCF * CFrame.new(0, -CONFIG.InvisDepth, 0)
                local offset = target:ToObjectSpace(CFrame.new(oldCF.Position)).Position
                hrp.CFrame = target
                hum.CameraOffset = offset
                RunService.RenderStepped:Wait()
                hrp.CFrame = oldCF
                hum.CameraOffset = oldOff
            end)
            invisBusy = false
        end))
    else
        applyInvisTransparency(false)
    end
end
MovementTab:Toggle({ Title="Invisible", Desc="Server thấy bạn dưới lòng đất; màn hình hiện ghost", Default=false, Callback=function(v)
    safe("invisible", setInvisible, v)
end })

-- ===== MOVEMENT: FLY =====
local function stopFly()
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    if flyBV then flyBV:Destroy(); flyBV = nil end
    if flyBG then flyBG:Destroy(); flyBG = nil end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
end
local function startFly()
    stopFly()
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    local hum  = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    hum.PlatformStand = true
    flyBV = Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(1e5,1e5,1e5); flyBV.Velocity=Vector3.zero; flyBV.Parent=hrp
    flyBG = Instance.new("BodyGyro");    flyBG.MaxTorque=Vector3.new(1e5,1e5,1e5); flyBG.P=1e4; flyBG.D=100; flyBG.CFrame=hrp.CFrame; flyBG.Parent=hrp
    flyConn = track(RunService.RenderStepped:Connect(function()
        local c    = LocalPlayer.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        local h    = c and c:FindFirstChildOfClass("Humanoid")
        if not root or not h or not flyBV or not flyBV.Parent then return end
        h.PlatformStand = true
        local cam = workspace.CurrentCamera
        local rel = cam.CFrame:VectorToObjectSpace(h.MoveDirection)
        local dir = cam.CFrame.LookVector * (-rel.Z) + cam.CFrame.RightVector * rel.X
        local K   = Enum.KeyCode
        if UserInputService:IsKeyDown(K.Space) or h.Jump then dir += Vector3.yAxis end
        if UserInputService:IsKeyDown(K.LeftControl) then dir -= Vector3.yAxis end
        if dir.Magnitude > 1 then dir = dir.Unit end
        flyBV.Velocity = dir * flySpeed
        local flat = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
        if flat.Magnitude > 0.01 then flyBG.CFrame = CFrame.new(root.Position, root.Position + flat) end
    end))
end
MovementTab:Toggle({ Title="Fly", Desc="WASD/joystick = bay theo camera. Jump/Space = lên, Ctrl = xuống", Default=false, Callback=function(v)
    state.fly = v
    if v then startFly() else stopFly() end
end })
MovementTab:Slider({ Title="Fly Speed", Step=5, Value={ Min=10, Max=200, Default=flySpeed }, Callback=function(v) flySpeed = v end })

-- ===== MOVEMENT: NOCLIP =====
local noclipSaved = {}
local noclipMode, noclipSuppress = nil, false
local hoverBV, hoverConn
local hoverSpeed = 30
local voidToggle, hoverToggle

local function noclipOff()
    for part, saved in pairs(noclipSaved) do
        if part.Parent then
            part.CollisionGroup = saved.group
            part.CanCollide     = saved.canCollide
        end
    end
    noclipSaved = {}
end
local function stopHover()
    if hoverConn then hoverConn:Disconnect(); hoverConn = nil end
    if hoverBV   then hoverBV:Destroy();      hoverBV = nil end
    hoverTargetY = nil
end
local function startHover()
    stopHover()
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    hoverTargetY = hrp.Position.Y
    hoverBV = Instance.new("BodyVelocity")
    hoverBV.MaxForce = Vector3.new(1e6,1e6,1e6)
    hoverBV.Velocity = Vector3.zero
    hoverBV.Parent   = hrp
    hoverConn = track(RunService.RenderStepped:Connect(function(dt)
        local c    = LocalPlayer.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        local h    = c and c:FindFirstChildOfClass("Humanoid")
        if not root or not h or not hoverBV or not hoverBV.Parent or not hoverTargetY then return end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) or h.Jump then hoverTargetY += hoverSpeed * dt end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then hoverTargetY -= hoverSpeed * dt end
        local md = h.MoveDirection
        local vy = math.clamp((hoverTargetY - root.Position.Y) * 8, -100, 100)
        hoverBV.Velocity = Vector3.new(md.X * h.WalkSpeed, vy, md.Z * h.WalkSpeed)
    end))
end
local function startNoclipLoop()
    noclipConn = track(RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("BasePart") then
                if not noclipSaved[d] then noclipSaved[d] = { group=d.CollisionGroup, canCollide=d.CanCollide } end
                d.CollisionGroup = "Nothing"
                d.CanCollide     = false
            end
        end
    end))
end
local function setNoclipMode(mode)
    if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
    stopHover(); noclipOff()
    noclipMode  = mode
    state.noclip = mode ~= nil
    if mode then
        startNoclipLoop()
        if mode == "hover" then startHover() end
    end
end
local function forceOff(toggle)
    noclipSuppress = true
    pcall(function()
        if toggle and toggle.Set then toggle:Set(false)
        elseif toggle and toggle.SetValue then toggle:SetValue(false) end
    end)
    task.delay(0.3, function() noclipSuppress = false end)
end
voidToggle = MovementTab:Toggle({ Title="Noclip (fall to Void)", Desc="Xuyên mọi thứ kể cả sàn", Default=false, Callback=function(v)
    if noclipSuppress then return end
    if v then forceOff(hoverToggle); setNoclipMode("void")
    elseif noclipMode == "void" then setNoclipMode(nil) end
end })
hoverToggle = MovementTab:Toggle({ Title="Noclip (no fall)", Desc="Xuyên tường, không rơi. Space=lên, Ctrl=xuống", Default=false, Callback=function(v)
    if noclipSuppress then return end
    if v then forceOff(voidToggle); setNoclipMode("hover")
    elseif noclipMode == "hover" then setNoclipMode(nil) end
end })
MovementTab:Slider({ Title="Hover Speed", Step=5, Value={ Min=10, Max=100, Default=hoverSpeed }, Callback=function(v) hoverSpeed = v end })
MovementTab:Button({ Title="Hover Up +5",   Callback=function() if hoverTargetY then hoverTargetY += 5 end end })
MovementTab:Button({ Title="Hover Down -5", Callback=function() if hoverTargetY then hoverTargetY -= 5 end end })

-- ===== ARREST ENGINE: AUTO ARREST + ARREST AURA + TASER (v3.2) =====
-- Quy tắc bắt, xác nhận từ HandcuffsClient / GunController / ToolProperties.Taser:
--   * Criminals               → bắt thẳng
--   * Inmates + Hostile       → CHỈ bắt được khi character có attribute "Tased" (đây là lý do trước đây không bắt được)
--   * Inmates + Trespassing   → bắt thẳng (khi không Hostile)
--   * Mục tiêu có ForceField  → không bắt được. Tầm với của còng ≈ 7.5 stud
--   * Taser: 1 viên, reload 3.4s (GunRemotes.FuncReload:InvokeServer()), tầm 52 stud
--   * Bắn:   ShootEvent:FireServer({ { headPos, hitPos, hitPart } })
local arrestRemote = Remotes and Remotes:FindFirstChild("ArrestPlayer")
local reloadRemote = GunRemotes and GunRemotes:FindFirstChild("FuncReload")
local ARREST_REACH, TASER_RANGE, TASER_RELOAD = 7, 45, 3.4
local PREFERRED_GUN = "Remington 870"
local arrestCfg = {
    radius=100, cooldown=2.5, criminals=true, trespass=true, hostile=true, tp=true, useTaser=true, auraRange=7,
    taseCriminals=true, taseTrespass=true,
    escalate=false, failsBeforeGun=3, autoFetchGun=true,
}
local arrestBusy, arrestedAt, lastTased = false, {}, {}
local arrestFails = {} -- [player] = { n=số lần dịch chuyển tới mà bắt hụt, char=Character, t=lần cuối }
local taserReadyAt = 0
state.autoArrest, state.arrestAura, state.killLoop = false, false, false
local arrestConn, auraConn
local gunPickup  -- gán sau khi phần PICKUPS được định nghĩa
local killTarget, punchTarget -- target hiện tại của Loop TP + Auto Gun / Loop TP đấm tay (khai báo sớm để Auto Arrest nhường)

-- Blacklist / Whitelist: mode = nil | "black" | "white" (loại trừ nhau)
--   black = ưu tiên bắt những người trong list; white = không bao giờ bắt/bắn những người trong list
local listCfg = { mode = nil, black = {}, white = {}, pick = {} } -- pick = người được chọn cho Loop súng / Loop đấm
local function isListed(set, p)
    return set[p.Name:lower()] == true or set[p.DisplayName:lower()] == true
end
local function isWhitelisted(p) return listCfg.mode == "white" and isListed(listCfg.white, p) end
local function isBlacklisted(p) return listCfg.mode == "black" and isListed(listCfg.black, p) end

local losParams = RaycastParams.new()
losParams.FilterType = Enum.RaycastFilterType.Exclude
local function hasLOS(fromPos, targetChar)
    local hrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    losParams.FilterDescendantsInstances = { LocalPlayer.Character, targetChar }
    return workspace:Raycast(fromPos, hrp.Position - fromPos, losParams) == nil
end
local function findTool(name)
    local c = LocalPlayer.Character
    local t = (c and c:FindFirstChild(name)) or LocalPlayer.Backpack:FindFirstChild(name)
    if t and t:IsA("Tool") then return t end
end
local function equipTool(tool, hum)
    if tool.Parent ~= LocalPlayer.Character then
        hum:EquipTool(tool)
        local t0 = os.clock()
        while tool.Parent ~= LocalPlayer.Character and os.clock() - t0 < 0.6 do task.wait(0.03) end
        task.wait(0.12)
    end
    return tool.Parent == LocalPlayer.Character
end
local function setPos(root, cf)
    root.CFrame = cf
    if hoverTargetY then hoverTargetY = cf.Position.Y end
end

-- ----- Súng trong kho đồ (Remington 870 ưu tiên) -----
-- Format bắn xác nhận từ GunController: ShootEvent:FireServer({ {head, hitPos, hitPart} x ProjectileCount })
local gunPropsCache, gunState = {}, setmetatable({}, { __mode = "k" })
local function gunProps(tool)
    local cached = gunPropsCache[tool.Name]
    if cached then return cached end
    local props
    pcall(function()
        props = require(ReplicatedStorage.SharedModules.ToolProperties[tool.Name])
    end)
    if type(props) ~= "table" then props = { MaxAmmo = 6, FireRate = 0.3, ReloadTime = 3, ProjectileCount = 1 } end
    gunPropsCache[tool.Name] = props
    return props
end
local function fireGun(tool, targetChar)
    local aim = targetChar and (targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart"))
    local myChar = LocalPlayer.Character
    local origin = myChar and (myChar:FindFirstChild("Head") or myChar:FindFirstChild("HumanoidRootPart"))
    if not (shootEvent and aim and origin) or tool.Parent ~= myChar then return false end
    local props = gunProps(tool)
    local st = gunState[tool]
    if not st then st = { ammo = props.MaxAmmo or 1, readyAt = 0 }; gunState[tool] = st end
    local now = os.clock()
    if now < st.readyAt then return false end
    if st.ammo <= 0 then
        if reloadRemote then task.spawn(function() pcall(function() reloadRemote:InvokeServer() end) end) end
        st.ammo = props.MaxAmmo or 1
        st.readyAt = now + (props.ReloadTime or 3) + 0.2
        return false
    end
    local shots = {}
    for i = 1, props.ProjectileCount or 1 do shots[i] = { origin.Position, aim.Position, aim } end
    shootEvent:FireServer(shots)
    st.ammo -= 1
    st.readyAt = now + (props.FireRate or 0.3) + 0.02
    return true
end
local function anyOtherGun()
    local tools = ReplicatedStorage:FindFirstChild("Tools")
    local folder = tools and tools:FindFirstChild("Guns")
    if not folder then return nil end
    for _, g in ipairs(folder:GetChildren()) do
        if g.Name ~= "Taser" and g.Name ~= PREFERRED_GUN then
            local t = findTool(g.Name)
            if t then return t end
        end
    end
end
local lastGunFetch = 0
local FALLBACK_GUNS = { "M4A1", "MP5", "Revolver", "M700" } -- cũng có ở Guard base
-- Dùng cho MỌI team (Guards / Inmates / Criminals): chưa có súng thì đi nhặt ở Guard base.
-- Ưu tiên Remington 870; không nhặt được thì dùng súng khác đang có; chưa có nữa thì nhặt M4A1 / MP5 / Revolver / M700.
local function ensureGun(allowFetch)
    local g = findTool(PREFERRED_GUN)
    if g then return g end
    if allowFetch and gunPickup and os.clock() - lastGunFetch > 12 then
        lastGunFetch = os.clock()
        local ok, msg = gunPickup(PREFERRED_GUN, true)
        log("INFO", "Nhặt " .. PREFERRED_GUN .. " ở Guard base: " .. tostring(ok) .. " - " .. tostring(msg))
        g = findTool(PREFERRED_GUN)
        if g then return g end
        if not anyOtherGun() then
            for _, name in ipairs(FALLBACK_GUNS) do
                local ok2, msg2 = gunPickup(name, true)
                log("INFO", "Nhặt " .. name .. " ở Guard base: " .. tostring(ok2) .. " - " .. tostring(msg2))
                local t = findTool(name)
                if t then return t end
            end
        end
    end
    return anyOtherGun()
end

-- "ready"    = bắt được ngay
-- "needTase" = Hostile Inmate chưa bị Tased, phải bắn Taser trước
local function arrestState(p)
    if p == LocalPlayer or not p.Team then return nil end
    local c = p.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 or c:FindFirstChildOfClass("ForceField") then return nil end
    local t = p.Team.Name
    if t == "Criminals" then return arrestCfg.criminals and "ready" or nil end
    if t == "Inmates" then
        if c:GetAttribute("Hostile") == true then
            if not arrestCfg.hostile then return nil end
            if c:GetAttribute("Tased") then return "ready" end
            return "needTase"
        elseif arrestCfg.trespass and c:GetAttribute("Trespassing") == true then
            return "ready"
        end
    end
    return nil
end

-- Có nên Taser trước khi bắt không (Hostile Inmates luôn phải Taser, còn lại theo toggle)
local function wantsPreTase(p)
    local t = p.Team and p.Team.Name
    if t == "Criminals" then return arrestCfg.taseCriminals end
    if t == "Inmates" then return arrestCfg.taseTrespass end
    return false
end

-- Bắn Taser vào p, đợi server đặt attribute Tased. Trả về true nếu thật sự đã Tased.
local function taseTarget(p, hum)
    local tool = findTool("Taser")
    local c = p.Character
    local aim = c and c:FindFirstChild("HumanoidRootPart")
    local myChar = LocalPlayer.Character
    local origin = myChar and (myChar:FindFirstChild("Head") or myChar:FindFirstChild("HumanoidRootPart"))
    if not (tool and shootEvent and aim and origin) then return false end
    if not equipTool(tool, hum) then return false end
    lastTased[p] = os.clock()
    shootEvent:FireServer({ { origin.Position, aim.Position, aim } })
    taserReadyAt = os.clock() + TASER_RELOAD + 0.3
    if reloadRemote then task.spawn(function() pcall(function() reloadRemote:InvokeServer() end) end) end
    local t0 = os.clock()
    while os.clock() - t0 < 1.2 do
        if c:GetAttribute("Tased") then return true end
        task.wait(0.05)
    end
    return c:GetAttribute("Tased") == true
end

-- ----- Leo thang: đếm số lần dịch chuyển tới mà bắt hụt -----
local function failRec(p)
    local rec = arrestFails[p]
    if rec and (rec.char ~= p.Character or os.clock() - rec.t > 60) then arrestFails[p] = nil; rec = nil end
    return rec
end
local function bumpFail(p)
    local rec = failRec(p)
    if not rec then rec = { n = 0, char = p.Character, t = 0 }; arrestFails[p] = rec end
    rec.n += 1; rec.t = os.clock()
    return rec.n
end
local function shouldKill(p)
    if not arrestCfg.escalate then return false end
    local rec = failRec(p)
    return rec ~= nil and rec.n >= arrestCfg.failsBeforeGun
end

-- opts = { tp=bool, reach=studs, radius=studs }
local function pickTarget(opts)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local now = os.clock()
    local haveTaser = arrestCfg.useTaser and shootEvent ~= nil and now >= taserReadyAt and findTool("Taser") ~= nil
    local best, bestSt, bestD, bestPrio
    for _, p in ipairs(Players:GetPlayers()) do
        local st = (not isWhitelisted(p)) and arrestState(p) or nil
        local hrp = st and p.Character:FindFirstChild("HumanoidRootPart")
        local kill = hrp ~= nil and opts.tp and shouldKill(p)
        if hrp and (not arrestedAt[p] or now - arrestedAt[p] > (kill and 0.3 or arrestCfg.cooldown)) then
            local d = (hrp.Position - root.Position).Magnitude
            local ok
            if kill then
                st, ok = "kill", d <= opts.radius
            else
                local taseOk = false
                if haveTaser and not p.Character:GetAttribute("Tased") and (not lastTased[p] or now - lastTased[p] > 4) then
                    if opts.tp then taseOk = d <= opts.radius
                    else taseOk = d <= TASER_RANGE and hasLOS(root.Position, p.Character) end
                end
                if st == "needTase" then
                    ok = taseOk
                elseif taseOk and wantsPreTase(p) then
                    st, ok = "needTase", true
                else
                    ok = d <= (opts.tp and opts.radius or opts.reach)
                end
            end
            if ok then
                local prio = (st == "kill") and -0.5 or ((st == "ready") and 0 or 1)
                if isBlacklisted(p) then prio = -1 end
                if not best or prio < bestPrio or (prio == bestPrio and d < bestD) then
                    best, bestSt, bestD, bestPrio = p, st, d, prio
                end
            end
        end
    end
    return best, bestSt
end

-- Teleport sát target và xả súng tới khi chết / hết giờ / mất điều kiện
local function killBurst(p, gun, hum, root, seconds)
    if not equipTool(gun, hum) then return end
    local t0 = os.clock()
    while running and os.clock() - t0 < (seconds or 4) do
        local c = p.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local tr = c and c:FindFirstChild("HumanoidRootPart")
        if not h or h.Health <= 0 or not tr or c:FindFirstChildOfClass("ForceField") or not root.Parent or hum.Health <= 0 then break end
        setPos(root, tr.CFrame * CFrame.new(0, 0, 3))
        fireGun(gun, c)
        task.wait(0.05)
    end
end

local function engage(p, st, opts)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (root and hum and p.Character) then return false end
    local home = root.CFrame
    local snapped = false
    local function snap()
        local t = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
        if t and root.Parent then
            setPos(root, t.CFrame * CFrame.new(0, 0, 3)); snapped = true; task.wait(0.12)
        end
    end
    local function goHome()
        if opts.tp and root.Parent and LocalPlayer.Character == char then setPos(root, home) end
    end
    -- bắt hụt sau khi đã dịch chuyển tới target thì tính 1 lần (chỉ khi bật Leo thang)
    local function fail()
        if snapped and opts.tp and arrestCfg.escalate then
            local n = bumpFail(p)
            if n == arrestCfg.failsBeforeGun then
                notify("Leo thang", p.DisplayName .. " bắt hụt " .. n .. " lần, chuyển sang dùng súng")
            end
        end
        goHome()
        return false
    end
    arrestedAt[p] = os.clock()

    if st == "kill" then
        local gun = ensureGun(arrestCfg.autoFetchGun)
        if gun then
            local rec = failRec(p)
            if rec then rec.t = os.clock() end
            killBurst(p, gun, hum, root, 4)
            goHome()
            return true
        end
        log("WARN", "Không có súng để leo thang, quay lại thử bắt " .. p.Name)
        st = arrestState(p) or "ready"
    end

    if st == "needTase" then
        if opts.tp then snap() end
        local hard = p.Character:GetAttribute("Hostile") == true -- Hostile Inmate bắt buộc phải Tased
        if not taseTarget(p, hum) then
            log("WARN", "Taser không làm " .. p.Name .. " bị Tased" .. (hard and "" or " (bắt thẳng)"))
            if hard then return fail() end
        end
    end
    local cuffs = findTool("Handcuffs")
    if not cuffs or not equipTool(cuffs, hum) then goHome() return false end
    if opts.tp then snap() end
    local t = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    if not t or (t.Position - root.Position).Magnitude > opts.reach + 0.5 then return fail() end
    if p.Character:FindFirstChildOfClass("ForceField") then goHome() return false end
    local ok, res = pcall(function() return arrestRemote:InvokeServer(p, 1) end)
    task.wait(0.1)
    if ok and res then
        arrestFails[p] = nil
        goHome()
        notify("✓ Arrest", p.DisplayName .. " (" .. (p.Team and p.Team.Name or "?") .. ")")
        return true
    end
    return fail()
end

local function startArrestLoop(interval, optsFn)
    local last = 0
    return track(RunService.Heartbeat:Connect(function()
        if not running or arrestBusy or os.clock() - last < interval then return end
        last = os.clock()
        if (state.killLoop and killTarget) or (state.punchLoop and punchTarget) then return end -- Loop TP đang có target thì Arrest nhường
        if not (LocalPlayer.Team and LocalPlayer.Team.Name == "Guards") then return end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 or not findTool("Handcuffs") then return end
        local opts = optsFn()
        local p, st = pickTarget(opts)
        if not p then return end
        arrestBusy = true
        task.spawn(function()
            local ok, err = pcall(engage, p, st, opts)
            if not ok then log("ERROR", "arrest: " .. tostring(err)) end
            arrestBusy = false
        end)
    end))
end

-- ===== LOOP TELEPORT + AUTO GUN (v3.4) =====
-- Bám theo target (teleport liên tục) và bắn bằng súng trong kho đồ (Remington 870 ưu tiên, chưa có thì nhặt ở Guard base)
local killCfg = { onlyChosen=false, autoTeam=true, tp=true, shoot=true, trespass=true, hostile=true, criminals=true, guards=false, range=50, offset=4 }
local killToken = 0
-- Nhóm mục tiêu: autoTeam bật thì chọn theo team của mình
--   Guards            → Criminals / Hostile Inmates / Trespassing Inmates
--   Inmates, Criminals → Guards (dịch chuyển tới Guard để bắn)
-- autoTeam tắt thì dùng các toggle thủ công (bắn Criminals / Hostile / Trespassing / Guards tuỳ chọn)
local function killGroups()
    if not killCfg.autoTeam then return killCfg end
    local t = LocalPlayer.Team and LocalPlayer.Team.Name
    if t == "Inmates" or t == "Criminals" then
        return { guards = true, criminals = false, hostile = false, trespass = false }
    elseif t == "Guards" then
        return { guards = false, criminals = true, hostile = true, trespass = true }
    end
    return killCfg
end
local function killEligible(p, g)
    if p == LocalPlayer or not p.Team or isWhitelisted(p) then return false end
    g = g or killGroups()
    local c = p.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    if not h or h.Health <= 0 or not hrp or c:FindFirstChildOfClass("ForceField") then return false end
    if killCfg.onlyChosen then return isListed(listCfg.pick, p) end -- chỉ người đã chọn, bỏ qua nhóm
    local t = p.Team.Name
    if t == "Criminals" then return g.criminals end
    if t == "Guards" then return g.guards end
    if t == "Inmates" then
        if c:GetAttribute("Hostile") == true then return g.hostile end
        if c:GetAttribute("Trespassing") == true then return g.trespass end
    end
    return false
end
local function pickKillTarget()
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local best, bestD, bestPrio
    local groups = killGroups()
    for _, p in ipairs(Players:GetPlayers()) do
        if killEligible(p, groups) then
            local d = (p.Character.HumanoidRootPart.Position - root.Position).Magnitude
            if killCfg.tp or d <= killCfg.range then
                local prio = isBlacklisted(p) and 0 or 1
                if not best or prio < bestPrio or (prio == bestPrio and d < bestD) then best, bestD, bestPrio = p, d, prio end
            end
        end
    end
    return best
end
local function startKillLoop(token)
    task.spawn(function()
        local lastPick = 0
        while running and killToken == token do
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local yieldPunch = state.punchLoop and punchTarget ~= nil -- Loop đấm tay được ưu tiên
            if yieldPunch then killTarget = nil end
            if root and hum and hum.Health > 0 and not arrestBusy and not yieldPunch then
                if not killTarget or not killEligible(killTarget) or os.clock() - lastPick > 1.5 then
                    killTarget = pickKillTarget(); lastPick = os.clock()
                end
                local p = killTarget
                local tr = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if p and tr then
                    if killCfg.tp then
                        setPos(root, tr.CFrame * CFrame.new(0, 0, killCfg.offset))
                        root.AssemblyLinearVelocity = Vector3.zero
                    end
                    if killCfg.shoot then
                        local gun = ensureGun(arrestCfg.autoFetchGun) -- có thể yield nếu phải đi nhặt súng
                        if gun and killToken == token and equipTool(gun, hum) then
                            local trNow = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                            if trNow and (killCfg.tp or (trNow.Position - root.Position).Magnitude <= killCfg.range) then
                                fireGun(gun, p.Character)
                            end
                        end
                    end
                end
            end
            task.wait(0.03)
        end
        if killToken == token then killTarget = nil end
    end)
end

-- ===== AUTO PUNCH + LOOP TELEPORT PUNCH (v3.6) =====
-- Đấm bằng cơ chế THẬT của game thay vì gọi thẳng remote như Kill Aura:
--   PunchButton.MouseButton1Down → fight() → animation fight_left/right → marker "CheckHit"
--   → raycast dọc cánh tay (~3 stud) → game tự gửi meleeEvent:FireServer(player, 1, 1)
-- Vì hit được tính bằng raycast từ cánh tay nên phải đứng sát (≈2 stud) và quay mặt về target. Cooldown của game ≈ 0.6s.
do
    local punchCfg = { onlyChosen = true, auraRange = 4, offset = 2 }
    local loopToken, auraToken = 0, 0
    local lastPunchAt = 0
    state.punchLoop, state.autoPunch = false, false

    local function getPunchButton()
        local gui = LocalPlayer:FindFirstChild("PlayerGui")
        local home = gui and gui:FindFirstChild("Home")
        local hud = home and home:FindFirstChild("hud")
        local br = hud and hud:FindFirstChild("BottomRightFrame")
        local mf = br and br:FindFirstChild("MobileFrame")
        return mf and mf:FindFirstChild("PunchButton")
    end
    local function punchOnce()
        if os.clock() - lastPunchAt < 0.62 then return false end
        local btn = getPunchButton()
        local fired = false
        if btn and firesignal then fired = pcall(firesignal, btn.MouseButton1Down) end
        if not fired then -- dự phòng: giả lập phím F (phím đấm của game)
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                task.wait(0.03)
                vim:SendKeyEvent(false, Enum.KeyCode.F, false, game)
            end)
        end
        lastPunchAt = os.clock()
        return true
    end
    local function punchEligible(p)
        if p == LocalPlayer or not p.Team or isWhitelisted(p) then return false end
        local c = p.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not h or h.Health <= 0 or not hrp or c:FindFirstChildOfClass("ForceField") then return false end
        if punchCfg.onlyChosen then return isListed(listCfg.pick, p) end
        -- game chặn Guard đấm Guard
        if LocalPlayer.Team and LocalPlayer.Team.Name == "Guards" and p.Team.Name == "Guards" then return false end
        return true
    end
    local function standNear(root, tr, dist)
        local pos = (tr.CFrame * CFrame.new(0, 0, dist)).Position
        setPos(root, CFrame.lookAt(pos, Vector3.new(tr.Position.X, pos.Y, tr.Position.Z)))
        root.AssemblyLinearVelocity = Vector3.zero
    end
    local function pickPunchTarget()
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local best, bestD, bestPrio
        for _, p in ipairs(Players:GetPlayers()) do
            if punchEligible(p) then
                local d = (p.Character.HumanoidRootPart.Position - root.Position).Magnitude
                local prio = isBlacklisted(p) and 0 or 1
                if not best or prio < bestPrio or (prio == bestPrio and d < bestD) then best, bestD, bestPrio = p, d, prio end
            end
        end
        return best
    end
    local function startPunchLoop(token)
        task.spawn(function()
            local lastPick = 0
            while running and loopToken == token do
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 and not arrestBusy then
                    if not punchTarget or not punchEligible(punchTarget) or os.clock() - lastPick > 1 then
                        punchTarget = pickPunchTarget(); lastPick = os.clock()
                    end
                    local tr = punchTarget and punchTarget.Character and punchTarget.Character:FindFirstChild("HumanoidRootPart")
                    if tr then
                        standNear(root, tr, punchCfg.offset)
                        punchOnce()
                    end
                end
                task.wait(0.03)
            end
            if loopToken == token then punchTarget = nil end
        end)
    end
    local function startPunchAura(token)
        task.spawn(function()
            while running and auraToken == token do
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 and not (state.punchLoop and punchTarget) then
                    local best, bestD
                    for _, p in ipairs(Players:GetPlayers()) do
                        if punchEligible(p) then
                            local d = (p.Character.HumanoidRootPart.Position - root.Position).Magnitude
                            if d <= punchCfg.auraRange and (not bestD or d < bestD) then best, bestD = p, d end
                        end
                    end
                    if best then
                        local tp = best.Character.HumanoidRootPart.Position
                        root.CFrame = CFrame.lookAt(root.Position, Vector3.new(tp.X, root.Position.Y, tp.Z))
                        punchOnce()
                    end
                end
                task.wait(0.05)
            end
        end)
    end
    API.stopPunch = function() loopToken += 1; auraToken += 1; punchTarget = nil end

    local function warnEmpty()
        if punchCfg.onlyChosen and next(listCfg.pick) == nil then
            notify("Đấm tay", "Danh sách chọn đang trống. Thêm người ở tab Lists, hoặc tắt \"chỉ người trong danh sách chọn\"")
        end
    end
    divider(CombatTab)
    CombatTab:Paragraph({ Title="Đấm tay thật (melee)", Desc="Dùng chính cơ chế đấm của game (nút Punch → animation → game tự gửi meleeEvent) thay vì gọi thẳng remote như Kill Aura. Phải đứng sát (≈2–3 stud). Mặc định chỉ đấm người trong danh sách chọn (tab Lists)." })
    CombatTab:Toggle({ Title="Auto Punch (đấm tay, không teleport)", Desc="Tự quay mặt và đấm người hợp lệ đang trong tầm", Default=false, Callback=function(v)
        state.autoPunch = v
        auraToken += 1
        if not v then return end
        warnEmpty()
        startPunchAura(auraToken)
    end })
    CombatTab:Slider({ Title="Auto Punch: tầm (stud)", Step=0.5, Value={ Min=2, Max=8, Default=punchCfg.auraRange }, Callback=function(v) punchCfg.auraRange = v end })
    CombatTab:Toggle({ Title="Loop Teleport + Đấm tay", Desc="Bám sát target (teleport liên tục), quay mặt và đấm tay. Có target thì Arrest / Loop súng tạm nhường", Default=false, Callback=function(v)
        state.punchLoop = v
        loopToken += 1
        punchTarget = nil
        if not v then return end
        warnEmpty()
        startPunchLoop(loopToken)
    end })
    CombatTab:Slider({ Title="Loop đấm: khoảng cách đứng (stud)", Step=0.5, Value={ Min=1, Max=4, Default=punchCfg.offset }, Callback=function(v) punchCfg.offset = v end })
    CombatTab:Toggle({ Title="Đấm: chỉ người trong danh sách chọn", Desc="Bật = chỉ đấm người đã thêm ở tab Lists → Mục tiêu chọn. Tắt = đấm bất kỳ ai (trừ Whitelist; Guard không đấm Guard)", Default=true, Callback=function(v) punchCfg.onlyChosen = v end })
end

-- ===== BLACKLIST / WHITELIST UI (v3.4) =====
do
    local suppress = false
    local blToggle, wlToggle
    local function setToggle(t, v)
        suppress = true
        pcall(function()
            if t and t.Set then t:Set(v) elseif t and t.SetValue then t:SetValue(v) end
        end)
        task.delay(0.3, function() suppress = false end)
    end
    local function resolveKey(q)
        q = (q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
        if q == "" then return nil end
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Name:lower() == q or p.DisplayName:lower() == q then return p.Name:lower() end
        end
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Name:lower():sub(1, #q) == q or p.DisplayName:lower():sub(1, #q) == q then return p.Name:lower() end
        end
        return q -- không có trong server: lưu theo đúng tên đã gõ (khớp Name hoặc DisplayName)
    end
    local function sortedKeys(set)
        local t = {}
        for k in pairs(set) do t[#t+1] = k end
        table.sort(t)
        return t
    end
    ListTab:Paragraph({ Title="Cách dùng", Desc="Blacklist = ưu tiên bắt những người trong list trước (vẫn phải là mục tiêu hợp lệ). Whitelist = không bao giờ bắt/bắn những người trong list. Hai chế độ loại trừ nhau, bật cái này thì cái kia tự tắt. Tắt cả hai = không dùng list. Áp dụng cho Auto Arrest, Arrest Aura, leo thang dùng súng và Loop TP + Auto Gun." })
    blToggle = ListTab:Toggle({ Title="Dùng Blacklist (ưu tiên bắt)", Default=false, Callback=function(v)
        if suppress then return end
        if v then listCfg.mode = "black"; setToggle(wlToggle, false)
        elseif listCfg.mode == "black" then listCfg.mode = nil end
    end })
    wlToggle = ListTab:Toggle({ Title="Dùng Whitelist (không bắt)", Default=false, Callback=function(v)
        if suppress then return end
        if v then listCfg.mode = "white"; setToggle(blToggle, false)
        elseif listCfg.mode == "white" then listCfg.mode = nil end
    end })
    local function section(title, key)
        local para = ListTab:Paragraph({ Title = title, Desc = "(trống)" })
        local function render()
            local keys = sortedKeys(listCfg[key])
            safe("list render", function() para:SetDesc(#keys > 0 and table.concat(keys, ", ") or "(trống)") end)
        end
        ListTab:Input({ Title = "Thêm vào " .. title, Desc = "Gõ tên hoặc DisplayName (có thể gõ một phần nếu người đó đang trong server) rồi Enter", Placeholder = "vd: tennguoichoi", Value = "", Callback = function(text)
            local k = resolveKey(text)
            if not k then return end
            listCfg[key][k] = true
            render()
            notify(title, "Đã thêm " .. k)
        end })
        ListTab:Input({ Title = "Xoá khỏi " .. title, Desc = "Gõ tên cần xoá rồi Enter", Placeholder = "vd: tennguoichoi", Value = "", Callback = function(text)
            local k = resolveKey(text)
            if k and listCfg[key][k] then
                listCfg[key][k] = nil
                notify(title, "Đã xoá " .. k)
            elseif k then
                notify(title, k .. " không có trong list")
            end
            render()
        end })
        ListTab:Button({ Title = "Xoá hết " .. title, Callback = function() listCfg[key] = {}; render() end })
        if key == "pick" then
            ListTab:Button({ Title = "Thêm người đang chọn ở tab Players", Callback = function()
                local sp = API.getSelectedPlayer and API.getSelectedPlayer()
                if not sp then notify(title, "Chưa chọn người nào ở tab Players") return end
                listCfg.pick[sp.Name:lower()] = true
                render()
                notify(title, "Đã thêm " .. sp.Name)
            end })
        end
    end
    section("Blacklist", "black")
    section("Whitelist", "white")
    section("Mục tiêu chọn", "pick")
end

divider(CombatTab)
CombatTab:Paragraph({ Title="Arrest (Guards)", Desc="Cần Handcuffs. Hostile Inmates sẽ được bắn Taser trước (cần có Taser trong Backpack), đợi server xác nhận Tased rồi mới bắt." })
CombatTab:Toggle({ Title="Auto Arrest (Guards)", Desc="Tự tìm target trong phạm vi, teleport tới, Taser (nếu là Hostile Inmate) rồi bắt, sau đó về chỗ cũ", Default=false, Callback=function(v)
    state.autoArrest = v
    if arrestConn then arrestConn:Disconnect(); arrestConn = nil end
    if not v then return end
    if not arrestRemote then notify("Auto Arrest", "Không thấy ArrestPlayer") return end
    arrestConn = startArrestLoop(0.4, function()
        return { tp = arrestCfg.tp, reach = ARREST_REACH, radius = arrestCfg.radius }
    end)
end })
CombatTab:Toggle({ Title="Arrest Aura (Guards)", Desc="Tự bắt mọi target hợp lệ trong tầm còng, KHÔNG teleport. Hostile Inmates trong 45 stud (có line-of-sight) sẽ được Taser", Default=false, Callback=function(v)
    state.arrestAura = v
    if auraConn then auraConn:Disconnect(); auraConn = nil end
    if not v then return end
    if not arrestRemote then notify("Arrest Aura", "Không thấy ArrestPlayer") return end
    auraConn = startArrestLoop(0.15, function()
        return { tp = false, reach = arrestCfg.auraRange, radius = arrestCfg.auraRange }
    end)
end })
CombatTab:Slider({ Title="Arrest Aura: tầm bắt (stud)", Desc="Tầm còng gốc ≈ 7.5, đặt cao hơn có thể bị server từ chối", Step=1, Value={ Min=3, Max=12, Default=arrestCfg.auraRange }, Callback=function(v) arrestCfg.auraRange = v end })
CombatTab:Slider({ Title="Auto Arrest: phạm vi quét (stud)", Step=5, Value={ Min=5, Max=500, Default=arrestCfg.radius }, Callback=function(v) arrestCfg.radius = v end })
CombatTab:Toggle({ Title="Dùng Taser cho Hostile Inmates", Desc="Tắt = bỏ qua Hostile Inmates chưa bị Tased (vì không bắt được)", Default=true, Callback=function(v) arrestCfg.useTaser = v end })
CombatTab:Toggle({ Title="Taser Criminals trước khi bắt", Desc="Bật = bắn Taser rồi mới bắt. Taser đang reload / bắn không trúng thì bắt thẳng", Default=true, Callback=function(v) arrestCfg.taseCriminals = v end })
CombatTab:Toggle({ Title="Taser Trespassing Inmates trước khi bắt", Desc="Giống trên, áp dụng cho Inmates đang Trespassing", Default=true, Callback=function(v) arrestCfg.taseTrespass = v end })
CombatTab:Toggle({ Title="Bắt Criminals", Default=true, Callback=function(v) arrestCfg.criminals = v end })
CombatTab:Toggle({ Title="Bắt Trespassing Inmates", Default=true, Callback=function(v) arrestCfg.trespass = v end })
CombatTab:Toggle({ Title="Bắt Hostile Inmates", Default=true, Callback=function(v) arrestCfg.hostile = v end })
CombatTab:Toggle({ Title="Teleport tới target để bắt (Auto Arrest)", Desc="Tắt = chỉ bắt khi target đã ở gần bạn", Default=true, Callback=function(v) arrestCfg.tp = v end })
divider(CombatTab)
CombatTab:Paragraph({ Title="Leo thang bằng súng", Desc="Nếu Auto Arrest đã dịch chuyển tới một người quá N lần mà vẫn bắt hụt (vd: bật walkspeed để né), script sẽ lấy súng trong kho đồ (ưu tiên Remington 870, chưa có thì tự đi nhặt ở Guard base) và bắn người đó. Chỉ áp dụng cho Auto Arrest (có teleport)." })
CombatTab:Toggle({ Title="Leo thang: dùng súng nếu bắt hụt", Default=false, Callback=function(v)
    arrestCfg.escalate = v
    if not v then arrestFails = {} end
end })
CombatTab:Slider({ Title="Số lần dịch chuyển hụt trước khi dùng súng", Step=1, Value={ Min=1, Max=10, Default=arrestCfg.failsBeforeGun }, Callback=function(v) arrestCfg.failsBeforeGun = v end })
CombatTab:Toggle({ Title="Tự nhặt Remington 870 ở Guard base", Desc="Tắt = chỉ dùng súng đang có trong kho đồ", Default=true, Callback=function(v) arrestCfg.autoFetchGun = v end })

divider(CombatTab)
CombatTab:Paragraph({ Title="Loop Teleport + Auto Gun", Desc="Bám theo target (teleport liên tục) và tự bắn bằng súng trong kho đồ. Target gần nhất trong các nhóm đã chọn; Whitelist bị bỏ qua, Blacklist được ưu tiên. Khi đang có target, Auto Arrest / Arrest Aura tạm nhường." })
CombatTab:Toggle({ Title="Loop Teleport + Auto Gun", Default=false, Callback=function(v)
    state.killLoop = v
    killToken += 1
    killTarget = nil
    if not v then return end
    if not shootEvent then notify("Auto Gun", "ShootEvent không tìm thấy") end
    startKillLoop(killToken)
end })
CombatTab:Toggle({ Title="Loop: tự chọn mục tiêu theo team của tôi", Desc="Bật: Guards → bắn Criminals / Hostile / Trespassing Inmates; Inmates hoặc Criminals → dịch chuyển tới Guards để bắn. Tắt: tự chọn nhóm bằng các toggle bên dưới (dùng được cho mọi team)", Default=true, Callback=function(v) killCfg.autoTeam = v end })
CombatTab:Toggle({ Title="Loop: teleport bám theo target", Desc="Tắt = đứng yên, chỉ bắn target trong tầm", Default=true, Callback=function(v) killCfg.tp = v end })
CombatTab:Toggle({ Title="Loop: tự bắn bằng súng", Desc="Tắt = chỉ teleport bám theo", Default=true, Callback=function(v) killCfg.shoot = v end })
CombatTab:Toggle({ Title="Loop: nhắm Trespassing Inmates", Desc="Chỉ có tác dụng khi tắt chế độ tự chọn theo team", Default=true, Callback=function(v) killCfg.trespass = v end })
CombatTab:Toggle({ Title="Loop: nhắm Hostile Inmates", Desc="Chỉ có tác dụng khi tắt chế độ tự chọn theo team", Default=true, Callback=function(v) killCfg.hostile = v end })
CombatTab:Toggle({ Title="Loop: nhắm Criminals", Desc="Chỉ có tác dụng khi tắt chế độ tự chọn theo team", Default=true, Callback=function(v) killCfg.criminals = v end })
CombatTab:Toggle({ Title="Loop: nhắm Guards", Desc="Chỉ có tác dụng khi tắt chế độ tự chọn theo team. Nếu bạn là Guard thì đây là bắn đồng đội", Default=false, Callback=function(v) killCfg.guards = v end })
CombatTab:Slider({ Title="Loop: tầm bắn khi không teleport (stud)", Step=5, Value={ Min=10, Max=300, Default=killCfg.range }, Callback=function(v) killCfg.range = v end })
CombatTab:Toggle({ Title="Loop: chỉ nhắm người trong danh sách chọn", Desc="Bật = chỉ bắn người đã thêm ở tab Lists → Mục tiêu chọn (bỏ qua nhóm Criminals / Hostile / Guards...). Whitelist vẫn được tôn trọng", Default=false, Callback=function(v) killCfg.onlyChosen = v end })

-- ===== CAR TAB (Car Fly bằng dịch chuyển + noclip) =====
do
    local carCfg = { speed = 80, targetY = 116, flyNoclip = true }

    local function currentSeat()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart
        if seat and seat:IsA("VehicleSeat") then return seat end
    end
    local function carModel(seat)
        local m = seat
        while m.Parent and m.Parent ~= workspace and m.Parent.Name ~= "CarContainer" do m = m.Parent end
        return m
    end

    local savedCollide = {}
    local function disableCollisions(model)
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                if savedCollide[d] == nil then savedCollide[d] = d.CanCollide end
                d.CanCollide = false
            end
        end
    end
    local function restoreCollisions()
        for part, can in pairs(savedCollide) do
            if part.Parent then part.CanCollide = can end
        end
        savedCollide = {}
    end

    -- vô hiệu BodyGyro/BodyVelocity của game khi bay (tránh giằng co gây xoay loạn)
    local savedMovers, moverModel = {}, nil
    local function freezeGameMovers(model)
        if moverModel == model then return end
        moverModel = model
        savedMovers = {}
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BodyGyro") then
                savedMovers[#savedMovers+1] = { d, "MaxTorque", d.MaxTorque }
                d.MaxTorque = Vector3.zero
            elseif d:IsA("BodyVelocity") then
                savedMovers[#savedMovers+1] = { d, "MaxForce", d.MaxForce }
                d.MaxForce = Vector3.zero
            end
        end
    end
    local function restoreGameMovers()
        for _, sv in ipairs(savedMovers) do
            if sv[1].Parent then pcall(function() sv[1][sv[2]] = sv[3] end) end
        end
        savedMovers, moverModel = {}, nil
    end

    local flyConn, rootsCache, rootsModel = nil, {}, nil
    local function stopCarFly()
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        restoreGameMovers()
        restoreCollisions()
        rootsCache, rootsModel = {}, nil
    end
    API.stopCarFly = stopCarFly

    local function moveCar(model, center, newCenter, yawStep)
        -- pivot của model Squad nằm rất xa xe, nên xoay quanh tâm xe rồi áp lên pivot
        local delta = CFrame.new(newCenter) * CFrame.Angles(0, yawStep, 0) * CFrame.new(-center)
        model:PivotTo(delta * model:GetPivot())
    end

    CarTab:Paragraph({ Title="Car Fly", Desc="Ngồi ghế lái rồi bật. Ga tiến + nhìn lên = xe lên, buông ga = lơ lửng. PC: Space lên, Ctrl xuống. Bay bằng dịch chuyển nên không bị tường chặn." })
    CarTab:Toggle({ Title="Car Fly", Default=false, Callback=function(v)
        state.carFly = v
        stopCarFly()
        if not v then return end
        flyConn = track(RunService.Heartbeat:Connect(function(dt)
            local seat = currentSeat()
            if not seat then return end
            local model = carModel(seat)
            freezeGameMovers(model)
            if carCfg.flyNoclip then disableCollisions(model) end

            local cam = workspace.CurrentCamera
            local dir = cam.CFrame.LookVector * seat.ThrottleFloat + cam.CFrame.RightVector * seat.SteerFloat
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            if dir.Magnitude > 1 then dir = dir.Unit end

            local center = seat.Position
            local newCenter = center + dir * carCfg.speed * dt

            local fwd = Vector3.new(seat.CFrame.LookVector.X, 0, seat.CFrame.LookVector.Z)
            local des = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
            local yaw = 0
            if fwd.Magnitude > 0.01 and des.Magnitude > 0.01 then
                fwd, des = fwd.Unit, des.Unit
                local ang = math.atan2(fwd:Cross(des).Y, fwd:Dot(des))
                yaw = ang * math.min(1, 8 * dt)
            end
            moveCar(model, center, newCenter, yaw)

            if rootsModel ~= model then
                rootsModel, rootsCache = model, {}
                local seen = {}
                for _, d in ipairs(model:GetDescendants()) do
                    if d:IsA("BasePart") then
                        local r = d.AssemblyRootPart
                        if r and not seen[r] then seen[r] = true; rootsCache[#rootsCache+1] = r end
                    end
                end
            end
            for _, r in ipairs(rootsCache) do
                if r.Parent then
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                end
            end
        end))
    end })
    CarTab:Slider({ Title="Tốc độ bay", Step=10, Value={ Min=20, Max=300, Default=carCfg.speed }, Callback=function(v) carCfg.speed = v end })
    CarTab:Toggle({ Title="Fly xuyên tường (tắt va chạm xe)", Default=true, Callback=function(v) carCfg.flyNoclip = v end })

    local function shiftCarY(deltaY, absoluteY)
        local seat = currentSeat()
        if not seat then notify("Car", "Bạn chưa ngồi ghế lái") return false end
        local model = carModel(seat)
        local dy = absoluteY and (absoluteY - seat.Position.Y) or deltaY
        model:PivotTo(CFrame.new(0, dy, 0) * model:GetPivot())
        return true
    end
    CarTab:Slider({ Title="Độ cao teleport (Y)", Step=1, Value={ Min=60, Max=300, Default=carCfg.targetY }, Callback=function(v) carCfg.targetY = v end })
    CarTab:Button({ Title="Teleport xe tới Y đã chọn (mặc định 116)", Callback=function()
        if shiftCarY(nil, carCfg.targetY) then notify("Car", "Đã đưa xe lên Y = " .. carCfg.targetY) end
    end })
    CarTab:Button({ Title="Nâng xe lên +15", Callback=function() shiftCarY(15) end })
    CarTab:Button({ Title="Hạ xe xuống -15", Callback=function() shiftCarY(-15) end })
end

-- ===== v3.1: PLAYERS (teleport dropdown + spectate) + ANTI-ARREST =====
do
    -- ----- Danh sách người chơi -----
    local selected, byLabel, labels = nil, {}, {}
    local dropdown
    local function labelOf(p)
        return string.format("%s [%s]", p.Name, p.Team and p.Team.Name or "?")
    end
    local function rebuild()
        byLabel, labels = {}, {}
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then list[#list+1] = p end
        end
        table.sort(list, function(a, b) return a.Name:lower() < b.Name:lower() end)
        for _, p in ipairs(list) do
            local l = labelOf(p)
            byLabel[l] = p
            labels[#labels+1] = l
        end
        if selected and not selected.Parent then selected = nil end
    end
    rebuild()
    dropdown = PlayersTab:Dropdown({ Title="Người chơi", Values=labels, Value=labels[1], Callback=function(v)
        local name = type(v) == "table" and v[1] or v
        selected = byLabel[name]
    end })
    selected = labels[1] and byLabel[labels[1]] or nil

    local function refresh()
        local prev = selected
        rebuild()
        pcall(function() dropdown:Refresh(labels) end)
        local keep
        if prev then
            for l, p in pairs(byLabel) do if p == prev then keep = l end end
        end
        if keep then
            selected = prev
            pcall(function() dropdown:Select(keep) end)
        else
            selected = nil
        end
    end
    local pending = false
    local function scheduleRefresh()
        if pending then return end
        pending = true
        task.delay(0.6, function() pending = false; refresh() end)
    end
    track(Players.PlayerAdded:Connect(scheduleRefresh))
    track(Players.PlayerRemoving:Connect(scheduleRefresh))

    PlayersTab:Button({ Title="Làm mới danh sách", Callback=refresh })

    local function step(dir)
        if #labels == 0 then return end
        local idx = 0
        if selected then
            for i, l in ipairs(labels) do if byLabel[l] == selected then idx = i end end
        end
        if idx == 0 then idx = (dir > 0) and 0 or 1 end
        idx = ((idx - 1 + dir) % #labels) + 1
        selected = byLabel[labels[idx]]
        pcall(function() dropdown:Select(labels[idx]) end)
    end
    PlayersTab:Button({ Title="◀ Người trước", Callback=function() step(-1) end })
    PlayersTab:Button({ Title="Người kế tiếp ▶", Callback=function() step(1) end })

    -- ----- Nhập tên để chọn / teleport -----
    local typedName = ""
    local nameInput
    local function findPlayerByName(q)
        q = (q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
        if q == "" then return nil end
        local best, bestRank
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local n, d = p.Name:lower(), p.DisplayName:lower()
                local rank
                if n == q or d == q then rank = 1
                elseif n:sub(1, #q) == q or d:sub(1, #q) == q then rank = 2
                elseif n:find(q, 1, true) or d:find(q, 1, true) then rank = 3 end
                if rank and (not bestRank or rank < bestRank) then best, bestRank = p, rank end
            end
        end
        return best
    end
    local function selectPlayer(p)
        selected = p
        for l, pl in pairs(byLabel) do
            if pl == p then pcall(function() dropdown:Select(l) end) break end
        end
    end
    nameInput = PlayersTab:Input({ Title="Nhập tên người chơi", Desc="Gõ tên hoặc một phần tên (Name/DisplayName) rồi Enter. Người đó sẽ được chọn cho Teleport / Spectate", Placeholder="vd: nimanagua", Value="", Callback=function(text)
        typedName = text or ""
        if typedName == "" then return end
        local p = findPlayerByName(typedName)
        if p then
            selectPlayer(p)
            notify("Đã chọn", p.Name .. " (" .. p.DisplayName .. ")")
        else
            notify("Không tìm thấy", "Không có người chơi khớp \"" .. typedName .. "\"")
        end
    end })
    local function teleportToTyped()
        local q = typedName
        if (q == nil or q == "") and nameInput and nameInput.Value then q = nameInput.Value end
        local p = findPlayerByName(q)
        if not p then notify("Teleport", "Không tìm thấy người chơi \"" .. tostring(q) .. "\"") return end
        local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then notify("Teleport", p.Name .. " chưa có nhân vật") return end
        selectPlayer(p)
        teleportTo(hrp.Position + Vector3.new(0, 0, 3))
    end
    PlayersTab:Button({ Title="Teleport tới tên đã nhập", Callback=teleportToTyped })

    -- ----- Teleport tới người đã chọn -----
    PlayersTab:Button({ Title="Teleport tới người đã chọn", Callback=function()
        local p = selected
        local hrp = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then notify("Teleport", "Chưa chọn người chơi hoặc họ chưa có nhân vật") return end
        teleportTo(hrp.Position + Vector3.new(0, 0, 3))
    end })

    API.getSelectedPlayer = function() return selected end

    -- ----- Loop teleport tới người đã chọn -----
    local loopTpConn
    local loopTpOffset = 3
    PlayersTab:Toggle({ Title="Loop teleport tới người đã chọn", Desc="Teleport liên tục tới người đang chọn (dropdown hoặc ô nhập tên), đổi người chọn thì tự bám theo người mới", Default=false, Callback=function(v)
        state.loopTp = v
        if loopTpConn then loopTpConn:Disconnect(); loopTpConn = nil end
        if not v then return end
        if not selected then notify("Loop teleport", "Chưa chọn người chơi, hãy chọn một người") end
        loopTpConn = track(RunService.Heartbeat:Connect(function()
            local p = selected
            local hrp = p and p.Parent and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp or not root then return end
            root.CFrame = hrp.CFrame * CFrame.new(0, 0, loopTpOffset)
            root.AssemblyLinearVelocity = Vector3.zero
            if hoverTargetY then hoverTargetY = root.Position.Y end
        end))
    end })
    PlayersTab:Slider({ Title="Loop teleport: khoảng cách (stud)", Step=1, Value={ Min=0, Max=30, Default=loopTpOffset }, Callback=function(v) loopTpOffset = v end })

    -- ----- Spectate -----
    local specConn
    local function stopSpectate()
        if specConn then specConn:Disconnect(); specConn = nil end
        local cam = workspace.CurrentCamera
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if cam and hum then cam.CameraSubject = hum end
    end
    PlayersTab:Toggle({ Title="Spectate người đã chọn", Desc="Xem camera của người chơi đã chọn; tắt để quay về nhân vật của bạn", Default=false, Callback=function(v)
        state.spectate = v
        stopSpectate()
        if not v then return end
        if not selected then notify("Spectate", "Hãy chọn người chơi trước") return end
        specConn = track(RunService.RenderStepped:Connect(function()
            local p = selected
            if not p or not p.Parent then stopSpectate() return end
            local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            local cam = workspace.CurrentCamera
            if hum and cam and cam.CameraSubject ~= hum then cam.CameraSubject = hum end
        end))
    end })

    -- ----- Anti-Arrest -----
    local aaCfg = { radius = 25, cooldown = 3, dest = "Roof (Cellblock)", restore = true }
    local aaConn, lastFlee = nil, 0
    state.antiArrest = false
    local destNames = {}
    for _, loc in ipairs(TELEPORT_LOCATIONS) do destNames[#destNames+1] = loc.name end
    local function destPos()
        for _, loc in ipairs(TELEPORT_LOCATIONS) do
            if loc.name == aaCfg.dest then return loc.pos end
        end
    end
    local function cuffsOut(p)
        local t = p.Character and p.Character:FindFirstChild("Handcuffs")
        return t ~= nil and t:IsA("Tool")
    end
    -- chỉ né khi mình thực sự có thể bị bắt (Criminals / Hostile / Trespassing)
    local function atRisk()
        local c = LocalPlayer.Character
        if not c then return false end
        local t = LocalPlayer.Team and LocalPlayer.Team.Name
        return t == "Criminals" or c:GetAttribute("Hostile") == true or c:GetAttribute("Trespassing") == true
    end
    CombatTab:Toggle({ Title="Anti-Arrest (né Guards cầm Handcuffs)", Desc="Khi bạn có thể bị bắt và một Guard đang cầm Handcuffs ở gần, tự teleport tới điểm né", Default=false, Callback=function(v)
        state.antiArrest = v
        if aaConn then aaConn:Disconnect(); aaConn = nil end
        if not v then return end
        local last = 0
        aaConn = track(RunService.Heartbeat:Connect(function()
            if os.clock() - last < 0.1 then return end
            last = os.clock()
            if os.clock() - lastFlee < aaCfg.cooldown then return end
            if (LocalPlayer.Team and LocalPlayer.Team.Name) == "Guards" or not atRisk() then return end
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Team and p.Team.Name == "Guards" and cuffsOut(p) then
                    local ghrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local ghum = p.Character:FindFirstChildOfClass("Humanoid")
                    if ghrp and ghum and ghum.Health > 0 and (ghrp.Position - hrp.Position).Magnitude <= aaCfg.radius then
                        local pos = destPos()
                        if pos then
                            lastFlee = os.clock()
                            hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
                            if hoverTargetY then hoverTargetY = pos.Y + 3 end
                            notify("Anti-Arrest", p.DisplayName .. " cầm Handcuffs, đã né tới " .. aaCfg.dest)
                        end
                        break
                    end
                end
            end
        end))
    end })
    CombatTab:Slider({ Title="Anti-Arrest: khoảng cách báo động (stud)", Step=1, Value={ Min=5, Max=100, Default=aaCfg.radius }, Callback=function(v) aaCfg.radius = v end })
    CombatTab:Dropdown({ Title="Anti-Arrest: điểm né", Values=destNames, Value=aaCfg.dest, Callback=function(v)
        aaCfg.dest = type(v) == "table" and v[1] or v
    end })

    -- ----- Khôi phục di chuyển khi bị còng (hiệu ứng phía client) -----
    local arrestEvt = Remotes and Remotes:FindFirstChild("ClientArrested")
    local baseSpeed, baseJump, restoreUntil = 16, 7.2, 0
    local function myHum() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") end
    track(RunService.Heartbeat:Connect(function()
        local h = myHum()
        if h and os.clock() > restoreUntil then
            if h.WalkSpeed > 0.5 then baseSpeed = h.WalkSpeed end
            if h.JumpHeight > 0.5 then baseJump = h.JumpHeight end
        end
    end))
    if arrestEvt then
        track(arrestEvt.OnClientEvent:Connect(function()
            if not aaCfg.restore then return end
            restoreUntil = os.clock() + 20
            notify("Anti-Arrest", "Bị còng, đang khôi phục di chuyển")
        end))
    end
    track(RunService.Stepped:Connect(function()
        if not aaCfg.restore or os.clock() > restoreUntil then return end
        local h = myHum()
        if not h or h.Health <= 0 then return end
        if h.WalkSpeed < baseSpeed then h.WalkSpeed = baseSpeed end
        if h.JumpHeight < baseJump then h.JumpHeight = baseJump end
        LocalPlayer:SetAttribute("BackpackEnabled", true)
    end))
    CombatTab:Toggle({ Title="Khôi phục di chuyển khi bị còng", Desc="Client-only: trả lại WalkSpeed/Jump/Backpack. Server vẫn có thể giữ trạng thái bị bắt", Default=true, Callback=function(v) aaCfg.restore = v end })

    API.stopSpectate = stopSpectate
end

-- ===== SPIN BOT + BUNNY HOP =====
local spinSpeed, spinConn, bhopConn = 720, nil, nil
state.spin, state.bhop = false, false
local function getHum() local c = LocalPlayer.Character return c and c:FindFirstChildOfClass("Humanoid") end
local function stopSpin()
    if spinConn then spinConn:Disconnect(); spinConn = nil end
    local h = getHum(); if h then h.AutoRotate = true end
end
local function stopBhop()
    if bhopConn then bhopConn:Disconnect(); bhopConn = nil end
end
MovementTab:Toggle({ Title="Spin Bot", Desc="Xoay nhân vật liên tục (server thấy bạn xoay). Nên tắt Fly khi dùng", Default=false, Callback=function(v)
    state.spin = v
    stopSpin()
    if not v then return end
    spinConn = track(RunService.Heartbeat:Connect(function(dt)
        local c = LocalPlayer.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if not hrp or not h or h.Health <= 0 then return end
        h.AutoRotate = false
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed) * dt, 0)
    end))
end })
MovementTab:Slider({ Title="Spin Speed (độ/giây)", Step=30, Value={ Min=60, Max=3600, Default=spinSpeed }, Callback=function(v) spinSpeed = v end })
MovementTab:Toggle({ Title="Bunny Hop", Desc="Tự nhảy liên tục khi đang di chuyển", Default=false, Callback=function(v)
    state.bhop = v
    stopBhop()
    if not v then return end
    bhopConn = track(RunService.Heartbeat:Connect(function()
        local h = getHum()
        if not h or h.Health <= 0 or state.fly then return end
        if h.MoveDirection.Magnitude > 0 and h.FloorMaterial ~= Enum.Material.Air then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end))
end })
API.cleanupMisc = function() stopSpin(); stopBhop(); if API.stopCarFly then API.stopCarFly() end; if API.stopSpectate then API.stopSpectate() end end

track(LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.6)
    autoInvisFired = false
    if state.invisible then safe("invisible respawn", function() collectInvisParts(); applyInvisTransparency(true) end) end
    if state.fly        then safe("fly respawn",       startFly)   end
    if noclipMode == "hover" then safe("hover respawn", startHover) end
end))

-- ===== PICKUPS =====
local FOODS  = { "Breakfast", "Lunch", "Dinner" }
local MELEES = { "Crude Knife", "Hammer" }
local isFood, isMelee = {}, {}
for _, n in ipairs(FOODS)  do isFood[n]  = true end
for _, n in ipairs(MELEES) do isMelee[n] = true end
local function getGiver()
    local items = workspace:FindFirstChild("Prison_ITEMS")
    return items and items:FindFirstChild("giver")
end
local function hasTool(name)
    local c = LocalPlayer.Character
    return LocalPlayer.Backpack:FindFirstChild(name) or (c and c:FindFirstChild(name))
end
local function anchorPart(model)
    return model:FindFirstChild("ITEMPICKUP",true) or model:FindFirstChild("Mesh") or model:FindFirstChildWhichIsA("BasePart",true)
end
local function findCandidates(name)
    local list = {}
    local giver = getGiver()
    if giver then for _, m in ipairs(giver:GetChildren()) do if m.Name == name then list[#list+1] = m end end end
    for _, m in ipairs(workspace:GetChildren()) do
        if m.Name == name and m:IsA("Model") then list[#list+1] = m end
    end
    local teamName = LocalPlayer.Team and LocalPlayer.Team.Name
    local wantGuardSide = teamName == "Guards"
    local function score(model)
        local p = anchorPart(model)
        if not p then return 2 end
        return ((p.Position.X > 0) == wantGuardSide) and 0 or 1
    end
    table.sort(list, function(a,b) return score(a) < score(b) end)
    return list
end
local function pickupByName(name, guardOnly)
    if not pickupRemote and not giverRemote then return false, "Không thấy remote nhặt đồ" end
    if hasTool(name) then return true, "Đã có " .. name end
    local candidates = findCandidates(name)
    if guardOnly then -- chỉ lấy ở Guard base (X > 0)
        local filtered = {}
        for _, m in ipairs(candidates) do
            local a = anchorPart(m)
            if a and a.Position.X > 0 then filtered[#filtered+1] = m end
        end
        candidates = filtered
    end
    if #candidates == 0 then return false, name .. (guardOnly and " không có ở Guard base" or " không có trên map lúc này") end
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, "Chưa có nhân vật" end
    local home = hrp.CFrame
    local lastMsg = "Server từ chối"
    local function finish(ok, msg)
        hrp.CFrame = home
        if hoverTargetY then hoverTargetY = hrp.Position.Y end
        return ok, msg
    end
    for _, model in ipairs(candidates) do
        local part = anchorPart(model)
        if part and part.Parent then
            hrp.CFrame = part.CFrame + Vector3.new(0,3,0)
            if hoverTargetY then hoverTargetY = hrp.Position.Y end
            task.wait(CONFIG.PickupSettle)
            if giverRemote then
                pcall(function() giverRemote:FireServer(model) end)
                task.wait(CONFIG.PickupSettle * 2)
                if hasTool(name) then return finish(true, "Nhặt qua GiverPressed") end
            end
            if pickupRemote then
                local ok, res = pcall(function() return pickupRemote:InvokeServer(part) end)
                task.wait(CONFIG.PickupSettle)
                if ok and res ~= nil then lastMsg = tostring(res) end
                if hasTool(name) then return finish(true, lastMsg) end
            end
        end
    end
    return finish(false, lastMsg)
end
gunPickup = pickupByName -- cho Leo thang / Auto Gun tự nhặt Remington
API.pickup = pickupByName -- cho Auto Eat tự đi lấy đồ ăn (v3.7)
local function doPickup(name) task.spawn(function() local ok,msg=pickupByName(name); notify(ok and("✓ "..name) or("✗ "..name), msg) end) end
local function pickupMany(names) task.spawn(function() for _,n in ipairs(names) do local ok,msg=pickupByName(n); notify(ok and("✓ "..n) or("✗ "..n), msg) end end) end
PickupTab:Paragraph({ Title="Cách hoạt động", Desc="Tp tới item, gửi GiverPressed, rồi tp về. Thông báo ✓/✗ hiện kết quả." })
for _, n in ipairs(FOODS)  do PickupTab:Button({ Title="Lấy "..n, Callback=function() doPickup(n) end }) end
PickupTab:Button({ Title="Lấy tất cả đồ ăn", Callback=function() pickupMany(FOODS) end })
for _, n in ipairs(MELEES) do PickupTab:Button({ Title="Lấy "..n, Callback=function() doPickup(n) end }) end
PickupTab:Button({ Title="Lấy Crude Knife + Hammer", Callback=function() pickupMany(MELEES) end })
local gunNames, seen = {}, {}
do
    local giver = getGiver()
    if giver then
        for _, m in ipairs(giver:GetChildren()) do
            if not isFood[m.Name] and not isMelee[m.Name] and not seen[m.Name] then seen[m.Name]=true; gunNames[#gunNames+1]=m.Name end
        end
        table.sort(gunNames)
    end
end
for _, n in ipairs(gunNames) do PickupTab:Button({ Title="Lấy "..n, Callback=function() doPickup(n) end }) end
PickupTab:Button({ Title="Lấy tất cả súng / đồ", Callback=function() pickupMany(gunNames) end })

-- ===== TEAM SWAP =====
local TEAM_EDGES = {
    Neutral  = { "Inmates", "Guards" },
    Guards   = { "Neutral" },
    Criminals= { "Neutral" },
    Inmates  = { "Criminals" },
}
local function curTeam() return LocalPlayer.Team and LocalPlayer.Team.Name end
local function findRoute(from, to)
    if from == to then return {} end
    local queue, visited = { { from, {} } }, { [from]=true }
    while #queue > 0 do
        local node, path = unpack(table.remove(queue,1))
        for _, nxt in ipairs(TEAM_EDGES[node] or {}) do
            if not visited[nxt] then
                local newPath = { table.unpack(path) }; newPath[#newPath+1] = nxt
                if nxt == to then return newPath end
                visited[nxt] = true; queue[#queue+1] = { nxt, newPath }
            end
        end
    end
    return nil
end
local function waitForTeam(name, timeout)
    local t0 = os.clock()
    while os.clock()-t0 < timeout do
        if curTeam() == name then return true end
        task.wait(0.15)
    end
    return curTeam() == name
end
local function waitForCharacter(timeout)
    local t0 = os.clock()
    while os.clock()-t0 < timeout do
        local c = LocalPlayer.Character
        if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then return true end
        task.wait(0.15)
    end
    return false
end
local function stepTeam(from, to)
    if from == "Inmates" and to == "Criminals" then
        local holder = workspace:FindFirstChild("Criminals Spawn",true)
        local sp     = holder and holder:FindFirstChildWhichIsA("SpawnLocation",true)
        local char   = LocalPlayer.Character
        local hrp    = char and char:FindFirstChild("HumanoidRootPart")
        if not sp or not hrp then return false, "Không tìm thấy Criminals Spawn hoặc nhân vật" end
        local home = hrp.CFrame
        hrp.CFrame = sp.CFrame + Vector3.new(0,4,0)
        local ok = waitForTeam("Criminals", 5)
        if ok and LocalPlayer.Character == char and hrp.Parent then hrp.CFrame = home end
        return ok, ok and "Đã thành Criminals" or "Đứng ở Criminals Spawn nhưng team không đổi"
    end
    if not teamRemote then return false, "Không thấy RequestTeamChange" end
    local teamObj = Teams:FindFirstChild(to)
    if not teamObj then return false, "Không có team "..to end
    for attempt = 1, CONFIG.TeamAttempts do
        local ok, res = pcall(function() return teamRemote:InvokeServer(teamObj, 1) end)
        if not ok then return false, "Lỗi gọi server: "..tostring(res) end
        if waitForTeam(to, CONFIG.TeamAttemptWait) then
            waitForCharacter(6); task.wait(CONFIG.TeamStepWait)
            return true, "Đã vào "..to
        end
    end
    local hint = (from=="Guards") and " (vừa vào Guards cần chờ ~8 giây)" or ((to=="Guards") and " (Guards có thể đã đầy)" or "")
    return false, "Server từ chối "..from.."→"..to..hint
end
local switching = false
local function switchTeam(target)
    if switching then return false, "Đang đổi team, chờ chút" end
    local from = curTeam()
    if not from then return false, "Chưa có team hiện tại" end
    if from == target then return true, "Bạn đã ở "..target end
    local route = findRoute(from, target)
    if not route then return false, "Không có đường đi "..from.."→"..target end
    switching = true
    local prev, lastMsg = from, ""
    for _, nextTeam in ipairs(route) do
        local ok, msg = stepTeam(prev, nextTeam)
        lastMsg = msg
        if not ok then switching=false; return false, msg end
        prev = nextTeam
    end
    switching = false
    return true, (#route>1 and ("Đi qua "..#route.." bước: "..from.."→"..table.concat(route,"→")) or lastMsg)
end
API.switchTeam = switchTeam
local teamStatus = TeamSwapTab:Paragraph({ Title="Team hiện tại", Desc="..." })
TeamSwapTab:Paragraph({ Title="Luật đổi team", Desc="Neutral→Inmates/Guards, Guards→Neutral, Criminals→Neutral. Inmates→Criminals bằng Criminals Spawn. Vừa vào Guards chờ ~8 giây." })
for _, t in ipairs({ "Neutral","Inmates","Guards","Criminals" }) do
    TeamSwapTab:Button({ Title="Đổi sang "..t, Callback=function()
        task.spawn(function()
            local ok, msg = switchTeam(t)
            notify(ok and("✓ "..t) or("✗ "..t), msg)
        end)
    end })
end

-- ===== ESP =====
local TEAM_COLORS = {
    Guards=Color3.fromRGB(0,120,255), Inmates=Color3.fromRGB(255,140,0),
    Criminals=Color3.fromRGB(255,30,30), Neutral=Color3.fromRGB(180,180,180),
}
local function getTeamColor(p) return (p.Team and TEAM_COLORS[p.Team.Name]) or Color3.fromRGB(200,200,200) end
local function removeESP(p)
    local objs = espObjects[p]
    if objs then for _,o in ipairs(objs) do pcall(function() o:Destroy() end) end end
    espObjects[p] = nil
end
local function buildESP(p)
    if p == LocalPlayer then return end
    removeESP(p)
    local char = p.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hrp then return end
    local color = getTeamColor(p)
    local objs = {}
    local hl = Instance.new("Highlight")
    hl.Adornee=char; hl.FillColor=color; hl.OutlineColor=color
    hl.FillTransparency=0.5; hl.OutlineTransparency=0
    hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent=char
    objs[#objs+1] = hl
    if state.espNames then
        local bb = Instance.new("BillboardGui")
        bb.Adornee=hrp; bb.AlwaysOnTop=true; bb.Size=UDim2.fromOffset(120,20); bb.StudsOffset=Vector3.new(0,3.5,0)
        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency=1; lbl.Size=UDim2.fromScale(1,1); lbl.Font=Enum.Font.GothamBold
        lbl.TextSize=13; lbl.TextColor3=color; lbl.TextStrokeTransparency=0.4; lbl.Text=p.DisplayName
        lbl.Parent=bb; bb.Parent=hrp
        objs[#objs+1] = bb
    end
    espObjects[p] = objs
end
local function refreshAllESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then if state.esp then buildESP(p) else removeESP(p) end end
    end
end
ESPTab:Toggle({ Title="ESP (Body)", Desc="Inmates=Cam, Criminals=Đỏ, Guards=Xanh", Default=false, Callback=function(v) state.esp=v; refreshAllESP() end })
ESPTab:Toggle({ Title="Show Names", Desc="Hiện tên trên đầu nhân vật", Default=false, Callback=function(v) state.espNames=v; if state.esp then refreshAllESP() end end })
local function hookPlayer(p)
    if p == LocalPlayer then return end
    track(p.CharacterAdded:Connect(function() task.wait(0.5); if state.esp then buildESP(p) end end))
    track(p:GetPropertyChangedSignal("Team"):Connect(function() if state.esp then buildESP(p) end end))
end
for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
track(Players.PlayerAdded:Connect(hookPlayer))
track(Players.PlayerRemoving:Connect(removeESP))

-- ===== X-RAY (v3.6) =====
-- Làm mờ mọi vật thể (trừ nhân vật) CHỈ trên màn hình của bạn bằng LocalTransparencyModifier,
-- nên vẫn thấy tường nhưng nhìn xuyên được; không đổi Transparency thật, không ảnh hưởng người khác.
do
    local xrayCfg = { value = 0.65 }
    local xrayParts, xrayConn, xrayToken = {}, nil, 0
    state.xray = false
    local function inCharacter(part)
        local c = part.Parent
        while c and c ~= workspace do
            if c:FindFirstChildOfClass("Humanoid") then return true end
            c = c.Parent
        end
        return false
    end
    local function apply(part)
        if xrayParts[part] or not part:IsA("BasePart") then return end
        if part.Transparency >= 0.95 or inCharacter(part) then return end
        xrayParts[part] = true
        part.LocalTransparencyModifier = xrayCfg.value
    end
    local function stopXray()
        xrayToken += 1
        if xrayConn then xrayConn:Disconnect(); xrayConn = nil end
        for part in pairs(xrayParts) do
            if part.Parent then part.LocalTransparencyModifier = 0 end
        end
        xrayParts = {}
    end
    local function startXray()
        stopXray()
        local token = xrayToken
        xrayConn = track(workspace.DescendantAdded:Connect(function(d)
            if state.xray then task.defer(apply, d) end
        end))
        task.spawn(function()
            local n = 0
            for _, d in ipairs(workspace:GetDescendants()) do
                if not state.xray or xrayToken ~= token then return end
                apply(d)
                n += 1
                if n % 500 == 0 then task.wait() end
            end
        end)
    end
    API.stopXray = stopXray
    ESPTab:Toggle({ Title="X-Ray (nhìn xuyên tường)", Desc="Tường và vật thể mờ đi, vẫn thấy hình dạng. Chỉ đổi trên màn hình bạn", Default=false, Callback=function(v)
        state.xray = v
        if v then startXray() else stopXray() end
    end })
    ESPTab:Slider({ Title="X-Ray: độ mờ", Desc="0.6–0.7 là mờ vừa; cao hơn = trong hơn", Step=0.05, Value={ Min=0.3, Max=0.95, Default=xrayCfg.value }, Callback=function(v)
        xrayCfg.value = v
        if state.xray then
            for part in pairs(xrayParts) do
                if part.Parent then part.LocalTransparencyModifier = v end
            end
        end
    end })
end

-- ===== KILL LOG =====
local killParagraph = KillsTab:Paragraph({ Title="Recent Kills", Desc="Waiting for kills..." })
local function renderKills()
    local lines = {}
    for i = #killLog, math.max(1,#killLog-CONFIG.KillLogShown+1), -1 do lines[#lines+1] = killLog[i] end
    safe("render kills", function() killParagraph:SetDesc(#lines>0 and table.concat(lines,"\n") or "Waiting for kills...") end)
end
local killfeed = ReplicatedStorage:FindFirstChild("Killfeed")
if killfeed then
    for _, e in ipairs(killfeed:GetChildren()) do killLog[#killLog+1] = e.Name end
    track(killfeed.ChildAdded:Connect(function(c)
        killLog[#killLog+1] = c.Name
        if #killLog > CONFIG.KillLogSize then table.remove(killLog,1) end
        renderKills()
    end))
    renderKills()
else killParagraph:SetDesc("Killfeed not found.") end
KillsTab:Button({ Title="Clear Log", Callback=function() killLog={}; renderKills() end })

-- ===== TEAMS =====
local rosterParagraphs = {}
for _, t in ipairs(Teams:GetChildren()) do
    if t:IsA("Team") then rosterParagraphs[t] = TeamsTab:Paragraph({ Title=t.Name, Desc="..." }) end
end
local function updateRoster()
    for t, para in pairs(rosterParagraphs) do
        local members, names = t:GetPlayers(), {}
        for i, plr in ipairs(members) do
            if i > CONFIG.RosterNamesPerTeam then names[#names+1]=string.format("+%d more",#members-CONFIG.RosterNamesPerTeam) break end
            names[#names+1] = plr.DisplayName
        end
        safe("roster", function() para:SetDesc(string.format("%d player(s)\n%s", #members, #names>0 and table.concat(names,", ") or "empty")) end)
    end
end

-- ===== UTILITY =====
local afkConn
UtilTab:Toggle({ Title="Anti-AFK", Desc="Chống kick idle", Default=false, Callback=function(v)
    if v then
        afkConn = track(LocalPlayer.Idled:Connect(function()
            safe("anti-afk", function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end)
        end))
    elseif afkConn then afkConn:Disconnect(); afkConn=nil end
end })
UtilTab:Toggle({ Title="Fullbright", Desc="Xóa bóng tối và sương mù", Default=false, Callback=function(v)
    safe("fullbright", function()
        if v then
            originals.lighting = { Brightness=Lighting.Brightness, ClockTime=Lighting.ClockTime, FogEnd=Lighting.FogEnd, GlobalShadows=Lighting.GlobalShadows, Ambient=Lighting.Ambient }
            Lighting.Brightness=2; Lighting.ClockTime=14; Lighting.FogEnd=1e6; Lighting.GlobalShadows=false; Lighting.Ambient=Color3.fromRGB(178,178,178)
        elseif originals.lighting then
            for k,val in pairs(originals.lighting) do Lighting[k]=val end
            originals.lighting=nil
        end
    end)
end })
UtilTab:Slider({ Title="Field of View", Step=1, Value={ Min=40, Max=120, Default=originals.fov }, Callback=function(v) safe("fov", function() Camera.FieldOfView=v end) end })
UtilTab:Toggle({ Title="Unlock Max Zoom", Default=false, Callback=function(v) safe("zoom", function() LocalPlayer.CameraMaxZoomDistance=v and 1000 or originals.zoom end) end })

-- ===== SERVER HOP + REJOIN (v3.3) =====
do
    UtilTab:Paragraph({ Title="Server", Desc="Rejoin = vào lại đúng server này. Hop = sang server public khác (còn chỗ, từ N người trở lên, không phải server hiện tại)." })
    local hopping = false
    local hopMin = 10 -- chỉ hop vào server có ít nhất ngần này người
    local function httpGet(url)
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok and res then return res end
        local req = (syn and syn.request) or http_request or request
        if req then
            local ok2, r = pcall(req, { Url = url, Method = "GET" })
            if ok2 and r and r.Body then return r.Body end
        end
        return nil
    end
    local function listServers(maxPages)
        local out, cursor = {}, nil
        for _ = 1, maxPages do
            local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100%s", game.PlaceId, cursor and ("&cursor=" .. cursor) or "")
            local body = httpGet(url)
            if not body then break end
            local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
            if not ok or type(data) ~= "table" or type(data.data) ~= "table" then break end
            for _, sv in ipairs(data.data) do
                if sv.id ~= game.JobId and type(sv.playing) == "number" and type(sv.maxPlayers) == "number" and sv.playing >= hopMin and sv.playing < sv.maxPlayers - 1 then
                    out[#out+1] = sv
                end
            end
            cursor = data.nextPageCursor
            if not cursor then break end
        end
        return out
    end
    local function visited()
        if not getgenv then return {} end
        local g = getgenv()
        g.PrisonHubVisited = g.PrisonHubVisited or {}
        return g.PrisonHubVisited
    end
    local function hop(mode)
        if hopping then notify("Server Hop", "Đang tìm server, chờ chút") return end
        hopping = true
        task.spawn(function()
            local list = listServers(3)
            local seenIds = visited()
            seenIds[game.JobId] = true
            local fresh = {}
            for _, sv in ipairs(list) do if not seenIds[sv.id] then fresh[#fresh+1] = sv end end
            if #fresh == 0 then fresh = list end -- hết server mới thì cho phép quay lại server cũ
            if #fresh == 0 then
                notify("Server Hop", "Không có server public nào từ " .. hopMin .. " người trở lên còn chỗ")
                hopping = false
                return
            end
            local pick
            if mode == "least" then
                table.sort(fresh, function(a, b) return a.playing < b.playing end)
                pick = fresh[1]
            else
                pick = fresh[math.random(1, #fresh)]
            end
            seenIds[pick.id] = true
            notify("Server Hop", string.format("Đang sang server %d/%d người...", pick.playing, pick.maxPlayers))
            local ok, err = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, LocalPlayer) end)
            if not ok then notify("Server Hop", "Lỗi: " .. tostring(err)) end
            task.delay(15, function() hopping = false end) -- nếu teleport thất bại thì cho thử lại
        end)
    end
    local function rejoin()
        notify("Rejoin", "Đang vào lại server...")
        local ok, err = pcall(function()
            if #Players:GetPlayers() <= 1 then
                TeleportService:Teleport(game.PlaceId, LocalPlayer)
            else
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
            end
        end)
        if not ok then notify("Rejoin", "Lỗi: " .. tostring(err)) end
    end
    track(TeleportService.TeleportInitFailed:Connect(function(_, result, msg)
        hopping = false
        notify("Teleport thất bại", tostring(result) .. " " .. tostring(msg or ""))
    end))
    UtilTab:Slider({ Title="Server Hop: số người tối thiểu", Step=1, Value={ Min=1, Max=30, Default=hopMin }, Callback=function(v) hopMin = v end })
    UtilTab:Button({ Title="Rejoin Server", Desc="Vào lại đúng server hiện tại (server trống thì vào server mới)", Callback=rejoin })
    UtilTab:Button({ Title="Server Hop (ngẫu nhiên)", Desc="Sang một server public khác từ N người trở lên, ưu tiên server chưa từng ghé", Callback=function() hop("random") end })
    UtilTab:Button({ Title="Server Hop (ít người nhất)", Desc="Sang server vắng nhất trong các server từ N người trở lên (N chỉnh bằng slider)", Callback=function() hop("least") end })
end

-- ===== v3.7: DOOR UNLOCK + AUTO EAT =====
-- Cửa của game chạy phía client: LocalDoors lắng nghe attribute LocalPlayerOpened và gỡ "block" khỏi cửa.
-- Giữ attribute này = true thì cửa luôn mở cho riêng bạn.
do
    local CollectionService = game:GetService("CollectionService")
    local doorHooks, doorAddedConn, doorRemovedConn = {}, nil, nil
    state.doorUnlock, state.autoEat = false, false

    local function forceOpen(door)
        if door.Parent and door:GetAttribute("LocalPlayerOpened") ~= true then
            door:SetAttribute("LocalPlayerOpened", true)
        end
    end
    local function hookDoor(door)
        if doorHooks[door] then return end
        forceOpen(door)
        doorHooks[door] = door:GetAttributeChangedSignal("LocalPlayerOpened"):Connect(function()
            if state.doorUnlock then task.defer(forceOpen, door) end
        end)
    end
    local function setDoorUnlock(v)
        state.doorUnlock = v
        if doorAddedConn then doorAddedConn:Disconnect(); doorAddedConn = nil end
        if doorRemovedConn then doorRemovedConn:Disconnect(); doorRemovedConn = nil end
        for door, conn in pairs(doorHooks) do
            conn:Disconnect()
            if door.Parent then door:SetAttribute("LocalPlayerOpened", false) end
        end
        doorHooks = {}
        if not v then return end
        for _, door in ipairs(CollectionService:GetTagged("Door")) do hookDoor(door) end
        doorAddedConn = track(CollectionService:GetInstanceAddedSignal("Door"):Connect(hookDoor))
        doorRemovedConn = track(CollectionService:GetInstanceRemovedSignal("Door"):Connect(function(door)
            local conn = doorHooks[door]
            if conn then conn:Disconnect(); doorHooks[door] = nil end
        end))
    end

    local eatCfg = { hp = 60, fetch = true }
    local FOOD = { "Breakfast", "Lunch", "Dinner" }
    local eatEvent = Remotes and Remotes:FindFirstChild("EatFood")
    local eatToken, lastFetch, lastWarn = 0, 0, 0

    local function locate(name)
        local c = LocalPlayer.Character
        local t = (c and c:FindFirstChild(name)) or LocalPlayer.Backpack:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local function findFood()
        for _, n in ipairs(FOOD) do
            local t = locate(n)
            if t and (t:GetAttribute("Quantity") or 0) > 0 then return t end
        end
    end
    local function eatOnce(hum)
        local food = findFood()
        if not food then return false end
        local char = LocalPlayer.Character
        local prev = char and char:FindFirstChildOfClass("Tool")
        if prev == food then prev = nil end
        hum:EquipTool(food)
        local t0 = os.clock()
        while food.Parent ~= char and os.clock() - t0 < 0.8 do task.wait(0.03) end
        if food.Parent ~= char then return false end
        task.wait(0.15)
        eatEvent:FireServer()
        task.wait(3.1)
        if prev and prev.Parent == LocalPlayer.Backpack and hum.Health > 0 then
            pcall(function() hum:EquipTool(prev) end)
        end
        return true
    end
    local function setAutoEat(v)
        state.autoEat = v
        eatToken += 1
        if not v then return end
        if not eatEvent then notify("Auto Eat", "EatFood không tìm thấy") return end
        local token = eatToken
        task.spawn(function()
            while running and eatToken == token do
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and hum.Health < hum.MaxHealth and hum.Health <= eatCfg.hp then
                    if not findFood() then
                        if eatCfg.fetch and API.pickup and os.clock() - lastFetch > 20 then
                            lastFetch = os.clock()
                            for _, n in ipairs(FOOD) do pcall(API.pickup, n) end
                        elseif os.clock() - lastWarn > 30 then
                            lastWarn = os.clock()
                            notify("Auto Eat", "Không có đồ ăn trong kho đồ")
                        end
                    else
                        local ok, err = pcall(eatOnce, hum)
                        if not ok then log("ERROR", "auto eat: " .. tostring(err)) end
                    end
                end
                task.wait(0.5)
            end
        end)
    end

    API.setDoorUnlock, API.setAutoEat = setDoorUnlock, setAutoEat
    API.stopV37 = function() setDoorUnlock(false); setAutoEat(false) end

    MovementTab:Toggle({ Title="Door Unlock (mở mọi cửa)", Desc="Mọi cửa mở sẵn cho bạn, chỉ trên máy bạn (cơ chế cửa của game chạy phía client)", Default=false, Callback=setDoorUnlock })
    CombatTab:Toggle({ Title="Auto Eat (HP thấp)", Desc="Tự cầm đồ ăn và ăn khi HP ≤ ngưỡng, xong cầm lại tool cũ. Hết đồ thì tự đi lấy", Default=false, Callback=setAutoEat })
    CombatTab:Slider({ Title="Auto Eat: ngưỡng HP", Step=5, Value={ Min=10, Max=95, Default=eatCfg.hp }, Callback=function(v) eatCfg.hp = v end })
    CombatTab:Toggle({ Title="Auto Eat: tự lấy đồ ăn", Default=true, Callback=function(v) eatCfg.fetch = v end })
end

-- ===== SETTINGS =====
local function unload()
    running = false
    killToken += 1
    state.esp = false; refreshAllESP()
    destroyFOVCircle()
    safe("unload invisible",  setInvisible,   false)
    stopFly()
    if API.cleanupMisc then pcall(API.cleanupMisc) end
    if API.stopXray then pcall(API.stopXray) end
    if API.stopPunch then pcall(API.stopPunch) end
    if API.stopV37 then pcall(API.stopV37) end
    safe("unload noclip", setNoclipMode, nil)
    if autoShootConn then autoShootConn:Disconnect(); autoShootConn=nil end
    if aimlockConn   then aimlockConn:Disconnect();   aimlockConn=nil end
    if autoInvisConn then autoInvisConn:Disconnect(); autoInvisConn=nil end
    if arrestConn    then arrestConn:Disconnect();    arrestConn=nil end
    if auraConn      then auraConn:Disconnect();      auraConn=nil end
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    connections = {}
    pcall(function()
        if originals.lighting then for k,val in pairs(originals.lighting) do Lighting[k]=val end end
        Camera.FieldOfView = originals.fov
        LocalPlayer.CameraMaxZoomDistance = originals.zoom
    end)
    pcall(function() Window:Destroy() end)
    if getgenv then getgenv().PrisonHubUnload=nil; getgenv().PrisonHubAPI=nil end
    log("INFO","Unloaded")
end
if getgenv then getgenv().PrisonHubUnload = unload end
SettingsTab:Button({ Title="Unload PrisonHub", Desc="Dọn sạch mọi thứ và đóng cửa sổ", Callback=unload })

-- ===== MAIN LOOP =====
task.spawn(function()
    while running do
        local t = LocalPlayer.Team
        local desc = string.format(
            "Your team: %s\nFPS: %d\nPing: %d ms\nMemory: %.1f MB\nPlayers: %d / %d\nSession: %s",
            t and t.Name or "none", fps, getPing(), Stats:GetTotalMemoryUsageMb(),
            #Players:GetPlayers(), Players.MaxPlayers, fmtTime(math.floor(os.clock()-startTime))
        )
        safe("overview",     function() overview:SetDesc(desc) end)
        safe("team status",  function() teamStatus:SetDesc(t and t.Name or "none") end)
        updateRoster()
        task.wait(CONFIG.StatsInterval)
    end
end)

notify("PrisonHub","v3.7 Loaded ✓")
log("INFO","PrisonHub v3.7 ready")
