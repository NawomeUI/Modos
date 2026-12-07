-- Lee y arma textos de exportación de WeakAuras (!WA:2!) fuera del juego.
-- Uso, desde la carpeta del paquete:
--   lua5.1 herramientas/wa.lua leer archivo.txt      (muestra la tabla)
--   lua5.1 herramientas/wa.lua resumen archivo.txt   (id, tipo, carga y disparadores de cada aura)
--   lua5.1 herramientas/wa.lua armar tabla.lua       (tabla.lua devuelve {m="d", d=..., c=...})
strmatch, strsub, strbyte, strchar, strfind, strlen = string.match, string.sub, string.byte, string.char, string.find, string.len
tinsert, tremove = table.insert, table.remove
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
local dir = (arg[0]:match("^(.*)[/\\]") or ".") .. "/libs/"
dofile(dir .. "LibStub.lua")
dofile(dir .. "LibDeflate.lua")
dofile(dir .. "LibSerialize.lua")
local LD, LS = LibStub("LibDeflate"), LibStub("LibSerialize")

local function decode(s)
  s = s:gsub("%s", "")
  local v, enc = s:match("^!WA:(%d+)!(.+)$")
  assert(v and tonumber(v) >= 2, "Solo se leen textos !WA:2! (los de WeakAuras 5.x)")
  local raw = assert(LD:DecompressDeflate(assert(LD:DecodeForPrint(enc), "texto roto")), "no descomprime")
  local ok, t = LS:Deserialize(raw)
  assert(ok, t)
  return t
end
local function encode(t)
  return "!WA:2!" .. LD:EncodeForPrint(LD:CompressDeflate(LS:SerializeEx({ errorOnUnserializableType = false }, t), { level = 9 }))
end

local function dump(v, ind, out)
  ind = ind or ""
  if type(v) ~= "table" then return (type(v) == "string") and string.format("%q", v) or tostring(v) end
  local keys = {}
  for k in pairs(v) do keys[#keys + 1] = k end
  table.sort(keys, function(a, b)
    if type(a) ~= type(b) then return type(a) < type(b) end
    return a < b
  end)
  local lines = { "{" }
  for _, k in ipairs(keys) do
    local kk = type(k) == "string" and ("[%q]"):format(k) or ("[" .. tostring(k) .. "]")
    lines[#lines + 1] = ind .. "  " .. kk .. " = " .. dump(v[k], ind .. "  ") .. ","
  end
  lines[#lines + 1] = ind .. "}"
  return table.concat(lines, "\n")
end

local function cargaActiva(load)
  local r = {}
  for k, val in pairs(load or {}) do
    if k:match("^use_") and val ~= nil then
      local nombre = k:sub(5)
      local det = load[nombre]
      if type(det) == "table" then
        local vals = {}
        if det.single then vals[#vals + 1] = tostring(det.single) end
        for kk, vv in pairs(det.multi or {}) do if vv then vals[#vals + 1] = tostring(kk) end end
        det = table.concat(vals, ",")
      end
      r[#r + 1] = nombre .. (val == false and " NO " or " ") .. (det ~= nil and ("=" .. tostring(det)) or "")
    end
  end
  table.sort(r)
  return table.concat(r, " | ")
end

local function resumenUna(d)
  local trig = {}
  for i, t in ipairs(d.triggers or {}) do
    local tr = t.trigger or {}
    trig[#trig + 1] = i .. ":" .. tostring(tr.type) .. "/" .. tostring(tr.event or tr.unit or "")
  end
  print(("- %s  [%s]%s"):format(d.id, tostring(d.regionType), d.parent and ("  en: " .. d.parent) or ""))
  print("    carga: " .. cargaActiva(d.load))
  if #trig > 0 then print("    disparadores: " .. table.concat(trig, "  ")) end
end

local accion, archivo = arg[1], arg[2]
if accion == "armar" then
  print(encode(dofile(archivo)))
else
  local f = assert(io.open(archivo, "rb"))
  local t = decode(f:read("*a"))
  f:close()
  if accion == "resumen" then
    resumenUna(t.d)
    for _, c in ipairs(t.c or {}) do resumenUna(c) end
  else
    print(dump(t))
  end
end
