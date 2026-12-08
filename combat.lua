-- Kovak HUB v18 - Combat
-- Sistema completo de combate.

local K = shared.Kovak
if not K then return {} end
local S = {}

local function isAttackTrack(track)
    if not track or not track.Animation then return false end
    local animation = track.Animation
    local name = tostring(animation.Name or ""):lower()
    if name:find("punch") or name:find("m1") or name:find("attack")
        or name:find("ultimate") or name:find("counter") then
        return true
    end
    local id = tostring(animation.AnimationId or "")
    if K.UPPERCUT_ANIMS and K.UPPERCUT_ANIMS[id] then return true end
    if K.LETHAL_ANIMS and K.LETHAL_ANIMS[id] then return true end
    return false
end

local function getBestTarget(mode, range)
    if mode == "Lowest HP" then return K.getLowestHpEnemy(range) end
    if mode == "Highest HP" then return K.getHighestHpEnemy(range) end
    if mode == "Farthest" then return K.getFarthestEnemy(range) end
    if mode == "Priority" then return K.getPriorityTarget(range) end
    return K.closestEnemy(range)
end

local auraConn = nil
function S.startKillAura()
    if auraConn then auraConn:Disconnect() end
    auraConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.KillAura then return end
        local my = K.getHRP() if not my then return end
        local e = K.getEnemiesInRange(K.CFG.AuraRange)
        if #e == 0 then return end
        local t = e[1]
        my.CFrame = CFrame.new(t.hrp.Position + (t.hrp.Position - my.Position).Unit * 2, t.hrp.Position)
        task.wait(0.02)
        K.m1()
    end)
end
function S.stopKillAura() if auraConn then auraConn:Disconnect() auraConn = nil end end

local aimConn = nil
function S.startAimbot()
    if aimConn then aimConn:Disconnect() end
    aimConn = K.Services.RunService.RenderStepped:Connect(function()
        if not K.CFG.Aimbot then return end
        local cam = K.Services.Workspace.CurrentCamera if not cam then return end
        local t = getBestTarget(K.CFG.AimbotMode or "Closest", K.CFG.AimbotFOV or 360)
        if t then cam.CFrame = CFrame.new(cam.CFrame.Position, t.hrp.Position) end
    end)
end
function S.stopAimbot() if aimConn then aimConn:Disconnect() aimConn = nil end end

local parryConn = nil
function S.startAutoParry()
    if parryConn then parryConn:Disconnect() end
    parryConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoParry then return end
        for _, e in ipairs(K.getEnemiesInRange(12)) do
            local an = e.char:FindFirstChild("Animator")
            if an then for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                if isAttackTrack(tr) then
                    K.key(Enum.KeyCode.F) task.wait(0.05) break
                end
            end end
        end
    end)
end
function S.stopAutoParry() if parryConn then parryConn:Disconnect() parryConn = nil end end

local blockConn = nil
function S.startAutoBlock()
    if blockConn then blockConn:Disconnect() end
    blockConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoBlock then return end
        if K.closestEnemy(15) then
            pcall(function() K.Services.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game) end)
        end
    end)
end
function S.stopAutoBlock() if blockConn then blockConn:Disconnect() blockConn = nil end end

local counterConn = nil
function S.startAutoCounter()
    if counterConn then counterConn:Disconnect() end
    counterConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCounter then return end
        if K.closestEnemy(10) then K.m1() task.wait(0.1) end
    end)
end
function S.stopAutoCounter() if counterConn then counterConn:Disconnect() counterConn = nil end end

local evadeConn = nil
function S.startAutoEvade()
    if evadeConn then evadeConn:Disconnect() end
    evadeConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoEvade then return end
        for _, e in ipairs(K.getEnemiesInRange(K.CFG.EvadeRange or 8)) do
            local an = e.char:FindFirstChild("Animator")
            if an then for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                if isAttackTrack(tr) then
                    K.key(Enum.KeyCode.Q) task.wait(0.15) break
                end
            end end
        end
    end)
end
function S.stopAutoEvade() if evadeConn then evadeConn:Disconnect() evadeConn = nil end end

local instinctConn = nil
function S.startInstinct()
    if instinctConn then instinctConn:Disconnect() end
    instinctConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Instinct then return end
        for _, e in ipairs(K.getEnemiesInRange(20)) do
            local an = e.char:FindFirstChild("Animator")
            if an then for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                if isAttackTrack(tr) then
                    local my = K.getHRP()
                    if my then
                        local d = (my.Position - e.hrp.Position).Unit
                        local perp = d:Cross(Vector3.new(0, 1, 0)).Unit
                        my.CFrame = my.CFrame + perp * 8
                        K.key(Enum.KeyCode.Q) task.wait(0.08)
                    end
                    break
                end
            end end
        end
    end)
end
function S.stopInstinct() if instinctConn then instinctConn:Disconnect() instinctConn = nil end end

local comboConn = nil
function S.startAutoCombo()
    if comboConn then comboConn:Disconnect() end
    comboConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCombo then return end
        local my = K.getHRP() local e = K.closestEnemy(9)
        if not my or not e then return end
        my.CFrame = CFrame.new(e.hrp.Position - e.hrp.CFrame.LookVector * 3 + Vector3.new(0, 2, 0), e.hrp.Position)
        task.wait(0.04)
        for _ = 1, 3 do K.m1() task.wait(0.18) end
        K.holdM1(0.3) task.wait(0.2)
    end)
end
function S.stopAutoCombo() if comboConn then comboConn:Disconnect() comboConn = nil end end

local hitboxConn = nil
local hitboxRestore = {}
function S.toggleHitbox(on)
    if hitboxConn then hitboxConn:Disconnect() hitboxConn = nil end
    if not on then
        for p, original in pairs(hitboxRestore) do
            if p and p.Parent then
                p.Size = original.Size
                p.Transparency = original.Transparency
                p.CanCollide = original.CanCollide
            end
        end
        hitboxRestore = {}
        return
    end
    hitboxConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Hitbox then return end
        for _, e in ipairs(K.getEnemiesInRange(500)) do
            for _, p in ipairs(e.char:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    if not hitboxRestore[p] then
                        hitboxRestore[p] = {
                            Size = p.Size,
                            Transparency = p.Transparency,
                            CanCollide = p.CanCollide,
                        }
                    end
                    p.Size = Vector3.new(K.CFG.HitboxSize, K.CFG.HitboxSize, K.CFG.HitboxSize)
                    p.Transparency = 0.4 p.CanCollide = false
                end
            end
        end
    end)
end

local desyncConn = nil
function S.toggleDesync(on)
    if desyncConn then desyncConn:Disconnect() desyncConn = nil end
    if not on then
        local c = K.LocalPlayer.Character
        if c then for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 0 p.CanCollide = true end
        end end
        return
    end
    desyncConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Desync then return end
        local c = K.LocalPlayer.Character if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 1 p.CanCollide = false end
        end
    end)
end

local underBP = nil
local underConn = nil
function S.startUnderEnemy()
    if underBP then underBP:Destroy() end
    if underConn then underConn:Disconnect() end
    local my = K.getHRP() if not my then return end
    underBP = Instance.new("BodyPosition")
    underBP.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    underBP.D = 900 underBP.P = 15000 underBP.Parent = my
    underConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.UnderEnemy then
            if underBP then underBP:Destroy() underBP = nil end
            if underConn then underConn:Disconnect() underConn = nil end
            return
        end
        local e = K.closestEnemy(70) if not e then return end
        local base = e.hrp.Position
        underBP.Position = Vector3.new(base.X, base.Y - K.CFG.UnderDist, base.Z)
    end)
end
function S.stopUnderEnemy()
    if underBP then underBP:Destroy() underBP = nil end
    if underConn then underConn:Disconnect() underConn = nil end
end

local undergroundBP = nil
local undergroundConn = nil
function S.startUnderground()
    if undergroundBP then undergroundBP:Destroy() end
    if undergroundConn then undergroundConn:Disconnect() end
    K.disableVoid()
    local my = K.getHRP() if not my then return end
    undergroundBP = Instance.new("BodyPosition")
    undergroundBP.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    undergroundBP.D = 900 undergroundBP.P = 15000 undergroundBP.Parent = my
    undergroundConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Underground then
            if undergroundBP then undergroundBP:Destroy() undergroundBP = nil end
            if undergroundConn then undergroundConn:Disconnect() undergroundConn = nil end
            K.enableVoid() return
        end
        local e = K.closestEnemy(70) if not e then return end
        undergroundBP.Position = Vector3.new(e.hrp.Position.X, e.hrp.Position.Y - K.CFG.UndergroundDepth, e.hrp.Position.Z)
    end)
end
function S.stopUnderground()
    if undergroundBP then undergroundBP:Destroy() undergroundBP = nil end
    if undergroundConn then undergroundConn:Disconnect() undergroundConn = nil end
    K.enableVoid()
end

local farmConn = nil
function S.startAutoFarm()
    if farmConn then farmConn:Disconnect() end
    farmConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoFarm then return end
        local my = K.getHRP() if not my then return end
        local target = K.CFG.AutoFarmMode == "Lowest HP" and K.getLowestHpEnemy(100) or K.closestEnemy(100)
        if not target then return end
        local base = target.hrp.Position
        if K.CFG.AutoFarmBehind then base = base - target.hrp.CFrame.LookVector * 3 end
        my.CFrame = CFrame.new(Vector3.new(base.X, base.Y - K.CFG.AutoFarmDepth, base.Z), base)
        if K.CFG.AutoFarmInvis then
            for _, p in ipairs(K.LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") then p.Transparency = 1 end
            end
        end
        task.wait(0.05) K.m1()
    end)
end
function S.stopAutoFarm() if farmConn then farmConn:Disconnect() farmConn = nil end end

local autoKillConn = nil
function S.startAutoKill()
    if autoKillConn then autoKillConn:Disconnect() end
    autoKillConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoKill then return end
        local my = K.getHRP() if not my then return end
        local t = K.closestEnemy(K.CFG.AutoKillRange)
        if t then
            my.CFrame = CFrame.new(t.hrp.Position + Vector3.new(0, 2, 0), t.hrp.Position)
            task.wait(0.05) K.m1() task.wait(0.15)
        end
    end)
end
function S.stopAutoKill() if autoKillConn then autoKillConn:Disconnect() autoKillConn = nil end end

local dashTPConn = nil
function S.startDashTP()
    if dashTPConn then dashTPConn:Disconnect() end
    dashTPConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.DashTP then return end
        local t = K.closestEnemy(100)
        if t then
            local bp = Instance.new("BodyPosition")
            bp.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bp.Position = t.hrp.Position bp.Parent = K.getHRP()
            task.delay(0.1, function() bp:Destroy() end)
        end
    end)
end
function S.stopDashTP() if dashTPConn then dashTPConn:Disconnect() dashTPConn = nil end end

local ultConn = nil
function S.startAutoUlt()
    if ultConn then ultConn:Disconnect() end
    ultConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoUlt then return end
        if K.closestEnemy(20) then K.key(Enum.KeyCode.G) task.wait(1) end
    end)
end
function S.stopAutoUlt() if ultConn then ultConn:Disconnect() ultConn = nil end end

local awakenConn = nil
function S.startAutoAwakening()
    if awakenConn then awakenConn:Disconnect() end
    awakenConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoAwakening then return end
        if K.closestEnemy(15) then K.key(Enum.KeyCode.Y) task.wait(1.5) end
    end)
end
function S.stopAutoAwakening() if awakenConn then awakenConn:Disconnect() awakenConn = nil end end

local downslamConn = nil
function S.startInstantDownslam()
    if downslamConn then downslamConn:Disconnect() end
    downslamConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.InstantDownslam then return end
        for _, e in ipairs(K.getEnemiesInRange(15)) do
            local h = e.hum
            if h and (h:GetState() == Enum.HumanoidStateType.Ragdoll or h:GetState() == Enum.HumanoidStateType.FallingDown) then
                K.key(Enum.KeyCode.G) task.wait(0.1)
            end
        end
    end)
end
function S.stopInstantDownslam() if downslamConn then downslamConn:Disconnect() downslamConn = nil end end

local uppercutConn = nil
function S.startAerialUppercut()
    if uppercutConn then uppercutConn:Disconnect() end
    uppercutConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AerialUppercut then return end
        local e = K.closestEnemy(10)
        if e and e.hum:GetState() == Enum.HumanoidStateType.Freefall then
            K.m1() task.wait(0.1)
        end
    end)
end
function S.stopAerialUppercut() if uppercutConn then uppercutConn:Disconnect() uppercutConn = nil end end

local punishConn = nil
function S.startM1Punish()
    if punishConn then punishConn:Disconnect() end
    punishConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.M1Punish then return end
        local e = K.closestEnemy(10)
        if e and e.hum:GetState() == Enum.HumanoidStateType.Ragdoll then K.m1() task.wait(0.1) end
    end)
end
function S.stopM1Punish() if punishConn then punishConn:Disconnect() punishConn = nil end end

local m1holdConn = nil
function S.startM1Hold()
    if m1holdConn then m1holdConn:Disconnect() end
    m1holdConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.M1Hold then return end
        if K.closestEnemy(10) then K.holdM1(0.5) task.wait(0.2) end
    end)
end
function S.stopM1Hold() if m1holdConn then m1holdConn:Disconnect() m1holdConn = nil end end

local rotationConn = nil
function S.startAutoRotation()
    if rotationConn then rotationConn:Disconnect() end
    rotationConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoRotation then return end
        local my = K.getHRP() local e = K.closestEnemy(10)
        if my and e then my.CFrame = CFrame.new(my.Position, e.hrp.Position) end
    end)
end
function S.stopAutoRotation() if rotationConn then rotationConn:Disconnect() rotationConn = nil end end

local dodgeConn = nil
function S.startAutoDodge()
    if dodgeConn then dodgeConn:Disconnect() end
    dodgeConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoDodge then return end
        for _, e in ipairs(K.getEnemiesInRange(15)) do
            local an = e.char:FindFirstChild("Animator")
            if an then for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                if isAttackTrack(tr) then
                    K.key(Enum.KeyCode.Q) task.wait(0.1) break
                end
            end end
        end
    end)
end
function S.stopAutoDodge() if dodgeConn then dodgeConn:Disconnect() dodgeConn = nil end end

local skillConn = nil
function S.startAutoSkill()
    if skillConn then skillConn:Disconnect() end
    skillConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoSkill then return end
        if K.closestEnemy(15) then K.key(Enum.KeyCode.E) task.wait(0.5) end
    end)
end
function S.stopAutoSkill() if skillConn then skillConn:Disconnect() skillConn = nil end end

local antiCounterConn = nil
function S.startAntiCounter()
    if antiCounterConn then antiCounterConn:Disconnect() end
    antiCounterConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AntiCounter then return end
        for _, e in ipairs(K.getEnemiesInRange(10)) do
            local an = e.char:FindFirstChild("Animator")
            if an then for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                if isAttackTrack(tr) then
                    K.key(Enum.KeyCode.Q) task.wait(0.15) break
                end
            end end
        end
    end)
end
function S.stopAntiCounter() if antiCounterConn then antiCounterConn:Disconnect() antiCounterConn = nil end end

function S.stopAll()
    S.stopKillAura()
    S.stopAimbot()
    S.stopAutoParry()
    S.stopAutoBlock()
    S.stopAutoCounter()
    S.stopAutoEvade()
    S.stopInstinct()
    S.stopAutoCombo()
    S.toggleHitbox(false)
    S.stopUnderground()
    S.stopUnderEnemy()
    S.stopAutoFarm()
    S.stopAutoKill()
    S.stopDashTP()
    S.stopAutoUlt()
    S.stopAutoAwakening()
    S.stopInstantDownslam()
    S.stopAerialUppercut()
    S.stopM1Punish()
    S.stopM1Hold()
    S.stopAutoRotation()
    S.stopAutoDodge()
    S.stopAutoSkill()
    S.stopAntiCounter()
    K.CFG.KillAura = false
    K.CFG.Aimbot = false
    K.CFG.AutoParry = false
    K.CFG.AutoBlock = false
    K.CFG.AutoCounter = false
    K.CFG.AutoEvade = false
    K.CFG.Instinct = false
    K.CFG.AutoCombo = false
    K.CFG.Hitbox = false
    K.CFG.Underground = false
    K.CFG.UnderEnemy = false
    K.CFG.AutoKill = false
    K.CFG.DashTP = false
    K.CFG.AutoUlt = false
    K.CFG.InstantDownslam = false
    K.CFG.AerialUppercut = false
    K.CFG.M1Punish = false
    K.CFG.M1Hold = false
    K.CFG.AutoRotation = false
    K.CFG.AutoDodge = false
    K.CFG.AntiCounter = false
end

return S