-- Kovak HUB v18 - Loader
-- GitHub: cidkagenoushadow705/kovak-hub

local BASE_URL = "https://raw.githubusercontent.com/cidkagenoushadow705/kovak-hub/main/"

local MODULES = {
    "utils",
    "combat",
    "movement",
    "techs",
    "troll",
    "executor",
    "sukuna",
    "preview",  -- NOVO
    "ui"
}

local loaded = {}

for _, mod in ipairs(MODULES) do
    local url = BASE_URL .. mod .. ".lua"
    local httpOk, src = pcall(function()
        return game:HttpGet(url)
    end)
    if not httpOk or not src or src == "" then
        warn("[Kovak HUB] Falha ao baixar módulo: " .. mod)
        continue
    end
    local loadOk, fn = pcall(loadstring, src)
    if not loadOk or not fn then
        warn("[Kovak HUB] Erro de sintaxe em: " .. mod)
        continue
    end
    local runOk, result = pcall(fn)
    if not runOk then
        warn("[Kovak HUB] Erro ao executar módulo " .. mod .. ": " .. tostring(result))
        continue
    end
    if result then loaded[mod] = result end
    print("[Kovak HUB] Carregado: " .. mod)
end

if shared.Kovak then
    shared.Kovak.modules = loaded
end

print("[Kovak HUB] v18 carregado | cidkagenoushadow705/kovak-hub")