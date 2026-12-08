-- Kovak HUB v18 - Sukuna
-- Cortes do Sukuna nos M1 do EXECUTOR. Visível apenas para usuários do script.
-- O VFX é criado localmente em cada cliente que recebe a mensagem de tier.
-- Quem não tem o script não vê nada porque o VFX nunca replica.

local K = shared.Kovak
if not K then return {} end
local S = {}

local M1_IDS = {
    ["13532562418"] = 1,
    ["13532600125"] = 2,
    ["13532604085"] = 3,
}

local VFX_LIFETIME = 0.35
local VFX_COLOR = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 0, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 60, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 0, 0)),
}
local VFX_TEXTURE = "rbxassetid://258128463"
local VFX_SOUND = 91610371064289

local function spawnSlashVFX(char, index)
    local hrp = K.getRoot(char) if not hrp then return end

    local angleOffset = (index - 2) * 35
    local dir = hrp.CFrame.LookVector
    local rotated = K.rotateVector(dir, angleOffset)
    local origin = hrp.Position + rotated * 2 + Vector3.new(0, 2, 0)

    local anchor = Instance.new("Part")
    anchor.Name = "KovakSlashVFX"
    anchor.Anchored = true anchor.CanCollide = false
    anchor.CanQuery = false anchor.CanTouch = false
    anchor.Transparency = 1
    anchor.Size = Vector3.new(0.1, 0.1, 0.1)
    anchor.CFrame = CFrame.new(origin, origin + rotated)
    anchor.Parent = workspace

    local a0 = Instance.new("Attachment") a0.Position = Vector3.new(0, 0, -2) a0.Parent = anchor
    local a1 = Instance.new("Attachment") a1.Position = Vector3.new(0, 0, 2) a1.Parent = anchor

    local trail = Instance.new("Trail")
    trail.Attachment0 = a0 trail.Attachment1 = a1
    trail.Color = VFX_COLOR
    trail.Lifetime = VFX_LIFETIME
    trail.MinLength = 0
    trail.LightEmission = 1
    trail.FaceCamera = true
    trail.Parent = anchor

    local pe = Instance.new("ParticleEmitter")
    pe.Texture = VFX_TEXTURE
    pe.Color = VFX_COLOR
    pe.Size = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 1.5),
        NumberSequenceKeypoint.new(1, 0),
    }
    pe.Lifetime = NumberRange.new(VFX_LIFETIME * 0.6, VFX_LIFETIME)
    pe.Rate = 0
    pe.Speed = NumberRange.new(8, 14)
    pe.SpreadAngle = Vector2.new(20, 20)
    pe.LightEmission = 0.8
    pe.Parent = anchor
    pe:Emit(24)

    local snd = Instance.new("Sound")
    snd.SoundId = "rbxassetid://" .. tostring(VFX_SOUND)
    snd.Volume = 0.6
    snd.PlaybackSpeed = 1 + math.random(-10, 10) / 100
    snd.Parent = anchor
    snd:Play()

    task.delay(VFX_LIFETIME + 0.2, function()
        if anchor then anchor:Destroy() end
    end)
end

local m1Conns = {}
local characterAddedConn = nil
local lastBroadcast = 0

function S.startBroadcast()
    if not K.canUse("EXECUTOR") then return end
    S.stopBroadcast()

    local function hook(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end

        if m1Conns[hum] then m1Conns[hum]:Disconnect() end
        m1Conns[hum] = hum.AnimationPlayed:Connect(function(track)
            if not track or not track.Animation then return end
            local id = tostring(track.Animation.AnimationId):match("%d+")
            if not id or not M1_IDS[id] then return end

            local now = tick()
            if now - lastBroadcast < 0.15 then return end
            lastBroadcast = now

            K.broadcastMessage("SUKUNA:" .. M1_IDS[id])
        end)
    end

    if K.LocalPlayer.Character then hook(K.LocalPlayer.Character) end
    characterAddedConn = K.LocalPlayer.CharacterAdded:Connect(function(c)
        task.wait(1)
        hook(c)
    end)
end

function S.stopBroadcast()
    for hum, conn in pairs(m1Conns) do
        if conn then conn:Disconnect() end
        m1Conns[hum] = nil
    end
    if characterAddedConn then characterAddedConn:Disconnect() characterAddedConn = nil end
end

function S.handleSukunaMessage(senderName, index)
    local senderTier = K.DETECTED_TIERS[senderName]
    if senderTier ~= "EXECUTOR" then return end

    local sender = K.Services.Players:FindFirstChild(senderName)
    if not sender or not sender.Character then return end

    spawnSlashVFX(sender.Character, tonumber(index) or 1)
end

function S.init()
    if K.canUse("EXECUTOR") and K.CFG.SukunaM1 then
        S.startBroadcast()
    end
    K.on("SUKUNA", S.handleSukunaMessage)
end

task.spawn(function()
    task.wait(2)
    S.init()
end)

return S