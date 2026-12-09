-- Kovak HUB v19 - Utils
-- Base compartilhada. Adicionado: SIMULATED_CLASS + getUIClass + canUseUI
-- para o sistema de Class Preview do EXECUTOR.

local K = {}

K.Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    Workspace = game:GetService("Workspace"),
    UIS = game:GetService("UserInputService"),
    Lighting = game:GetService("Lighting"),
    TweenService = game:GetService("TweenService"),
    VirtualUser = game:GetService("VirtualUser"),
    VirtualInputManager = game:GetService("VirtualInputManager"),
    StarterGui = game:GetService("StarterGui"),
    TeleportService = game:GetService("TeleportService"),
    GuiService = game:GetService("GuiService"),
    CoreGui = game:GetService("CoreGui"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    HttpService = game:GetService("HttpService"),
    SoundService = game:GetService("SoundService"),
    ContentProvider = game:GetService("ContentProvider"),
    Debris = game:GetService("Debris"),
    TextChatService = game:GetService("TextChatService"),
}
K.LocalPlayer = K.Services.Players.LocalPlayer

K.BASE_URL = "https://raw.githubusercontent.com/ShadowTheTrueAura/kovak-hub/main/"

-- ==================== CONFIG ====================
K.CFG = {
    Speed = 16, SpeedOn = false,
    JumpPower = 50, JumpPowerOn = false,
    Gravity = 196.2, GravityOn = false,
    HipHeight = 2, HipHeightOn = false,
    InfJump = false,
    Fly = false, FlySpeed = 70, FlyAura = true, FlySmooth = 0.18,
    Noclip = false, Fullbright = false,
    AutoJump = false, BunnyHop = false, AcrobaticJump = false,
    FPSBoost = false, Antilag = false,
    KillAura = false, AuraRange = 18,
    AutoKill = false, AutoKillRange = 30,
    Aimbot = false, AimbotFOV = 360, AimbotMode = "Closest",
    AutoParry = false, AutoBlock = false, AutoCounter = false,
    AutoEvade = false, EvadeRange = 8,
    Instinct = false,
    AutoCombo = false,
    Hitbox = false, HitboxSize = 10,
    Desync = false, DesyncRange = 80,
    UnderEnemy = false, UnderDist = 6, UnderOnlyDuel = true,
    Underground = false, UndergroundDepth = 8,
    AutoFarm = false, AutoFarmMode = "Nearest", AutoFarmDepth = 6,
    AutoFarmBehind = true, AutoFarmInvis = true,
    DashTP = false, AutoUlt = false, AutoAwakening = false,
    InstantDownslam = false, AerialUppercut = false,
    M1Punish = false, M1Hold = false, AutoRotation = false,
    AutoDodge = false, AutoSkill = false, AntiCounter = false,
    AntiFling = true, AntiVoid = true, AntiStun = true, StunSpeed = 31,
    AntiRagdoll = false, RagdollCancel = false,
    AntiComboEscape = false, AntiKnockback = true,
    ESP = false, Camlock = false,
    ExecAura = true, ExecTrail = true,
    ExecWalkId = "rbxassetid://656117400",
    ExecFlyId = "rbxassetid://616006778",
    ExecIdleId = "rbxassetid://616006778",
    SukunaM1 = false,
    OreoStart = 0.26, OreoWait = 0.46,
    KingDelay = 0.12, SupaDelay = 0.18,
    TechDelayMul = 1.0,
    LoopDashCount = 4, LoopDashDelay = 0.15,
    MicroDashDelay = 0.05, BackdashDelay = 0.06,
    AutoRejoin = false,
    ServerHop = false, ServerHopThreshold = 5,
}

-- ==================== CLASSES ====================
K.ClassOrder = {FREE = 1, PREMIUM = 2, VIP = 3, ADMIN = 4, EXECUTOR = 5}
K.ClassColors = {
    FREE = Color3.fromRGB(120, 120, 140),
    PREMIUM = Color3.fromRGB(180, 100, 255),
    VIP = Color3.fromRGB(255, 200, 50),
    ADMIN = Color3.fromRGB(255, 80, 80),
    EXECUTOR = Color3.fromRGB(0, 255, 200),
}
K.KEY_CLASS = nil
K.SIMULATED_CLASS = nil   -- APENAS para Class Preview do EXECUTOR (não afeta permissões reais)
K.CLASS_KEYS = {
    ["Luffy777"] = "EXECUTOR",
    ["Luffy123"] = "ADMIN",
    ["KovakHUBpremium1979"] = "PREMIUM",
    ["ElHero"] = "FREE",
}
K.KEY_FILE = "KovakHUB_Key.txt"
K.CONFIG_FILE = "KovakHUB_Config.json"
K.SIMULATE_FILE = "KovakHUB_Simulate.txt"

-- permissão REAL (usada por troll, executor, etc.)
function K.canUse(required)
    return (K.ClassOrder[K.KEY_CLASS] or 0) >= (K.ClassOrder[required] or 99)
end

-- classe atual para exibição na UI (respeita simulação)
function K.getUIClass()
    return K.SIMULATED_CLASS or K.KEY_CLASS
end

-- gating da UI (usado pelos toggles/sections da ui.lua)
function K.canUseUI(required)
    return (K.ClassOrder[K.getUIClass()] or 0) >= (K.ClassOrder[required] or 99)
end

function K.getClassColor()
    return K.ClassColors[K.getUIClass()] or Color3.fromRGB(80, 220, 255)
end

-- Carrega simulação salva (se houver)
pcall(function()
    if readfile and isfile and isfile(K.SIMULATE_FILE) then
        local s = readfile(K.SIMULATE_FILE)
        if s == "NONE" or s == "" then
            K.SIMULATED_CLASS = nil
        elseif K.ClassOrder[s] then
            K.SIMULATED_CLASS = s
        end
    end
end)

function K.saveSimulated()
    pcall(function()
        if writefile then
            writefile(K.SIMULATE_FILE, K.SIMULATED_CLASS or "NONE")
        end
    end)
end

-- ==================== HELPERS MATEMÁTICOS ====================
function K.clamp(v, min, max) if v < min then return min end if v > max then return max end return v end
function K.round(v, d) local m = 10 ^ (d or 0) return math.floor(v * m + 0.5) / m end
function K.lerp(a, b, t) return a + (b - a) * t end
function K.lerpVec(a, b, t) return a:Lerp(b, t) end
function K.distance(a, b) return (a - b).Magnitude end
function K.normalizeSafe(v) if v.Magnitude < 0.001 then return Vector3.zero end return v.Unit end

function K.getPing()
    local ok, p = pcall(function() return K.LocalPlayer:GetNetworkPing() * 1000 end)
    return ok and p or 0
end

function K.getFPS() return math.floor(1 / K.Services.RunService.RenderStepped:Wait()) end

function K.angleBetween(a, b)
    local d = K.clamp(a:Dot(b), -1, 1)
    return math.deg(math.acos(d))
end

function K.vectorFromAngle(angle, mag)
    local r = math.rad(angle)
    return Vector3.new(math.cos(r) * mag, 0, math.sin(r) * mag)
end

function K.randomVector(spread)
    return Vector3.new(math.random(-spread, spread), math.random(-spread, spread), math.random(-spread, spread))
end

function K.rotateVector(v, angle)
    local r = math.rad(angle)
    local c, s = math.cos(r), math.sin(r)
    return Vector3.new(v.X * c - v.Z * s, v.Y, v.X * s + v.Z * c)
end

-- ==================== HELPERS DE PERSONAGEM ====================
function K.getRoot(char)
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("LowerTorso")
        or char:FindFirstChild("Torso")
end

function K.getHRP() local c = K.LocalPlayer.Character return c and K.getRoot(c) end
function K.getHum() local c = K.LocalPlayer.Character return c and c:FindFirstChild("Humanoid") end

function K.isAlive(plr)
    if not plr or not plr.Character then return false end
    local h = plr.Character:FindFirstChild("Humanoid")
    return h and h.Health > 0
end

function K.getEnemiesInRange(range)
    local my = K.getHRP() if not my then return {} end
    local list = {}
    for _, p in ipairs(K.Services.Players:GetPlayers()) do
        if p ~= K.LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            local r = K.getRoot(p.Character)
            if h and r and h.Health > 0 and K.distance(my.Position, r.Position) <= range then
                table.insert(list, {plr = p, char = p.Character, hum = h, hrp = r})
            end
        end
    end
    return list
end

function K.closestEnemy(range)
    local my = K.getHRP() if not my then return nil end
    local best, bd = nil, range or math.huge
    for _, p in ipairs(K.Services.Players:GetPlayers()) do
        if p ~= K.LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            local r = K.getRoot(p.Character)
            if h and r and h.Health > 0 then
                local d = K.distance(my.Position, r.Position)
                if d < bd then bd = d best = {plr = p, char = p.Character, hum = h, hrp = r} end
            end
        end
    end
    return best
end

function K.getLowestHpEnemy(range)
    local list = K.getEnemiesInRange(range or 500)
    local best, bh = nil, math.huge
    for _, e in ipairs(list) do if e.hum.Health < bh then bh = e.hum.Health best = e end end
    return best
end

function K.getHighestHpEnemy(range)
    local list = K.getEnemiesInRange(range or 500)
    local best, bh = nil, -1
    for _, e in ipairs(list) do if e.hum.Health > bh then bh = e.hum.Health best = e end end
    return best
end

function K.getFarthestEnemy(range)
    local list = K.getEnemiesInRange(range or 500)
    local my = K.getHRP() if not my then return nil end
    local best, bd = nil, -1
    for _, e in ipairs(list) do
        local d = K.distance(my.Position, e.hrp.Position)
        if d > bd then bd = d best = e end
    end
    return best
end

-- ==================== INPUT ====================
function K.key(k, dur)
    pcall(function()
        K.Services.VirtualInputManager:SendKeyEvent(true, k, false, game)
        task.wait(dur or 0.03)
        K.Services.VirtualInputManager:SendKeyEvent(false, k, false, game)
    end)
end

function K.m1()
    pcall(function()
        K.Services.VirtualUser:CaptureController()
        K.Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
    end)
end

function K.holdM1(dur)
    pcall(function()
        K.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(dur)
        K.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
end

function K.dash(dir)
    if dir == "fwd" then K.key(Enum.KeyCode.Q)
    elseif dir == "back" then K.key(Enum.KeyCode.S) K.key(Enum.KeyCode.Q)
    elseif dir == "side" then K.key(Enum.KeyCode.D) K.key(Enum.KeyCode.Q) end
end

function K.jump() K.key(Enum.KeyCode.Space) end
function K.techWait(t) task.wait(t * K.CFG.TechDelayMul) end

-- ==================== NOTIFICAÇÃO ====================
function K.notify(title, text, dur)
    pcall(function()
        K.Services.StarterGui:SetCore("SendNotification", {
            Title = title, Text = text, Duration = dur or 3
        })
    end)
end

function K.log(msg, level)
    local p = "[Kovak HUB]"
    if level == "warn" then warn(p .. " " .. msg)
    elseif level == "error" then warn(p .. " ERRO: " .. msg)
    else print(p .. " " .. msg) end
end

-- ==================== DASH REMOTE ====================
function K.getDashRemote()
    local char = K.LocalPlayer.Character
    if char then
        local r = char:FindFirstChild("Communicate")
        if r and r:IsA("RemoteEvent") then return r end
    end
    local rs = K.Services.ReplicatedStorage:FindFirstChild("Communicate", true)
    if rs and rs:IsA("RemoteEvent") then return rs end
    return nil
end

function K.fireQ()
    local remote = K.getDashRemote()
    if remote then
        pcall(function()
            remote:FireServer({[1] = {Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress"}})
        end)
    end
    K.key(Enum.KeyCode.Q)
end

-- ==================== ANIM HOOKS ====================
K.UPPERCUT_ANIMS = {
    ["rbxassetid://10503381238"] = true,
    ["rbxassetid://13379003796"] = true,
}
K.LETHAL_ANIMS = {
    ["rbxassetid://13294471966"] = true,
    ["rbxassetid://10469630950"] = true,
}
K.DASH_ANIM = "rbxassetid://10479335397"

function K.hookAnimations(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    hum.AnimationPlayed:Connect(function(track)
        local id = track.Animation.AnimationId
        if K.UPPERCUT_ANIMS[id] then
            K.didUppercut = true
            task.delay(0.6, function() K.didUppercut = false end)
        end
        if K.LETHAL_ANIMS[id] then
            K.didLethal = true
            task.delay(0.5, function() K.didLethal = false end)
        end
    end)
end

function K.initAnimHook()
    if K.LocalPlayer.Character then K.hookAnimations(K.LocalPlayer.Character) end
    K.LocalPlayer.CharacterAdded:Connect(function(c)
        task.wait(1) K.hookAnimations(c)
    end)
end

-- ==================== CONFIG ====================
function K.saveConfig()
    local data = {}
    for k, v in pairs(K.CFG) do
        if type(v) ~= "function" and type(v) ~= "table" then data[k] = v end
    end
    local ok, j = pcall(function() return K.Services.HttpService:JSONEncode(data) end)
    if ok and writefile then pcall(function() writefile(K.CONFIG_FILE, j) end) end
end

function K.loadConfig()
    if not (readfile and isfile) then return end
    pcall(function()
        if isfile(K.CONFIG_FILE) then
            local j = readfile(K.CONFIG_FILE)
            local d = K.Services.HttpService:JSONDecode(j)
            for k, v in pairs(d) do
                if K.CFG[k] ~= nil then K.CFG[k] = v end
            end
        end
    end)
end

-- ==================== WAYPOINTS ====================
K.WAYPOINTS = {}

function K.saveWaypoint(name)
    local hrp = K.getHRP() if not hrp then return end
    K.WAYPOINTS[name] = hrp.CFrame
    K.notify("Waypoint", "Salvo: " .. name, 2)
end

function K.teleportWaypoint(name)
    local cf = K.WAYPOINTS[name] if not cf then return end
    local hrp = K.getHRP() if hrp then hrp.CFrame = cf end
end

function K.listWaypoints()
    local n = {}
    for name in pairs(K.WAYPOINTS) do table.insert(n, name) end
    return n
end

function K.deleteWaypoint(name) K.WAYPOINTS[name] = nil end

-- ==================== VOID ====================
function K.disableVoid()
    pcall(function()
        if K._fallenPartsDestroyHeight == nil then
            K._fallenPartsDestroyHeight = K.Services.Workspace.FallenPartsDestroyHeight
        end
        K.Services.Workspace.FallenPartsDestroyHeight = -1e9
    end)
end

function K.enableVoid()
    pcall(function()
        K.Services.Workspace.FallenPartsDestroyHeight =
            K._fallenPartsDestroyHeight or -500
        K._fallenPartsDestroyHeight = nil
    end)
end

-- ==================== MESSAGE SYSTEM ====================
K.DETECTED_TIERS = {}
K.EVENTS = {}

function K.on(event, callback)
    K.EVENTS[event] = K.EVENTS[event] or {}
    table.insert(K.EVENTS[event], callback)
end

function K.off(event, callback)
    local list = K.EVENTS[event] if not list then return end
    for i, cb in ipairs(list) do
        if cb == callback then table.remove(list, i) return end
    end
end

function K.fire(event, ...)
    local list = K.EVENTS[event] if not list then return end
    for _, cb in ipairs(list) do pcall(cb, ...) end
end

function K.broadcastMessage(payload)
    local senderName = K.LocalPlayer.Name
    local msg = "KOVAK_V19:" .. payload .. ":" .. senderName

    local remote = K.getDashRemote()
    if remote then
        pcall(function() remote:FireServer(msg) end)
    end

    pcall(function()
        local chat = K.Services.ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
        if chat and chat:FindFirstChild("SayMessageRequest") then
            chat.SayMessageRequest:FireServer("/e " .. msg, "All")
        end
    end)
end

function K.broadcastTier()
    K.broadcastMessage("TIER:" .. (K.KEY_CLASS or "FREE"))
end

function K.parseMessage(msg)
    if type(msg) ~= "string" then return end
    local kind, data, sender = msg:match("^KOVAK_V1[89]:(%w+):(.+):([%w_]+)$")
    if not kind then return end
    if sender == K.LocalPlayer.Name then return end

    if kind == "TIER" then
        if K.ClassOrder[data] then K.DETECTED_TIERS[sender] = data end
    elseif kind == "SUKUNA" then
        K.fire("SUKUNA", sender, data)
    end
end

function K.startMessageListener()
    local remote = K.getDashRemote()
    if remote then
        remote.OnClientEvent:Connect(function(...)
            for _, arg in ipairs({...}) do K.parseMessage(arg) end
        end)
    end

    pcall(function()
        for _, v in ipairs(K.Services.ReplicatedStorage:GetDescendants()) do
            if v:IsA("RemoteEvent") and v ~= remote then
                pcall(function()
                    v.OnClientEvent:Connect(function(...)
                        for _, arg in ipairs({...}) do K.parseMessage(arg) end
                    end)
                end)
            end
        end
    end)

    local function hook(plr)
        if plr == K.LocalPlayer then return end
        plr.Chatted:Connect(function(msg) K.parseMessage(msg) end)
    end
    for _, plr in ipairs(K.Services.Players:GetPlayers()) do hook(plr) end
    K.Services.Players.PlayerAdded:Connect(hook)

    pcall(function()
        if K.Services.TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            K.Services.TextChatService.MessageReceived:Connect(function(m)
                if m.TextSource then
                    local plr = K.Services.Players:GetPlayerByUserId(m.TextSource.UserId)
                    if plr and plr ~= K.LocalPlayer then K.parseMessage(m.Text) end
                end
            end)
        end
    end)
end

function K.startTierBroadcast()
    task.spawn(function()
        while true do
            K.broadcastTier()
            task.wait(15)
        end
    end)
end

-- ==================== COOLDOWNS ====================
K.COOLDOWNS = {}

function K.addCooldown(n, d) K.COOLDOWNS[n] = tick() + d end
function K.checkCooldown(n)
    local e = K.COOLDOWNS[n] if not e then return true end
    return tick() >= e
end
function K.removeCooldown(n) K.COOLDOWNS[n] = nil end
function K.getCooldownRemaining(n)
    local e = K.COOLDOWNS[n] if not e then return 0 end
    return math.max(0, e - tick())
end

-- ==================== PRIORITY ====================
K.PRIORITY = {}

function K.setPriority(plr, p) K.PRIORITY[plr] = p end
function K.getPriority(plr) return K.PRIORITY[plr] or 0 end

function K.getPriorityTarget(range)
    local list = K.getEnemiesInRange(range or 500)
    local best, bp = nil, -1
    for _, e in ipairs(list) do
        local p = K.getPriority(e.plr)
        if p > bp then bp = p best = e end
    end
    return best
end

-- ==================== PREDIÇÃO ====================
function K.predictPosition(target, speed, gravity)
    local my = K.getHRP() if not my or not target then return target end
    local dist = K.distance(my.Position, target.hrp.Position)
    local t = dist / speed
    local pred = target.hrp.Position + target.hrp.AssemblyLinearVelocity * t
    if gravity then pred = pred + Vector3.new(0, -0.5 * gravity * t * t, 0) end
    return pred
end

-- ==================== RAYCAST ====================
function K.raycastFromCamera(maxDist)
    local cam = K.Services.Workspace.CurrentCamera if not cam then return nil end
    local ray = Ray.new(cam.CFrame.Position, cam.CFrame.LookVector * (maxDist or 1000))
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = {K.LocalPlayer.Character}
    return K.Services.Workspace:Raycast(ray.Origin, ray.Direction, p)
end

function K.raycastToTarget(target, maxDist)
    local my = K.getHRP() if not my or not target then return nil end
    local dir = (target.hrp.Position - my.Position).Unit
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = {K.LocalPlayer.Character, target.char}
    return K.Services.Workspace:Raycast(my.Position, dir * (maxDist or 1000), p)
end

-- ==================== SOM ====================
function K.playSound(id, vol, pitch)
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://" .. tostring(id)
    s.Volume = vol or 1
    s.PlaybackSpeed = pitch or 1
    s.Parent = K.Services.SoundService
    s:Play()
    K.Services.Debris:AddItem(s, 5)
end

-- ==================== PARTÍCULAS ====================
function K.createParticle(parent, texture, color, size, lifetime, rate)
    local pe = Instance.new("ParticleEmitter")
    pe.Texture = texture
    pe.Color = color or ColorSequence.new(Color3.new(1, 1, 1))
    pe.Size = size or NumberSequence.new(1, 0)
    pe.Lifetime = lifetime or NumberRange.new(0.5, 1)
    pe.Rate = rate or 60
    pe.Parent = parent
    return pe
end

function K.removeParticle(pe) if pe then pe:Destroy() end end

-- ==================== HIGHLIGHT ====================
function K.createHighlight(parent, fc, oc, ft, ot)
    local h = Instance.new("Highlight")
    h.FillColor = fc or Color3.new(1, 1, 1)
    h.OutlineColor = oc or Color3.new(1, 1, 1)
    h.FillTransparency = ft or 0.5
    h.OutlineTransparency = ot or 0
    h.Parent = parent
    return h
end

function K.removeHighlight(h) if h then h:Destroy() end end

-- ==================== UI HELPERS ====================
function K.createFrame(parent, size, pos, color)
    local f = Instance.new("Frame")
    f.Size = size f.Position = pos
    f.BackgroundColor3 = color or Color3.new(1, 1, 1)
    f.BorderSizePixel = 0 f.Parent = parent
    return f
end

function K.createLabel(parent, size, pos, text, color, ts, font)
    local l = Instance.new("TextLabel")
    l.Size = size l.Position = pos l.BackgroundTransparency = 1
    l.Text = text or "" l.TextColor3 = color or Color3.new(1, 1, 1)
    l.TextSize = ts or 14 l.Font = font or Enum.Font.Gotham
    l.Parent = parent
    return l
end

function K.createButton(parent, size, pos, text, color, cb)
    local b = Instance.new("TextButton")
    b.Size = size b.Position = pos
    b.BackgroundColor3 = color or Color3.new(0.3, 0.3, 0.4)
    b.BorderSizePixel = 0 b.Text = text or ""
    b.TextColor3 = Color3.new(1, 1, 1) b.TextSize = 14
    b.Font = Enum.Font.GothamBold b.Parent = parent
    if cb then b.MouseButton1Click:Connect(cb) end
    return b
end

function K.createImage(parent, size, pos, image)
    local i = Instance.new("ImageLabel")
    i.Size = size i.Position = pos i.BackgroundTransparency = 1
    i.Image = image or "" i.Parent = parent
    return i
end

-- ==================== TELEPORTE SEGURO ====================
function K.safeTeleport(pos)
    K.disableVoid()
    local hrp = K.getHRP()
    if hrp then
        hrp.CFrame = CFrame.new(pos)
        task.wait(0.3)
    end
    K.enableVoid()
end

-- ==================== WAIT ====================
function K.waitForCharacter(timeout)
    local start = tick()
    while not K.LocalPlayer.Character do
        if tick() - start > (timeout or 10) then return nil end
        task.wait(0.1)
    end
    return K.LocalPlayer.Character
end

-- ==================== CONTADORES ====================
K.COUNTERS = {}
function K.incrementCounter(n, a) K.COUNTERS[n] = (K.COUNTERS[n] or 0) + (a or 1) end
function K.getCounter(n) return K.COUNTERS[n] or 0 end
function K.resetCounter(n) K.COUNTERS[n] = 0 end

-- ==================== FILAS ====================
K.QUEUES = {}
function K.enqueue(q, i)
    K.QUEUES[q] = K.QUEUES[q] or {}
    table.insert(K.QUEUES[q], i)
end
function K.dequeue(q)
    local qq = K.QUEUES[q]
    if not qq or #qq == 0 then return nil end
    return table.remove(qq, 1)
end
function K.queueSize(q)
    local qq = K.QUEUES[q]
    return qq and #qq or 0
end

-- ==================== DEBUG ====================
K.DEBUG = false
function K.debugPrint(...) if K.DEBUG then print("[Kovak DEBUG]", ...) end end
function K.setDebug(on) K.DEBUG = on end

-- ==================== INIT ====================
K.loadConfig()
K.initAnimHook()
K.startMessageListener()
K.startTierBroadcast()

shared.Kovak = K
return K
