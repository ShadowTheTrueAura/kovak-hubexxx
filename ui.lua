-- Kovak HUB v18 - UI (WindUI + KeyValidator)

local K = shared.Kovak
if not K then return {} end

local uiOk, WindUI = pcall(function()
    local src = game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
    local build = loadstring(src)
    return build and build()
end)
if uiOk then
    WindUI = WindUI
else
    WindUI = nil
end
if not WindUI then
    K.notify("Kovak HUB", "Falha ao carregar UI", 3)
    return {}
end

local function keyValidator(enteredKey)
    if K.CLASS_KEYS[enteredKey] then
        K.KEY_CLASS = K.CLASS_KEYS[enteredKey]
        pcall(function() if writefile then writefile(K.KEY_FILE, enteredKey) end end)
        return true
    end
    return false
end

local DISCORD_INVITE = "https://discord.gg/324ZRneWac"

local function copyText(text, title, successMessage)
    local clipboard = setclipboard or toclipboard
    if not clipboard then
        WindUI:Notify({
            Title = title or "Área de transferência indisponível",
            Content = "Seu executor não oferece suporte para copiar texto.",
            Duration = 4,
            Icon = "x",
        })
        return false
    end

    local ok, err = pcall(clipboard, text)
    if not ok then
        WindUI:Notify({
            Title = "Não foi possível copiar",
            Content = tostring(err),
            Duration = 4,
            Icon = "x",
        })
        return false
    end

    WindUI:Notify({
        Title = title or "Copiado",
        Content = successMessage or "Texto copiado para a área de transferência.",
        Duration = 3,
        Icon = "check",
    })
    return true
end

pcall(function()
    if readfile and isfile and isfile(K.KEY_FILE) then
        local saved = readfile(K.KEY_FILE)
        if K.CLASS_KEYS[saved] then K.KEY_CLASS = K.CLASS_KEYS[saved] end
    end
end)

local Window = WindUI:CreateWindow({
    Title = "Kovak HUB",
    Icon = "crown",
    Author = "by [K]vk | v18",
    Folder = "KovakHUB",
    Size = UDim2.fromOffset(880, 740),
    Theme = "Dark",
    Transparent = true,
    Resizable = true,
    Background = "rbxassetid://134927494800983",
    BackgroundImageTransparency = 0.18,
    SideBarWidth = 230,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    KeySystem = {
        KeyValidator = keyValidator,
        Note = "Insira sua key de acesso",
        Thumbnail = {Image = "rbxassetid://114892148816182", Title = "Kovak HUB"},
        URL = DISCORD_INVITE,
        SaveKey = true,
    },
})

Window:SetToggleKey(Enum.KeyCode.RightShift)

WindUI:Popup({
    Title = "Kovak HUB",
    Icon = "crown",
    Content = "Classe: " .. (K.KEY_CLASS or "FREE") .. " | v18 | Aproveite!",
    Image = "rbxassetid://114892148816182",
    Buttons = {
        {
            Title = "Copiar Discord",
            Icon = "copy",
            Variant = "Primary",
            Callback = function()
                copyText(DISCORD_INVITE, "Discord", "Convite copiado!")
            end,
        },
        {Title = "Fechar", Variant = "Secondary", Callback = function() end},
    },
})

local hud = Instance.new("ScreenGui")
hud.Name = "KovakHUD"
hud.ResetOnSpawn = false hud.IgnoreGuiInset = true
hud.DisplayOrder = 10 hud.Parent = K.Services.CoreGui

local box = Instance.new("Frame")
box.Size = UDim2.new(0, 220, 0, 58)
box.Position = UDim2.new(1, -240, 0, 20)
box.BackgroundColor3 = Color3.fromRGB(12, 12, 20)
box.BackgroundTransparency = 0.1
box.BorderSizePixel = 0 box.Parent = hud
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)

local bs = Instance.new("UIStroke", box)
bs.Color = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80, 220, 255)
bs.Thickness = 2 bs.Transparency = 0.1
K.Services.TweenService:Create(bs, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.5}):Play()

local hudIcon = Instance.new("ImageLabel", box)
hudIcon.Size = UDim2.new(0, 28, 0, 28)
hudIcon.Position = UDim2.new(0, 12, 0, 15)
hudIcon.BackgroundTransparency = 1
hudIcon.Image = "rbxassetid://90176824669806"

local logo = Instance.new("TextLabel", box)
logo.Size = UDim2.new(1, -56, 0, 20)
logo.Position = UDim2.new(0, 46, 0, 6)
logo.BackgroundTransparency = 1
logo.Text = "Kovak HUB"
logo.TextColor3 = Color3.fromRGB(80, 220, 255)
logo.TextSize = 15 logo.Font = Enum.Font.GothamBold
logo.TextXAlignment = Enum.TextXAlignment.Left

local badge = Instance.new("TextLabel", box)
badge.Name = "Badge"
badge.Size = UDim2.new(0, 110, 0, 18)
badge.Position = UDim2.new(0, 46, 0, 32)
badge.BackgroundColor3 = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80, 220, 255)
badge.BackgroundTransparency = 0.7 badge.BorderSizePixel = 0
badge.Text = K.KEY_CLASS or "FREE"
badge.TextColor3 = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80, 220, 255)
badge.TextSize = 11 badge.Font = Enum.Font.GothamBold
Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)

local MainTab = Window:Tab({Title = "Principal", Icon = "home"})
local CombatTab = Window:Tab({Title = "Combate", Icon = "sword"})
local TechsTab = Window:Tab({Title = "Techs", Icon = "zap"})
local TrollTab = Window:Tab({Title = "Troll", Icon = "skull"})
local ExecTab = Window:Tab({Title = "Executor", Icon = "star"})
local DiscordTab = Window:Tab({Title = "Discord", Icon = "message-circle"})

local DiscordSection = DiscordTab:Section({Title = "Comunidade Kovak", Opened = true})
DiscordSection:Button({
    Title = "Copiar convite do Discord",
    Icon = "copy",
    Callback = function()
        copyText(DISCORD_INVITE, "Discord", "Convite copiado! Cole no navegador ou no Discord.")
    end,
})

local SupportSection = DiscordTab:Section({Title = "Ajuda e suporte", Opened = true})
local supportDescription = ""
SupportSection:Input({
    Title = "Descreva sua dúvida",
    Placeholder = "Não inclua senhas, keys ou outros dados privados",
    Callback = function(value)
        supportDescription = tostring(value or ""):sub(1, 300)
    end,
})
SupportSection:Button({
    Title = "Copiar mensagem para suporte",
    Icon = "message-square",
    Callback = function()
        local description = supportDescription
        if description == "" then
            description = "Preciso de ajuda com o Kovak HUB."
        end
        local message = table.concat({
            "Olá! Preciso de ajuda com o Kovak HUB.",
            "Usuário Roblox: " .. K.LocalPlayer.Name,
            "Classe: " .. (K.KEY_CLASS or "FREE"),
            "Dúvida: " .. description,
            "Não compartilhe senhas, keys ou informações privadas.",
        }, "\n")
        copyText(message, "Mensagem de suporte")
    end,
})

local SessionSection = DiscordTab:Section({Title = "Status local", Opened = true})
SessionSection:Button({
    Title = "Atualizar meu status",
    Icon = "activity",
    Callback = function()
        local fpsOk, fps = pcall(K.getFPS)
        local ping = K.getPing()
        local playerCount = #K.Services.Players:GetPlayers()
        local status = string.format(
            "%s | Classe %s | %d jogadores nesta sessão | %d ms | %s FPS",
            K.LocalPlayer.Name,
            K.KEY_CLASS or "FREE",
            playerCount,
            math.floor(ping),
            fpsOk and tostring(fps) or "N/D"
        )
        WindUI:Notify({
            Title = "Status da sessão",
            Content = status,
            Duration = 6,
            Icon = "activity",
        })
    end,
})

local tips = {
    "Dica: descreva o problema sem enviar senhas ou keys.",
    "Dica: inclua o que aconteceu e os passos para reproduzir.",
    "Dica: confira se o convite do Discord foi copiado corretamente.",
}
local currentTip = 0
DiscordSection:Button({
    Title = "Mostrar dica da comunidade",
    Icon = "lightbulb",
    Callback = function()
        currentTip = currentTip % #tips + 1
        WindUI:Notify({
            Title = "Dica " .. currentTip .. "/" .. #tips,
            Content = tips[currentTip],
            Duration = 5,
            Icon = "lightbulb",
        })
    end,
})

local MoveSection = MainTab:Section({Title = "Movimento", Opened = true})
MoveSection:Slider({Title = "Speed", Value = {Min = 0, Max = 1000, Default = 16}, Callback = function(v) K.CFG.Speed = v end})
MoveSection:Toggle({Title = "Enable Speed", Value = false, Callback = function(v) K.CFG.SpeedOn = v shared.Kovak.modules.movement.applySpeed() end})
MoveSection:Toggle({Title = "Infinite Jump", Value = false, Callback = function(v) K.CFG.InfJump = v shared.Kovak.modules.movement.toggleInfJump(v) end})
MoveSection:Toggle({Title = "Fly (joystick)", Value = false, Callback = function(v) K.CFG.Fly = v if v then shared.Kovak.modules.movement.startFly() else shared.Kovak.modules.movement.stopFly() end end})
MoveSection:Slider({Title = "Fly Speed", Value = {Min = 10, Max = 400, Default = 70}, Callback = function(v) K.CFG.FlySpeed = v end})
MoveSection:Toggle({Title = "Noclip", Value = false, Callback = function(v) K.CFG.Noclip = v shared.Kovak.modules.movement.toggleNoclip(v) end})
MoveSection:Toggle({Title = "Fullbright", Value = false, Callback = function(v) shared.Kovak.modules.movement.toggleFullbright(v) end})
MoveSection:Toggle({Title = "Auto Jump", Value = false, Callback = function(v) K.CFG.AutoJump = v shared.Kovak.modules.movement.toggleAutoJump(v) end})
MoveSection:Toggle({Title = "Bunny Hop", Value = false, Callback = function(v) K.CFG.BunnyHop = v shared.Kovak.modules.movement.toggleBunnyHop(v) end})
MoveSection:Toggle({Title = "FPS Boost", Value = false, Callback = function(v) shared.Kovak.modules.movement.toggleFPSBoost(v) end})
MoveSection:Button({Title = "Restaurar Movimento", Icon = "refresh-cw", Callback = function() shared.Kovak.modules.movement.stopAll() K.notify("Kovak HUB", "Movimento restaurado", 2) end})

local TP = MainTab:Section({Title = "Teleporte Secreto", Opened = false})
TP:Button({Title = "Black Box", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Black Box (Death Counter / Atomic Slash)") end})
TP:Button({Title = "Cyborg Arms", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Destructive Cyborg Arms (East Void)") end})
TP:Button({Title = "Mountain Opening", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Mountain Opening (North Boundary)") end})
TP:Button({Title = "Under Map", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Under Map (Tunnels)") end})

local AimSection = CombatTab:Section({Title = "Mira / Matar", Opened = true})
AimSection:Toggle({Title = "Kill Aura", Value = false, Callback = function(v) K.CFG.KillAura = v if v then shared.Kovak.modules.combat.startKillAura() else shared.Kovak.modules.combat.stopKillAura() end end})
AimSection:Slider({Title = "Aura Range", Value = {Min = 5, Max = 40, Default = 18}, Callback = function(v) K.CFG.AuraRange = v end})
AimSection:Toggle({Title = "Aimbot", Value = false, Callback = function(v) K.CFG.Aimbot = v if v then shared.Kovak.modules.combat.startAimbot() else shared.Kovak.modules.combat.stopAimbot() end end})
AimSection:Slider({Title = "Aimbot FOV", Value = {Min = 30, Max = 360, Default = 360}, Callback = function(v) K.CFG.AimbotFOV = v end})

local DefSection = CombatTab:Section({Title = "Defesa", Opened = true})
DefSection:Toggle({Title = "Auto Parry", Value = false, Callback = function(v) K.CFG.AutoParry = v if v then shared.Kovak.modules.combat.startAutoParry() else shared.Kovak.modules.combat.stopAutoParry() end end})
DefSection:Toggle({Title = "Auto Block", Value = false, Callback = function(v) K.CFG.AutoBlock = v if v then shared.Kovak.modules.combat.startAutoBlock() else shared.Kovak.modules.combat.stopAutoBlock() end end})
DefSection:Toggle({Title = "Auto Counter", Value = false, Callback = function(v) K.CFG.AutoCounter = v if v then shared.Kovak.modules.combat.startAutoCounter() else shared.Kovak.modules.combat.stopAutoCounter() end end})
DefSection:Toggle({Title = "Auto Evade", Value = false, Callback = function(v) K.CFG.AutoEvade = v if v then shared.Kovak.modules.combat.startAutoEvade() else shared.Kovak.modules.combat.stopAutoEvade() end end})
DefSection:Toggle({Title = "Instinto Superior (VIP+)", Value = false, Callback = function(v) K.CFG.Instinct = v if v then shared.Kovak.modules.combat.startInstinct() else shared.Kovak.modules.combat.stopInstinct() end end})
DefSection:Toggle({Title = "Auto Dodge", Value = false, Callback = function(v) K.CFG.AutoDodge = v if v then shared.Kovak.modules.combat.startAutoDodge() else shared.Kovak.modules.combat.stopAutoDodge() end end})
DefSection:Toggle({Title = "Anti-Counter", Value = false, Callback = function(v) K.CFG.AntiCounter = v if v then shared.Kovak.modules.combat.startAntiCounter() else shared.Kovak.modules.combat.stopAntiCounter() end end})

local OffSection = CombatTab:Section({Title = "Ataque", Opened = true})
OffSection:Button({Title = "Desligar Combate", Icon = "shield-off", Callback = function() shared.Kovak.modules.combat.stopAll() K.notify("Kovak HUB", "Recursos de combate desligados", 2) end})
OffSection:Toggle({Title = "Auto Combo", Value = false, Callback = function(v) K.CFG.AutoCombo = v if v then shared.Kovak.modules.combat.startAutoCombo() else shared.Kovak.modules.combat.stopAutoCombo() end end})
OffSection:Toggle({Title = "Hitbox Expander", Value = false, Callback = function(v) K.CFG.Hitbox = v shared.Kovak.modules.combat.toggleHitbox(v) end})
OffSection:Slider({Title = "Hitbox Size", Value = {Min = 2, Max = 30, Default = 10}, Callback = function(v) K.CFG.HitboxSize = v end})
OffSection:Toggle({Title = "Underground", Value = false, Callback = function(v) K.CFG.Underground = v if v then shared.Kovak.modules.combat.startUnderground() else shared.Kovak.modules.combat.stopUnderground() end end})
OffSection:Slider({Title = "Underground Depth", Value = {Min = 5, Max = 20, Default = 8}, Callback = function(v) K.CFG.UndergroundDepth = v end})
OffSection:Toggle({Title = "Under Enemy", Value = false, Callback = function(v) K.CFG.UnderEnemy = v if v then shared.Kovak.modules.combat.startUnderEnemy() else shared.Kovak.modules.combat.stopUnderEnemy() end end})
OffSection:Slider({Title = "Under Distance", Value = {Min = 3, Max = 15, Default = 6}, Callback = function(v) K.CFG.UnderDist = v end})
OffSection:Toggle({Title = "Auto Kill", Value = false, Callback = function(v) K.CFG.AutoKill = v if v then shared.Kovak.modules.combat.startAutoKill() else shared.Kovak.modules.combat.stopAutoKill() end end})
OffSection:Toggle({Title = "Dash TP", Value = false, Callback = function(v) K.CFG.DashTP = v if v then shared.Kovak.modules.combat.startDashTP() else shared.Kovak.modules.combat.stopDashTP() end end})
OffSection:Toggle({Title = "Auto Ult", Value = false, Callback = function(v) K.CFG.AutoUlt = v if v then shared.Kovak.modules.combat.startAutoUlt() else shared.Kovak.modules.combat.stopAutoUlt() end end})
OffSection:Toggle({Title = "Instant Downslam", Value = false, Callback = function(v) K.CFG.InstantDownslam = v if v then shared.Kovak.modules.combat.startInstantDownslam() else shared.Kovak.modules.combat.stopInstantDownslam() end end})
OffSection:Toggle({Title = "Aerial Uppercut", Value = false, Callback = function(v) K.CFG.AerialUppercut = v if v then shared.Kovak.modules.combat.startAerialUppercut() else shared.Kovak.modules.combat.stopAerialUppercut() end end})
OffSection:Toggle({Title = "M1 Punish", Value = false, Callback = function(v) K.CFG.M1Punish = v if v then shared.Kovak.modules.combat.startM1Punish() else shared.Kovak.modules.combat.stopM1Punish() end end})
OffSection:Toggle({Title = "M1 Hold", Value = false, Callback = function(v) K.CFG.M1Hold = v if v then shared.Kovak.modules.combat.startM1Hold() else shared.Kovak.modules.combat.stopM1Hold() end end})
OffSection:Toggle({Title = "Auto Rotation", Value = false, Callback = function(v) K.CFG.AutoRotation = v if v then shared.Kovak.modules.combat.startAutoRotation() else shared.Kovak.modules.combat.stopAutoRotation() end end})

local TechsSection = TechsTab:Section({Title = "Técnicas de Dash", Opened = true})
TechsSection:Button({Title = "Oreo", Icon = "zap", Callback = function() shared.Kovak.modules.techs.Oreo() end})
TechsSection:Button({Title = "K1NG", Icon = "crown", Callback = function() shared.Kovak.modules.techs.King() end})
TechsSection:Button({Title = "Supa", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Supa() end})
TechsSection:Button({Title = "Loop Dash", Icon = "repeat", Callback = function() shared.Kovak.modules.techs.LoopDash() end})
TechsSection:Button({Title = "Micro Dash", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Micro() end})
TechsSection:Button({Title = "Backdash Cancel", Icon = "undo", Callback = function() shared.Kovak.modules.techs.Backdash() end})
TechsSection:Button({Title = "Twisted Dash", Icon = "tornado", Callback = function() shared.Kovak.modules.techs.Twisted() end})
TechsSection:Button({Title = "Uppercut Dash", Icon = "arrow-up", Callback = function() shared.Kovak.modules.techs.Uppercut() end})
TechsSection:Button({Title = "Kiba Tech", Icon = "flame", Callback = function() shared.Kovak.modules.techs.Kiba() end})
TechsSection:Button({Title = "Humbled Tech", Icon = "fist", Callback = function() shared.Kovak.modules.techs.Humbled() end})
TechsSection:Button({Title = "Instant Lee", Icon = "zap", Callback = function() shared.Kovak.modules.techs.InstantLee() end})
TechsSection:Button({Title = "Instant Lethal", Icon = "skull", Callback = function() shared.Kovak.modules.techs.InstantLethal() end})
TechsSection:Button({Title = "Shift Lock Loop", Icon = "lock", Callback = function() shared.Kovak.modules.techs.ShiftLockLoop() end})
TechsSection:Button({Title = "True M1 Reset", Icon = "refresh-cw", Callback = function() shared.Kovak.modules.techs.TrueM1Reset() end})

if K.canUse("PREMIUM") then
    local TS = TrollTab:Section({Title = "Controle", Opened = true})
    local tgt
    TS:Input({Title = "Alvo", Placeholder = "Nome", Callback = function(txt) tgt = txt end})
    local function getT() return K.Services.Players:FindFirstChild(tgt) end
    TS:Button({Title = "Explode", Icon = "bomb", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.explodePlayer(p) end end})
    TS:Button({Title = "Kill", Icon = "skull", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.killPlayer(p) end end})
    TS:Button({Title = "Jumpscare", Icon = "ghost", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.jumpscarePlayer(p) end end})
    TS:Button({Title = "Bring", Icon = "magnet", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.bringPlayer(p) end end})
    TS:Button({Title = "Freeze", Icon = "snowflake", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.freezePlayer(p) end end})
    TS:Button({Title = "Spinbot", Icon = "rotate-cw", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.spinbotPlayer(p) end end})
    TS:Button({Title = "Fling", Icon = "arrow-up", Callback = function() local p = getT() if p then shared.Kovak.modules.troll.flingPlayer(p) end end})
end

if K.canUse("ADMIN") then
    local AS = TrollTab:Section({Title = "Admin", Opened = true})
    local at
    AS:Input({Title = "Alvo", Placeholder = "Nome", Callback = function(txt) at = txt end})
    AS:Button({Title = "Orbit", Icon = "rotate-cw", Callback = function() local p = K.Services.Players:FindFirstChild(at) if p then shared.Kovak.modules.troll.orbitPlayer(p) end end})
    AS:Button({Title = "Trashcan", Icon = "trash-2", Callback = function() local p = K.Services.Players:FindFirstChild(at) if p then shared.Kovak.modules.troll.trashcanPlayer(p) end end})
end

if K.canUse("EXECUTOR") then
    local ES = ExecTab:Section({Title = "Poderes Divinos", Opened = true})
    ES:Button({Title = "Animações Divinas", Icon = "sparkles", Callback = function() shared.Kovak.modules.executor.startExecutorAnims() end})
    ES:Button({Title = "Invisibilidade Real", Icon = "eye-off", Callback = function() shared.Kovak.modules.executor.startRealInvis(true) end})
    ES:Button({Title = "Instinto Permanente", Icon = "shield", Callback = function() shared.Kovak.modules.executor.enablePermanentInstinct() end})

    ES:Toggle({
        Title = "Cortes do Sukuna (M1)",
        Value = false,
        Callback = function(v)
            K.CFG.SukunaM1 = v
            if v then
                shared.Kovak.modules.sukuna.startBroadcast()
            else
                shared.Kovak.modules.sukuna.stopBroadcast()
            end
        end
    })

    local et
    ES:Input({Title = "Alvo", Placeholder = "Nome", Callback = function(txt) et = txt end})
    ES:Button({Title = "Rainbow", Icon = "palette", Callback = function() local p = K.Services.Players:FindFirstChild(et) if p then shared.Kovak.modules.troll.rainbowPlayer(p) end end})
end

-- ==================== PREVIEW PARA FREE ====================
if not K.KEY_CLASS or K.KEY_CLASS == "FREE" then
    local PreviewMod = shared.Kovak.modules.preview
    if PreviewMod and PreviewMod.createPreviewTab then
        pcall(function()
            PreviewMod.createPreviewTab(Window, WindUI)
        end)
    end
end

K.notify("Kovak HUB", "UI carregada | " .. (K.KEY_CLASS or "FREE"), 5)