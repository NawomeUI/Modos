-- Prueba (1.0.49): los addons necesarios apagados se prenden solos, salvo en "Nunca".
-- Cubre el caso real de Nawoma en el PTR (07/12): personaje nuevo, todavia sin modo, con
-- ElvUI y ElvUI_OptionsUI apagados en su AddOns.txt.
-- Uso, desde la raiz del repo: lua5.1 _desarrollo/pruebas/prueba_necesarios.lua
local NS = { pj = { activo = "PvE", addons = {} } }
local estado, cargado, lod, motivos, prendidos = {}, {}, {}, {}, {}
function GetAddOnInfo(n)
    if estado[n] == nil then return nil, nil, nil, nil, nil, "MISSING" end
    return n, n, "", estado[n], true, motivos[n]
end
function IsAddOnLoaded(n) return cargado[n] end
function IsAddOnLoadOnDemand(n) return lod[n] end
function EnableAddOn(n) estado[n] = true; prendidos[#prendidos + 1] = n end
function DisableAddOn(n) estado[n] = false end
function GetNumAddOns() return 0 end
function CreateFrame() return { RegisterEvent = function() end, SetScript = function() end } end
local f = assert(loadfile(arg[1] or "Addons.lua")); f("Modos", NS)
local A = NS.addons

-- Parte del pack prendido y cargado, para que no ensucie los resultados: solo se escribe
-- lo que cambia en cada caso. "falta" = no esta en la carpeta AddOns.
local function poner(e, c, l, mo)
    estado = { ElvUI = true, ElvUI_OptionsUI = true, WeakAuras = true, MerfinPlus = true, Quartz = true }
    cargado = { ElvUI = true, WeakAuras = true, MerfinPlus = true, Quartz = true }
    lod, motivos, prendidos = l or { ElvUI_OptionsUI = true }, mo or {}, {}
    for k, v in pairs(e) do
        if v == "falta" then estado[k] = nil else estado[k] = v end
    end
    for k, v in pairs(c or {}) do cargado[k] = v end
end
local function visto()
    local t = {}
    for _, x in ipairs(A.revisarNecesarios()) do t[#t + 1] = x.nombre .. ":" .. x.que end
    table.sort(t)
    return table.concat(t, ", ")
end
local n = 0
local function va(que, esperado, extra)
    n = n + 1
    local r = visto()
    assert(r == esperado, que .. "\n  esperaba: " .. esperado .. "\n  dio:      " .. r)
    if extra then assert(extra(), que .. " (estado final)") end
end

NS.pj.activo, NS.pj.addons = "PvE", {}
poner({ ElvUI = false }, { ElvUI = false })
va("ElvUI apagado se prende", "ElvUI:prendido", function() return estado.ElvUI end)

-- (1.0.49) lo que antes avisaba de gusto: prendido pero sin cargar porque carga a pedido
poner({}, {})
va("ElvUI_OptionsUI prendido y a pedido no avisa nada", "")

-- (1.0.49) el hueco que tenia la 1.0.48
poner({ ElvUI = false, ElvUI_OptionsUI = false }, { ElvUI = false })
va("ElvUI y su ventana de opciones apagados se prenden los dos",
    "ElvUI:prendido, ElvUI_OptionsUI:prendido",
    function() return estado.ElvUI and estado.ElvUI_OptionsUI end)

-- el caso de Nawoma: todavia no toco PvE ni PvP, asi que no hay modo en uso
NS.pj.activo = nil
poner({ ElvUI = false, ElvUI_OptionsUI = false, Quartz = false }, { ElvUI = false, Quartz = false })
va("personaje nuevo sin modo: igual prende la base, y Quartz (solo PvE) no se toca",
    "ElvUI:prendido, ElvUI_OptionsUI:prendido",
    function() return estado.ElvUI and estado.ElvUI_OptionsUI and not estado.Quartz end)

NS.pj.activo = "PvE"
NS.pj.addons.ElvUI = "nunca"
poner({ ElvUI = false }, { ElvUI = false })
va("ElvUI en Nunca no se toca", "", function() return not estado.ElvUI end)
NS.pj.addons.ElvUI = nil

poner({ ElvUI = "falta" }, { ElvUI = false })
va("ElvUI que falta de la carpeta se avisa", "ElvUI:falta")

-- que los problemas de verdad sigan apareciendo
poner({ ElvUI = true }, { ElvUI = false }, nil, { ElvUI = "INTERFACE_VERSION" })
va("ElvUI prendido que no cargo se sigue avisando", "ElvUI:INTERFACE_VERSION")

print("Necesarios: " .. n .. " OK, 0 fallas")
