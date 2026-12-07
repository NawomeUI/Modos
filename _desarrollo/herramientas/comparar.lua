-- Compara dos textos de WeakAuras (!WA:2!) por contenido: dice si son la misma tabla.
-- Uso, desde la raíz del repo: lua5.1 _desarrollo/herramientas/comparar.lua a.txt b.txt
strmatch, strsub, strbyte, strchar, strfind, strlen = string.match, string.sub, string.byte, string.char, string.find, string.len
tinsert, tremove = table.insert, table.remove
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
local dir = (arg[0]:match("^(.*)[/\\]") or ".") .. "/libs"
dofile(dir .. "/LibStub.lua"); dofile(dir .. "/LibDeflate.lua"); dofile(dir .. "/LibSerialize.lua")
local LD, LS = LibStub("LibDeflate"), LibStub("LibSerialize")
local function dec(s) local _, t = LS:Deserialize(LD:DecompressDeflate(LD:DecodeForPrint(s:gsub("%s", ""):sub(7)))); return t end
local function igual(a, b)
  if type(a) ~= type(b) then return false end
  if type(a) ~= "table" then return a == b end
  for k, v in pairs(a) do if not igual(v, b[k]) then return false end end
  for k in pairs(b) do if a[k] == nil then return false end end
  return true
end
local a = dec(io.open(arg[1]):read("*a")); local b = dec(io.open(arg[2]):read("*a"))
print(igual(a, b) and "igual" or "DISTINTO")
