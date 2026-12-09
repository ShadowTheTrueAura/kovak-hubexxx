-- Kovak HUB v19 - Loader
-- GitHub: ShadowTheTrueAura/kovak-hub

local BASE_URL = "https://raw.githubusercontent.com/ShadowTheTrueAura/kovak-hub/main/"

local MODULES = {
    "utils",
    "combat",
    "movement",
    "techs",
    "troll",
    "executor",
    "sukuna",
    "preview",
    "ui"
}

-- Pega o pai correto da GUI (evita bloqueio de CoreGui em alguns executores)
local function getGuiParent()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    return game:GetService("CoreGui")
end

-- Mostra erro na tela (não depende de SetCore)
local function showError(title, lines)
    local sg = Instance.new("ScreenGui")
    sg.Name = "KovakError"
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 999999
    sg.ResetOnSpawn = false
    pcall(function() sg.Parent = getGuiParent() end)

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 560, 0, 340)
    frame.Position = UDim2.new(0.5, -280, 0.5, -170)
    frame.BackgroundColor3 = Color3.fromRGB(25, 10, 10)
    frame.BorderSizePixel = 0
    frame.Parent = sg
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Color3.fromRGB(255, 80, 80)
    stroke.Thickness = 2

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -40, 0, 40)
    t.Position = UDim2.new(0, 20, 0, 20)
    t.BackgroundTransparency = 1
    t.Text = "❌ " .. title
    t.TextColor3 = Color3.fromRGB(255, 100, 100)
    t.TextSize = 22
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = frame

    local body = Instance.new("TextLabel")
    body.Size = UDim2.new(1, -40, 0, 240)
    body.Position = UDim2.new(0, 20, 0, 70)
    body.BackgroundTransparency = 1
    body.Text = table.concat(lines, "\n")
    body.TextColor3 = Color3.new(1, 1, 1)
    body.TextSize = 14
    body.Font = Enum.Font.Gotham
    body.TextXAlignment = Enum.TextXAlignment.Left
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.TextWrapped = true
    body.Parent = frame

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 100, 0, 36)
    close.Position = UDim2.new(1, -120, 1, -52)
    close.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    close.BorderSizePixel = 0
    close.Text = "Fechar"
    close.TextColor3 = Color3.new(1, 1, 1)
    close.TextSize = 14
    close.Font = Enum.Font.GothamBold
    close.Parent = frame
    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
    close.MouseButton1Click:Connect(function() sg:Destroy() end)

    warn("[Kovak HUB] " .. title .. "\n" .. table.concat(lines, "\n"))
end

print("[Kovak HUB] Iniciando loader v19...")

local loaded = {}
local failed = {}

for _, mod in ipairs(MODULES) do
    local url = BASE_URL .. mod .. ".lua"
    print("[Kovak HUB] Baixando: " .. mod)

    local httpOk, src = pcall(function() return game:HttpGet(url) end)

    if not httpOk or not src or src == "" then
        table.insert(failed, mod .. " (HttpGet falhou)")
        continue
    end

    if #src < 100 then
        table.insert(failed, mod .. " (resposta " .. #src .. " bytes — 404 provável)")
        continue
    end

    local loadOk, fn = pcall(loadstring, src)
    if not loadOk or not fn then
        table.insert(failed, mod .. " (sintaxe): " .. tostring(fn))
        continue
    end

    local runOk, result = pcall(fn)
    if not runOk then
        table.insert(failed, mod .. " (runtime): " .. tostring(result))
        continue
    end

    if result then loaded[mod] = result end
    print("[Kovak HUB] ✅ " .. mod)
end

if shared.Kovak then
    shared.Kovak.modules = loaded
end

if #failed > 0 then
    showError("Módulos com falha", {
        "Falharam:",
        table.concat(failed, "\n"),
        "",
        "Causas comuns:",
        "• Repo/branch errados (deve ser ShadowTheTrueAura/kovak-hub, main)",
        "• Arquivo não existe no repo",
        "• game:HttpGet não suportado pelo executor",
    })
    return
end

if not shared.Kovak then
    showError("Falha crítica", {
        "shared.Kovak não foi definido.",
        "O módulo 'utils' não rodou.",
        "Verifique o console.",
    })
    return
end

print("[Kovak HUB] ✅ v19 carregado | ShadowTheTrueAura/kovak-hub")
