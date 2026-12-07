-- Fuente del paquete de WeakAuras "Avisos del sacerdote (v2)" que va en AurasAvisos.lua.
-- Es la tabla del texto de exportación tal cual (el código de cada aura está adentro).
-- Para cambiarlo: editar esta tabla, armar el texto y pegarlo en AurasAvisos.lua subiendo su version:
--   lua5.1 _desarrollo/herramientas/wa.lua armar _desarrollo/wa/avisos_sacerdote.lua | tr -d '\n' > /tmp/WA_Avisos_Sacerdote.txt
return {
  ["c"] = {
    [1] = {
      ["actions"] = {
        ["finish"] = {
        },
        ["init"] = {
          ["custom"] = "local e = aura_env\
e.FORMA = GetSpellInfo(15473)                 -- Shadowform (en el idioma del juego)\
e.ICONO = select(3, GetSpellInfo(15473))\
e.VENTANA = 6                                  -- segundos después del último hechizo de daño\
-- hechizos de daño (todos los rangos: por nombre)\
e.DANO = {}\
for _, id in ipairs({ 8092, 15407, 589, 34914, 2944, 32379, 48045, 585, 14914, 15237, 8129, 64044, 34433 }) do\
    local n = GetSpellInfo(id)\
    if n then e.DANO[n] = true end\
end\
-- ¿la tiene en el libro de hechizos? (con el talento de heal, no)\
function e.conoce() return e.FORMA ~= nil and GetSpellInfo(e.FORMA) ~= nil end\
function e.enForma() return e.FORMA ~= nil and UnitBuff(\"player\", e.FORMA) ~= nil end\
",
          ["do_custom"] = true,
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
          ["preset"] = "pulse",
          ["type"] = "preset",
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
      ["frameStrata"] = 5,
      ["height"] = 56,
      ["icon"] = true,
      ["iconSource"] = -1,
      ["id"] = "Sin Shadowform",
      ["information"] = {
        ["ignoreOptionsEventErrors"] = true,
      },
      ["internalVersion"] = 90,
      ["inverse"] = false,
      ["keepAspectRatio"] = false,
      ["load"] = {
        ["class"] = {
          ["multi"] = {
            ["PRIEST"] = true,
          },
          ["single"] = "PRIEST",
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
        ["use_class"] = true,
        ["use_never"] = false,
      },
      ["parent"] = "Modos Avisos (sacerdote)",
      ["regionType"] = "icon",
      ["selfPoint"] = "CENTER",
      ["subRegions"] = {
        [1] = {
          ["type"] = "subbackground",
        },
        [2] = {
          ["anchorXOffset"] = 0,
          ["anchorYOffset"] = -4,
          ["anchor_point"] = "OUTER_BOTTOM",
          ["rotateText"] = "NONE",
          ["text_automaticWidth"] = "Auto",
          ["text_color"] = {
            [1] = 1,
            [2] = 0.15,
            [3] = 0.15,
            [4] = 1,
          },
          ["text_fixedWidth"] = 64,
          ["text_font"] = "Friz Quadrata TT",
          ["text_fontSize"] = 26,
          ["text_fontType"] = "THICKOUTLINE",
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
          ["text_text"] = "SIN SHADOWFORM",
          ["text_visible"] = true,
          ["text_wordWrap"] = "WordWrap",
          ["type"] = "subtext",
        },
        [3] = {
          ["border_color"] = {
            [1] = 1,
            [2] = 0.15,
            [3] = 0.15,
            [4] = 1,
          },
          ["border_edge"] = "Square Full White",
          ["border_offset"] = 0,
          ["border_size"] = 2,
          ["border_visible"] = true,
          ["type"] = "subborder",
        },
        [4] = {
          ["glow"] = true,
          ["glowBorder"] = false,
          ["glowColor"] = {
            [1] = 1,
            [2] = 0.1,
            [3] = 0.1,
            [4] = 1,
          },
          ["glowFrequency"] = 0.25,
          ["glowLength"] = 10,
          ["glowLines"] = 8,
          ["glowScale"] = 1,
          ["glowThickness"] = 2,
          ["glowType"] = "buttonOverlay",
          ["glowXOffset"] = 0,
          ["glowYOffset"] = 0,
          ["glow_anchor"] = "region",
          ["type"] = "subglow",
          ["useGlowColor"] = true,
        },
      },
      ["tocversion"] = 30300,
      ["triggers"] = {
        [1] = {
          ["trigger"] = {
            ["check"] = "event",
            ["custom"] = "function(allstates, event, unidad, hechizo)\
    local e = aura_env\
    if event == \"OPTIONS\" then\
        allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"static\" }\
        return true\
    end\
    local st = allstates[\"\"]\
    if not e.conoce() or e.enForma() or UnitIsDeadOrGhost(\"player\") then\
        if st and st.show then st.show = false; st.changed = true; return true end\
        return false\
    end\
    if (event == \"UNIT_SPELLCAST_START\" or event == \"UNIT_SPELLCAST_CHANNEL_START\" or event == \"UNIT_SPELLCAST_SUCCEEDED\")\
       and unidad == \"player\" and e.DANO[hechizo or \"\"] then\
        allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"timed\",\
                          duration = e.VENTANA, expirationTime = GetTime() + e.VENTANA, autoHide = true }\
        return true\
    end\
    return false\
end\
",
            ["customVariables"] = "{ expirationTime = true, duration = true }",
            ["custom_type"] = "stateupdate",
            ["debuffType"] = "HELPFUL",
            ["event"] = "Health",
            ["events"] = "UNIT_AURA:player UNIT_SPELLCAST_START:player UNIT_SPELLCAST_CHANNEL_START:player UNIT_SPELLCAST_SUCCEEDED:player PLAYER_ENTERING_WORLD PLAYER_TALENT_UPDATE ACTIVE_TALENT_GROUP_CHANGED PLAYER_DEAD",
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
      ["uid"] = "mMdSacFI002",
      ["width"] = 56,
      ["xOffset"] = 0,
      ["yOffset"] = 130,
      ["zoom"] = 0.1,
    },
    [2] = {
      ["actions"] = {
        ["finish"] = {
        },
        ["init"] = {
          ["custom"] = "local e = aura_env\
e.FORMA = GetSpellInfo(15473)                 -- Shadowform (en el idioma del juego)\
e.ICONO = select(3, GetSpellInfo(15473))\
e.VENTANA = 6                                  -- segundos después del último hechizo de daño\
-- hechizos de daño (todos los rangos: por nombre)\
e.DANO = {}\
for _, id in ipairs({ 8092, 15407, 589, 34914, 2944, 32379, 48045, 585, 14914, 15237, 8129, 64044, 34433 }) do\
    local n = GetSpellInfo(id)\
    if n then e.DANO[n] = true end\
end\
-- ¿la tiene en el libro de hechizos? (con el talento de heal, no)\
function e.conoce() return e.FORMA ~= nil and GetSpellInfo(e.FORMA) ~= nil end\
function e.enForma() return e.FORMA ~= nil and UnitBuff(\"player\", e.FORMA) ~= nil end\
",
          ["do_custom"] = true,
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
          ["preset"] = "alphaPulse",
          ["type"] = "preset",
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
      ["blendMode"] = "ADD",
      ["color"] = {
        [1] = 1,
        [2] = 0.1,
        [3] = 0.1,
        [4] = 1,
      },
      ["conditions"] = {
      },
      ["config"] = {
      },
      ["desaturate"] = false,
      ["frameStrata"] = 2,
      ["height"] = 1080,
      ["id"] = "Sin Shadowform - pantalla",
      ["information"] = {
        ["ignoreOptionsEventErrors"] = true,
      },
      ["internalVersion"] = 90,
      ["load"] = {
        ["class"] = {
          ["multi"] = {
            ["PRIEST"] = true,
          },
          ["single"] = "PRIEST",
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
        ["use_class"] = true,
        ["use_never"] = false,
      },
      ["mirror"] = false,
      ["parent"] = "Modos Avisos (sacerdote)",
      ["regionType"] = "texture",
      ["rotate"] = false,
      ["rotation"] = 0,
      ["selfPoint"] = "CENTER",
      ["subRegions"] = {
      },
      ["texture"] = "Interface\\FullScreenTextures\\LowHealth",
      ["textureWrapMode"] = "CLAMPTOBLACKADDITIVE",
      ["tocversion"] = 30300,
      ["triggers"] = {
        [1] = {
          ["trigger"] = {
            ["check"] = "event",
            ["custom"] = "function(allstates, event, unidad, hechizo)\
    local e = aura_env\
    if event == \"OPTIONS\" then\
        allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"static\" }\
        return true\
    end\
    local st = allstates[\"\"]\
    if not e.conoce() or e.enForma() or UnitIsDeadOrGhost(\"player\") then\
        if st and st.show then st.show = false; st.changed = true; return true end\
        return false\
    end\
    if (event == \"UNIT_SPELLCAST_START\" or event == \"UNIT_SPELLCAST_CHANNEL_START\" or event == \"UNIT_SPELLCAST_SUCCEEDED\")\
       and unidad == \"player\" and e.DANO[hechizo or \"\"] then\
        allstates[\"\"] = { show = true, changed = true, icon = e.ICONO, progressType = \"timed\",\
                          duration = e.VENTANA, expirationTime = GetTime() + e.VENTANA, autoHide = true }\
        return true\
    end\
    return false\
end\
",
            ["customVariables"] = "{ expirationTime = true, duration = true }",
            ["custom_type"] = "stateupdate",
            ["debuffType"] = "HELPFUL",
            ["event"] = "Health",
            ["events"] = "UNIT_AURA:player UNIT_SPELLCAST_START:player UNIT_SPELLCAST_CHANNEL_START:player UNIT_SPELLCAST_SUCCEEDED:player PLAYER_ENTERING_WORLD PLAYER_TALENT_UPDATE ACTIVE_TALENT_GROUP_CHANGED PLAYER_DEAD",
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
      ["uid"] = "mMdSacFT003",
      ["width"] = 1920,
      ["xOffset"] = 0,
      ["yOffset"] = 0,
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
      [1] = "Sin Shadowform",
      [2] = "Sin Shadowform - pantalla",
    },
    ["desc"] = "Sacerdote: aviso muy visible si pegás sin Shadowform (solo si la tenés). Lo pone Modos.",
    ["frameStrata"] = 1,
    ["id"] = "Modos Avisos (sacerdote)",
    ["information"] = {
    },
    ["internalVersion"] = 90,
    ["load"] = {
      ["class"] = {
        ["multi"] = {
          ["PRIEST"] = true,
        },
        ["single"] = "PRIEST",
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
      ["use_class"] = true,
      ["use_never"] = false,
    },
    ["regionType"] = "group",
    ["scale"] = 1,
    ["selfPoint"] = "CENTER",
    ["tocversion"] = 30300,
    ["uid"] = "mMdSacG0001",
    ["xOffset"] = 0,
    ["yOffset"] = 0,
  },
  ["m"] = "d",
  ["s"] = "5.22.0",
  ["v"] = 2000,
}
