-- Fuente del paquete de WeakAuras "Tótem de aire (v1)" que va en AurasAvisos.lua.
-- Es la tabla del texto de exportación tal cual (el código de cada aura está adentro).
-- Para cambiarlo: editar esta tabla, armar el texto y pegarlo en AurasAvisos.lua subiendo su version:
--   lua5.1 _desarrollo/herramientas/wa.lua armar _desarrollo/wa/totem_aire.lua | tr -d '\n' > /tmp/WA_Totem_Aire.txt
return {
  ["c"] = {
    [1] = {
      ["actions"] = {
        ["finish"] = {
        },
        ["init"] = {
          ["custom"] = "local e = aura_env\
e.TOTEM = GetSpellInfo(3738)                   -- Wrath of Air Totem (el buff se llama igual)\
e.ICONO = select(3, GetSpellInfo(3738))\
e.DURA = 300\
e.RECALL = GetSpellInfo(36936)                 -- Totemic Recall: saca todos los tótems\
-- los tótems de aire (poner otro saca el Wrath of Air de ese chamán)\
e.AIRE = {}\
for _, id in ipairs({ 3738, 8512, 8177, 10595, 6495 }) do\
    local n = GetSpellInfo(id)\
    if n then e.AIRE[n] = true end\
end\
e.activos = e.activos or {}                    -- [guid del chamán] = { totem = guid, fin = tiempo }\
-- ¿le sirve el haste de hechizos? Mago, brujo y sacerdote siempre. Druida, chamán y\
-- paladín según la rama con más puntos (sin talentos todavía: no)\
e.SIEMPRE = { MAGE = true, WARLOCK = true, PRIEST = true }\
e.RAMAS = { DRUID = { [1] = true, [3] = true },      -- equilibrio, restauración\
            SHAMAN = { [1] = true, [3] = true },     -- elemental, restauración\
            PALADIN = { [1] = true } }               -- sagrado\
function e.calcularSirve()\
    local _, clase = UnitClass(\"player\")\
    if e.SIEMPRE[clase] then return true end\
    local r = e.RAMAS[clase]\
    if not r then return false end\
    local mejor, puntos = nil, 0\
    for i = 1, (GetNumTalentTabs() or 0) do\
        local _, _, p = GetTalentTabInfo(i)\
        if (p or 0) > puntos then mejor, puntos = i, p end\
    end\
    return mejor ~= nil and r[mejor] == true\
end\
e.sirve = e.calcularSirve()\
-- el grupo de 5 en el que estás (en banda, los tótems solo le dan a tu grupo)\
local function grupoDe(unidad)\
    for i = 1, GetNumRaidMembers() do\
        if UnitIsUnit(\"raid\" .. i, unidad) then return select(3, GetRaidRosterInfo(i)) end\
    end\
end\
function e.deMiGrupo(guid)\
    if not guid then return false end\
    if guid == UnitGUID(\"player\") then return true end\
    if GetNumRaidMembers() > 0 then\
        local mio = grupoDe(\"player\")\
        for i = 1, GetNumRaidMembers() do\
            local u = \"raid\" .. i\
            if UnitGUID(u) == guid then return mio ~= nil and select(3, GetRaidRosterInfo(i)) == mio end\
        end\
        return false\
    end\
    for i = 1, GetNumPartyMembers() do\
        if UnitGUID(\"party\" .. i) == guid then return true end\
    end\
    return false\
end\
-- el tótem puesto que dura más (o nada)\
function e.vigente()\
    local ahora, fin = GetTime(), nil\
    for g, x in pairs(e.activos) do\
        if x.fin <= ahora or not e.deMiGrupo(g) then e.activos[g] = nil\
        elseif not fin or x.fin > fin then fin = x.fin end\
    end\
    return fin\
end\
function e.mostrar(allstates)\
    local st = allstates[\"\"]\
    local fin = e.vigente()\
    local falta = fin and e.sirve and not UnitIsDeadOrGhost(\"player\") and not UnitOnTaxi(\"player\")\
        and UnitBuff(\"player\", e.TOTEM) == nil\
    if not falta then\
        if st and st.show then st.show = false; st.changed = true; return true end\
        return false\
    end\
    if st and st.show and st.expirationTime == fin then return false end\
    allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"timed\",\
                      duration = e.DURA, expirationTime = fin, autoHide = true }\
    return true\
end\
",
          ["do_custom"] = true,
        },
        ["start"] = {
        },
      },
      ["alpha"] = 0.9,
      ["anchorFrameType"] = "SCREEN",
      ["anchorPoint"] = "CENTER",
      ["animation"] = {
        ["finish"] = {
          ["duration_type"] = "seconds",
          ["easeStrength"] = 3,
          ["easeType"] = "none",
          ["type"] = "none",
        },
        ["main"] = {
          ["duration_type"] = "seconds",
          ["easeStrength"] = 3,
          ["easeType"] = "none",
          ["type"] = "none",
        },
        ["start"] = {
          ["duration_type"] = "seconds",
          ["easeStrength"] = 3,
          ["easeType"] = "none",
          ["type"] = "none",
        },
      },
      ["authorOptions"] = {
      },
      ["color"] = {
        [1] = 1,
        [2] = 1,
        [3] = 1,
        [4] = 1,
      },
      ["conditions"] = {
      },
      ["config"] = {
      },
      ["cooldown"] = false,
      ["cooldownTextDisabled"] = true,
      ["desaturate"] = false,
      ["frameStrata"] = 3,
      ["height"] = 30,
      ["icon"] = true,
      ["iconSource"] = -1,
      ["id"] = "Tótem de aire - fuera",
      ["information"] = {
        ["ignoreOptionsEventErrors"] = true,
      },
      ["internalVersion"] = 90,
      ["inverse"] = false,
      ["keepAspectRatio"] = false,
      ["load"] = {
        ["class"] = {
          ["multi"] = {
            ["DRUID"] = true,
            ["MAGE"] = true,
            ["PALADIN"] = true,
            ["PRIEST"] = true,
            ["SHAMAN"] = true,
            ["WARLOCK"] = true,
          },
        },
        ["size"] = {
          ["multi"] = {
          },
        },
        ["spec"] = {
          ["multi"] = {
          },
        },
        ["talent"] = {
          ["multi"] = {
          },
        },
        ["use_class"] = false,
        ["use_never"] = false,
      },
      ["parent"] = "Modos Tótem de aire",
      ["regionType"] = "icon",
      ["selfPoint"] = "CENTER",
      ["subRegions"] = {
        [1] = {
          ["type"] = "subbackground",
        },
        [2] = {
          ["anchorXOffset"] = 0,
          ["anchorYOffset"] = -2,
          ["anchor_point"] = "OUTER_BOTTOM",
          ["rotateText"] = "NONE",
          ["text_automaticWidth"] = "Auto",
          ["text_color"] = {
            [1] = 0.75,
            [2] = 0.85,
            [3] = 1,
            [4] = 1,
          },
          ["text_fixedWidth"] = 64,
          ["text_font"] = "Friz Quadrata TT",
          ["text_fontSize"] = 10,
          ["text_fontType"] = "OUTLINE",
          ["text_justify"] = "CENTER",
          ["text_selfPoint"] = "AUTO",
          ["text_shadowColor"] = {
            [1] = 0,
            [2] = 0,
            [3] = 0,
            [4] = 1,
          },
          ["text_shadowXOffset"] = 0,
          ["text_shadowYOffset"] = 0,
          ["text_text"] = "Fuera del tótem",
          ["text_visible"] = true,
          ["text_wordWrap"] = "WordWrap",
          ["type"] = "subtext",
        },
        [3] = {
          ["border_color"] = {
            [1] = 0,
            [2] = 0,
            [3] = 0,
            [4] = 1,
          },
          ["border_edge"] = "Square Full White",
          ["border_offset"] = 0,
          ["border_size"] = 1,
          ["border_visible"] = true,
          ["type"] = "subborder",
        },
      },
      ["tocversion"] = 30300,
      ["triggers"] = {
        [1] = {
          ["trigger"] = {
            ["check"] = "event",
            ["custom"] = "function(allstates, event, ts, sub, sGUID, sName, sFlags, dGUID, dName, dFlags, spellId, spellName)\
    local e = aura_env\
    if event == \"OPTIONS\" then\
        allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"static\" }\
        return true\
    end\
    if event == \"PLAYER_TALENT_UPDATE\" or event == \"ACTIVE_TALENT_GROUP_CHANGED\" or event == \"CHARACTER_POINTS_CHANGED\"\
       or event == \"PLAYER_ENTERING_WORLD\" then\
        e.sirve = e.calcularSirve()\
    end\
    if event == \"COMBAT_LOG_EVENT_UNFILTERED\" then\
        if sub == \"SPELL_SUMMON\" and spellName and e.AIRE[spellName] then\
            if not e.deMiGrupo(sGUID) then return false end\
            if spellName == e.TOTEM then\
                e.activos[sGUID] = { totem = dGUID, fin = GetTime() + e.DURA }\
            else\
                e.activos[sGUID] = nil\
            end\
        elseif sub == \"SPELL_CAST_SUCCESS\" and spellName and spellName == e.RECALL then\
            if not e.activos[sGUID] then return false end\
            e.activos[sGUID] = nil\
        elseif sub == \"UNIT_DIED\" or sub == \"UNIT_DESTROYED\" then\
            local cambio = false\
            for g, x in pairs(e.activos) do\
                if g == dGUID or x.totem == dGUID then e.activos[g] = nil; cambio = true end\
            end\
            if not cambio then return false end\
        else\
            return false\
        end\
    end\
    return e.mostrar(allstates)\
end\
",
            ["customVariables"] = "{ expirationTime = true, duration = true }",
            ["custom_type"] = "stateupdate",
            ["debuffType"] = "HELPFUL",
            ["event"] = "Health",
            ["events"] = "CLEU:SPELL_SUMMON:SPELL_CAST_SUCCESS:UNIT_DIED:UNIT_DESTROYED UNIT_AURA:player PLAYER_ENTERING_WORLD PARTY_MEMBERS_CHANGED RAID_ROSTER_UPDATE PLAYER_DEAD PLAYER_ALIVE PLAYER_UNGHOST PLAYER_TALENT_UPDATE ACTIVE_TALENT_GROUP_CHANGED CHARACTER_POINTS_CHANGED",
            ["names"] = {
            },
            ["spellIds"] = {
            },
            ["subeventPrefix"] = "SPELL",
            ["subeventSuffix"] = "_CAST_START",
            ["type"] = "custom",
            ["unit"] = "player",
          },
          ["untrigger"] = {
          },
        },
        ["activeTriggerMode"] = -10,
        ["disjunctive"] = "any",
      },
      ["uid"] = "mMdTotI0002",
      ["width"] = 30,
      ["xOffset"] = 0,
      ["yOffset"] = -90,
      ["zoom"] = 0.1,
    },
  },
  ["d"] = {
    ["actions"] = {
      ["finish"] = {
      },
      ["init"] = {
      },
      ["start"] = {
      },
    },
    ["alpha"] = 1,
    ["anchorFrameType"] = "SCREEN",
    ["anchorPoint"] = "CENTER",
    ["animation"] = {
      ["finish"] = {
        ["duration_type"] = "seconds",
        ["easeStrength"] = 3,
        ["easeType"] = "none",
        ["type"] = "none",
      },
      ["main"] = {
        ["duration_type"] = "seconds",
        ["easeStrength"] = 3,
        ["easeType"] = "none",
        ["type"] = "none",
      },
      ["start"] = {
        ["duration_type"] = "seconds",
        ["easeStrength"] = 3,
        ["easeType"] = "none",
        ["type"] = "none",
      },
    },
    ["authorOptions"] = {
    },
    ["border"] = false,
    ["conditions"] = {
    },
    ["config"] = {
    },
    ["controlledChildren"] = {
      [1] = "Tótem de aire - fuera",
    },
    ["desc"] = "Casters y heals: aviso chico si estás fuera del tótem de Wrath of Air (haste de hechizos) de un chamán de tu grupo. Lo pone Modos.",
    ["frameStrata"] = 1,
    ["id"] = "Modos Tótem de aire",
    ["information"] = {
    },
    ["internalVersion"] = 90,
    ["load"] = {
      ["class"] = {
        ["multi"] = {
          ["DRUID"] = true,
          ["MAGE"] = true,
          ["PALADIN"] = true,
          ["PRIEST"] = true,
          ["SHAMAN"] = true,
          ["WARLOCK"] = true,
        },
      },
      ["size"] = {
        ["multi"] = {
        },
      },
      ["spec"] = {
        ["multi"] = {
        },
      },
      ["talent"] = {
        ["multi"] = {
        },
      },
      ["use_class"] = false,
      ["use_never"] = false,
    },
    ["regionType"] = "group",
    ["scale"] = 1,
    ["selfPoint"] = "CENTER",
    ["tocversion"] = 30300,
    ["uid"] = "mMdTotG0001",
    ["xOffset"] = 0,
    ["yOffset"] = 0,
  },
  ["m"] = "d",
  ["s"] = "5.22.0",
  ["v"] = 2000,
}
