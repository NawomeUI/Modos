-- Prueba (1.0.47): en PvE, si no hay barra de casteo de WA cargada, Quartz hace tu casteo (Casteos.lua).
-- Uso, desde la raíz del repo: lua5.1 _desarrollo/pruebas/prueba_tucasteo.lua
local pas, fal = 0, 0
local function ok(c, m) if c then pas = pas + 1 else fal = fal + 1; print("FALLA: " .. m) end end
local eventos = {}
function CreateFrame() return { RegisterEvent = function(self, e) eventos[e] = true end, SetScript = function(self, _, f) self.f = f end } end
local ganchos = {}
function hooksecurefunc(t, k, f) local o = t[k]; t[k] = function(...) local r = o(...); f(...); return r end; ganchos[#ganchos + 1] = k end
-- Quartz de mentira
local perfil = { modules = { Player = false, Target = true } }
local player = { on = false }
function player:IsEnabled() return self.on end
local Q = { db = { profile = perfil } }
function Q:GetModule(n) if n == "Player" then return player end end
function Q:EnableModule(n) player.on = true end
function Q:DisableModule(n) player.on = false end
function Q:ApplySettings() if self.db.profile.modules.Player then player.on = true else player.on = false end end
LibStub = setmetatable({}, { __call = function(_, n) return { GetAddon = function(_, a) if a == "Quartz3" then return Q end end } end })
-- WeakAuras de mentira
local cargadas = {}
WeakAuras = { IsAuraLoaded = function(id) return cargadas[id] end }
local function barra(spell) return { regionType = "aurabar", triggers = { { trigger = { type = "unit", event = "Cast", unit = "player", use_spellNames = spell } } } } end
WeakAurasSaved = { displays = {
    ["[Holy] Cast Bar"] = barra(), ["[Ret] Cast Bar"] = barra(),
    ["[Mage] Flamestrike + Blizzard Casts"] = barra(true),
    ["Otra"] = { regionType = "icon", triggers = { { trigger = { type = "unit", event = "Cast", unit = "player" } } } },
} }
local NS = { pj = { activo = "PvE" } }
local f = assert(loadfile(arg[1] or "Casteos.lua")); f("Modos", NS)
local C = NS.casteos
ok(eventos.PLAYER_ENTERING_WORLD and eventos.PLAYER_TALENT_UPDATE and eventos.ACTIVE_TALENT_GROUP_CHANGED, "escucha entrar y talentos")
ok(C.esCasteoWA(barra()) and not C.esCasteoWA(barra(true)) and not C.esCasteoWA(WeakAurasSaved.displays.Otra), "reconoce las barras de casteo de las WA")
-- sin ninguna barra de la WA cargada: Quartz hace tu casteo
ok(C.tuCasteo() == "prendido" and player.on, "sin barra de la WA: Quartz prende tu casteo")
ok(perfil.modules.Player == false, "sin tocar el perfil de Quartz")
ok(C.tuCasteo() == nil and player.on, "ya prendido: nada")
-- Quartz vuelve a leer su perfil (lo apagaría): se vuelve a prender
ok(C.enganchar() and #ganchos == 1, "enganchado a Quartz")
Q:ApplySettings()
ok(player.on, "después de que Quartz lee su perfil, sigue prendido")
-- la WA de clase carga (aprendió talentos): Quartz se apaga
cargadas["[Ret] Cast Bar"] = true
ok(C.tuCasteo() == "apagado" and not player.on, "con la barra de la WA cargada: se apaga")
ok(C.tuCasteo() == nil and not player.on, "y no se vuelve a prender")
-- la del mago (solo Flamestrike/Blizzard) no cuenta como barra de casteo
cargadas["[Ret] Cast Bar"] = nil
cargadas["[Mage] Flamestrike + Blizzard Casts"] = true
ok(C.tuCasteo() == "prendido" and player.on, "la barra de Flamestrike sola no cuenta")
-- en PvP no se toca (lo maneja su perfil)
NS.pj.activo = "PvP"
player.on = false
ok(C.tuCasteo() == nil and not player.on, "en PvP: nada")
-- si en Quartz lo prendiste vos, no se toca
NS.pj.activo = "PvE"
perfil.modules.Player = true
cargadas["[Holy] Cast Bar"] = true
player.on = true
ok(C.tuCasteo() == nil and player.on, "prendido en el perfil de Quartz: no se apaga")
print(("Tu casteo: %d OK, %d fallas"):format(pas, fal))
