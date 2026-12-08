-- Kovak HUB v18 - Preview
-- Sistema de preview para usuários FREE.
-- Mostra todas as features bloqueadas por classe com cadeado e CTA pro Discord.
-- Se o usuário tiver uma key de classe superior, o tab não aparece.

local K = shared.Kovak
if not K then return {} end
local S = {}

local DISCORD_URL = "https://discord.gg/324ZRneWac"

-- Lista completa de features bloqueadas com classe necessária
local LOCKED_FEATURES = {
    -- PREMIUM
    {name = "Hitbox Expander", desc = "Expande a hitbox dos inimigos pra facilitar acerto", tier = "PREMIUM"},
    {name = "Desync", desc = "Fica invisível e ataca de qualquer lugar do mapa", tier = "PREMIUM"},
    {name = "Underground", desc = "Ataca por baixo do mapa, ninguém te acerta", tier = "PREMIUM"},
    {name = "Under Enemy", desc = "Posiciona automaticamente embaixo do alvo", tier = "PREMIUM"},
    {name = "Auto Farm", desc = "Mata todos os inimigos próximos automaticamente", tier = "PREMIUM"},
    {name = "Techs (14 técnicas)", desc = "Oreo, King, Supa, Loop, Micro, Twisted, Uppercut, Kiba, Humbled, Instant Lee, Instant Lethal, Shift Lock Loop, M1 Reset, Backdash Cancel", tier = "PREMIUM"},
    {name = "Troll: Explode", desc = "Explode o alvo (só classes menores)", tier = "PREMIUM"},
    {name = "Troll: Kill", desc = "Mata o alvo instantaneamente", tier = "PREMIUM"},
    {name = "Troll: Jumpscare", desc = "Assusta o alvo com imagem", tier = "PREMIUM"},
    {name = "Troll: Freeze", desc = "Congela o alvo por 3 segundos", tier = "PREMIUM"},
    {name = "Troll: Spinbot", desc = "Gira o alvo a 45 graus por frame", tier = "PREMIUM"},
    {name = "Troll: Fling", desc = "Arremessa o alvo pelo mapa", tier = "PREMIUM"},

    -- VIP
    {name = "Instinto Superior", desc = "Auto-esquiva de CADA ataque inimigo no mesmo frame", tier = "VIP"},

    -- ADMIN
    {name = "Orbit Player", desc = "Gira o alvo a 30 graus por frame", tier = "ADMIN"},
    {name = "Trashcan Player", desc = "Teletransporta o alvo pro void (0, 500, 0)", tier = "ADMIN"},
    {name = "Rainbow Player", desc = "Pinta o alvo com arco-íris por 8 segundos", tier = "ADMIN"},

    -- EXECUTOR
    {name = "Animações Divinas", desc = "Walk, fly e idle divinos que TODOS veem", tier = "EXECUTOR"},
    {name = "Invisibilidade Real", desc = "Invisibilidade total (não só visual)", tier = "EXECUTOR"},
    {name = "Cortes do Sukuna", desc = "VFX de corte customizado no M1 (só usuários do script veem)", tier = "EXECUTOR"},
    {name = "Instinto Permanente", desc = "Instinto Superior sempre ligado, sem toggle", tier = "EXECUTOR"},
}

-- ==================== POPUP DE FEATURE BLOQUEADA ====================
function S.showLockedPopup(featureName, requiredTier, windui)
    if not windui then return end
    windui:Popup({
        Title = "🔒 " .. featureName,
        Icon = "lock",
        Content = "Este recurso exige a classe " .. requiredTier .. ".\n\nEntre no nosso Discord para desbloquear:\n" .. DISCORD_URL,
        Image = "rbxassetid://114892148816182",
        Buttons = {
            {
                Title = "Copiar Discord",
                Icon = "copy",
                Variant = "Primary",
                Callback = function()
                    pcall(function()
                        local c = setclipboard or toclipboard
                        if c then c(DISCORD_URL) end
                    end)
                    windui:Notify({
                        Title = "Copiado!",
                        Content = "Link do Discord copiado. Cole no navegador ou no app.",
                        Duration = 4,
                        Icon = "check"
                    })
                end
            },
            {
                Title = "Redeem Key",
                Icon = "key",
                Variant = "Secondary",
                Callback = function()
                    S.showKeyInput(windui)
                end
            },
            {
                Title = "Fechar",
                Variant = "Secondary",
                Callback = function() end
            }
        }
    })
end

-- ==================== INPUT DE KEY ====================
function S.showKeyInput(windui)
    local gui = Instance.new("ScreenGui")
    gui.Name = "KovakKeyRedeem"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 100
    gui.Parent = K.Services.CoreGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0.5
    bg.BorderSizePixel = 0
    bg.Parent = gui

    local card = Instance.new("Frame")
    card.Size = UDim2.new(0, 420, 0, 260)
    card.Position = UDim2.new(0.5, -210, 0.5, -130)
    card.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    card.BorderSizePixel = 0
    card.Parent = bg
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(80, 220, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0.2

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -60, 0, 36)
    title.Position = UDim2.new(0, 20, 0, 18)
    title.BackgroundTransparency = 1
    title.Text = "🔑 Redeem Key"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.TextSize = 22
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -40, 0, 36)
    desc.Position = UDim2.new(0, 20, 0, 60)
    desc.BackgroundTransparency = 1
    desc.Text = "Cole a key que você recebeu no Discord:"
    desc.TextColor3 = Color3.fromRGB(180, 180, 200)
    desc.TextSize = 14
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.TextWrapped = true
    desc.Parent = card

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(1, -40, 0, 44)
    input.Position = UDim2.new(0, 20, 0, 104)
    input.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    input.BorderSizePixel = 0
    input.PlaceholderText = "Sua key..."
    input.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
    input.Text = ""
    input.TextColor3 = Color3.new(1, 1, 1)
    input.TextSize = 16
    input.Font = Enum.Font.Gotham
    input.TextXAlignment = Enum.TextXAlignment.Left
    input.ClearTextOnFocus = false
    input.Parent = card
    Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

    local pad = Instance.new("UIPadding", input)
    pad.PaddingLeft = UDim.new(0, 12)

    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(1, -40, 0, 44)
    submit.Position = UDim2.new(0, 20, 0, 164)
    submit.BackgroundColor3 = Color3.fromRGB(80, 220, 255)
    submit.BorderSizePixel = 0
    submit.Text = "Desbloquear"
    submit.TextColor3 = Color3.fromRGB(8, 8, 14)
    submit.TextSize = 16
    submit.Font = Enum.Font.GothamBold
    submit.AutoButtonColor = false
    submit.Parent = card
    Instance.new("UICorner", submit).CornerRadius = UDim.new(0, 8)

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 32, 0, 32)
    close.Position = UDim2.new(1, -44, 0, 12)
    close.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
    close.BorderSizePixel = 0
    close.Text = "✕"
    close.TextColor3 = Color3.new(1, 1, 1)
    close.TextSize = 16
    close.Font = Enum.Font.GothamBold
    close.Parent = card
    Instance.new("UICorner", close).CornerRadius = UDim.new(1, 0)

    close.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)

    input.Focused:Connect(function()
        stroke.Color = Color3.fromRGB(100, 235, 255)
        stroke.Thickness = 3
    end)

    input.FocusLost:Connect(function()
        stroke.Color = Color3.fromRGB(80, 220, 255)
        stroke.Thickness = 2
    end)

    local function tryRedeem()
        local typed = input.Text
        local cls = K.CLASS_KEYS[typed]
        if cls then
            K.KEY_CLASS = cls
            pcall(function()
                if writefile then writefile(K.KEY_FILE, typed) end
            end)
            gui:Destroy()
            windui:Notify({
                Title = "Key aceita!",
                Content = "Classe: " .. cls .. ". Reinicie o script (execute o loader novamente) para aplicar.",
                Duration = 6,
                Icon = "check"
            })
        else
            input.Text = ""
            input.PlaceholderText = "Key inválida! Tente novamente."
            input.PlaceholderColor3 = Color3.fromRGB(255, 80, 80)
            -- shake
            local orig = card.Position
            task.spawn(function()
                for _ = 1, 6 do
                    card.Position = orig + UDim2.new(0, math.random(-8, 8), 0, 0)
                    task.wait(0.03)
                end
                card.Position = orig
            end)
        end
    end

    submit.MouseButton1Click:Connect(tryRedeem)
    input.FocusLost:Connect(function(enterPressed)
        if enterPressed then tryRedeem() end
    end)
end

-- ==================== TAB DE PREVIEW ====================
function S.createPreviewTab(window, windui)
    if not window or not windui then return end

    local tab = window:Tab({Title = "Premium Preview", Icon = "lock"})

    -- Header
    local headerSection = tab:Section({Title = "🔒 Recursos bloqueados", Opened = true})

    headerSection:Paragraph({
        Title = "O que você está perdendo",
        Desc = "Esses recursos estão disponíveis nas classes PREMIUM, VIP, ADMIN e EXECUTOR. Para desbloquear, entre no Discord: " .. DISCORD_URL
    })

    -- Botão copiar Discord
    headerSection:Button({
        Title = "📋 Copiar convite do Discord",
        Icon = "copy",
        Callback = function()
            pcall(function()
                local c = setclipboard or toclipboard
                if c then c(DISCORD_URL) end
            end)
            windui:Notify({
                Title = "Copiado!",
                Content = "Link do Discord copiado. Cole no navegador ou no app.",
                Duration = 4,
                Icon = "check"
            })
        end
    })

    -- Botão Redeem Key direto no tab
    headerSection:Button({
        Title = "🔑 Já tenho uma key",
        Icon = "key",
        Callback = function()
            S.showKeyInput(windui)
        end
    })

    -- Separar features por classe
    local byTier = {PREMIUM = {}, VIP = {}, ADMIN = {}, EXECUTOR = {}}
    for _, f in ipairs(LOCKED_FEATURES) do
        if byTier[f.tier] then
            table.insert(byTier[f.tier], f)
        end
    end

    local tierLabels = {
        PREMIUM = "💜 PREMIUM (desbloqueia tudo de combate + techs + troll básico)",
        VIP = "💛 VIP (instinto superior)",
        ADMIN = "❤️ ADMIN (controle total de jogadores)",
        EXECUTOR = "💎 EXECUTOR (poderes divinos)",
    }

    local tierOrder = {"PREMIUM", "VIP", "ADMIN", "EXECUTOR"}
    for _, tier in ipairs(tierOrder) do
        local features = byTier[tier]
        if #features > 0 then
            local section = tab:Section({Title = tierLabels[tier], Opened = false})
            for _, f in ipairs(features) do
                section:Button({
                    Title = "🔒 " .. f.name .. "  [" .. tier .. "]",
                    Desc = f.desc,
                    Icon = "lock",
                    Callback = function()
                        S.showLockedPopup(f.name, tier, windui)
                    end
                })
            end
        end
    end

    -- Footer
    local footerSection = tab:Section({Title = "Como desbloquear", Opened = true})
    footerSection:Paragraph({
        Title = "Passos",
        Desc = "1. Entre no Discord: " .. DISCORD_URL ..
               "\n2. Pegue uma key com o dono (Kovak)" ..
               "\n3. Volte aqui e clique em 'Já tenho uma key'" ..
               "\n4. Cole a key e reinicie o script" ..
               "\n\nClasses disponíveis: PREMIUM, VIP, ADMIN, EXECUTOR."
    })

    footerSection:Button({
        Title = "🚀 Abrir Discord no navegador",
        Icon = "external-link",
        Callback = function()
            pcall(function()
                local c = setclipboard or toclipboard
                if c then c(DISCORD_URL) end
                game:GetService("GuiService"):OpenBrowserWindow(DISCORD_URL)
            end)
        end
    })
end

return S