-- Prueba (1.0.48): ElvUI apagado se prende solo, salvo que esté en "Nunca" (Addons.lua).
-- Uso, desde la raíz del repo: lua5.1 _desarrollo/pruebas/prueba_necesarios.lua
local NS = { pj = { activo = "PvE", addons = {} } }
local estado = { ElvUI = false, WeakAuras = true, MerfinPlus = true, Quartz = true }
local cargado = { WeakAuras = true, MerfinPlus = true, Quartz = true }
function GetAddOnInfo(n) if estado[n] == nil then return nil, nil, nil, nil, nil, "MISSING" end return n, n, "", estado[n], true, nil end
function IsAddOnLoaded(n) return cargado[n] end
local prendidos = {}
function EnableAddOn(n) estado[n] = true; prendidos[#prendidos + 1] = n end
function DisableAddOn(n) estado[n] = false end
function GetNumAddOns() return 0 end
function CreateFrame() return { RegisterEvent = function() end, SetScript = function() end } end
local f = assert(loadfile(arg[1] or "Addons.lua")); f("Modos", NS)
local A = NS.addons
local r = A.revisarNecesarios()
assert(#r == 1 and r[1].nombre == "ElvUI" and r[1].que == "prendido" and estado.ElvUI, "ElvUI apagado: se prende")
NS.pj.addons.ElvUI = "nunca"; estado.ElvUI = false
r = A.revisarNecesarios()
assert(#r == 0 and not estado.ElvUI, "ElvUI en Nunca: no se toca")
print("ok")
