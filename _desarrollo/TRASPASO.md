# Modos: traspaso para seguir en otra conversación

Actualizado: 07/12/2026, versión **1.0.49**. Esta carpeta (`_desarrollo`) no es parte del addon: WoW no la carga y no va en el zip que se entrega. Acá están lo que hace falta para seguir trabajando, las herramientas y las pruebas.

La historia de cada cambio desde la 1.0.15 está en los mensajes de commit del repo (`git log`). Desde la 1.0.25 explican qué pasaba, qué se cambió y por qué.

## Qué es Modos

Modos es un addon de WoW 3.3.5a. Por personaje, cambia entre una UI de PvE y una de PvP:

- binds y barras,
- qué addons van prendidos en cada modo (con recarga),
- perfiles propios de cada addon por modo,
- dos interfaces ya armadas (presets),
- WeakAuras propias que se instalan y actualizan solas,
- un asistente de primeros pasos.

Nunca cambia de modo en combate. Tiene que servir para cualquier personaje y clase, y para que lo use otra gente. Nada de arreglos para un personaje puntual.

## Cómo se trabaja

- La raíz del repo es la carpeta del addon.
- **En cada cambio:**
  1. Subir la versión en `Nucleo.lua` (`NS.VERSION`) y en `Modos.toc` (`## Version`).
  2. Hacer el commit con el mensaje "Modos 1.0.X: qué cambió", contando qué pasaba y qué se hizo, y subirlo a `main`.
  3. Mandar el addon en un zip con la carpeta `Modos/` directo en la raíz, sin `README.md` ni `_desarrollo`:
     ```
     mkdir -p /tmp/z/Modos && git archive HEAD | tar -x -C /tmp/z/Modos && rm -rf /tmp/z/Modos/README.md /tmp/z/Modos/_desarrollo
     cd /tmp/z && zip -qr Modos_1.0.X.zip Modos
     ```
- **El pack completo** (los 87 addons) está en el Release del repo. No se manda como archivo.
- **Antes de mandar algo, probarlo.** Hay que usar las pruebas de acá y, si la conversación está ligada a la PC de su casa, sus datos reales.
- **No mandar versiones a ciegas:** si algo no anda, primero diagnosticar con sus archivos (WTF, SavedVariables) o con una captura.
- **Antes de cambiar configuración de otro addon,** guardar la que había. Nunca tocar macros ni binds de cuenta.

## Los archivos (en el orden del .toc)

| Archivo | Qué hace |
|---|---|
| Estilo.lua | Colores y piezas de las ventanas de Modos |
| Aspecto.lua | Minimapa y marcos con aspecto Blizzard oscuro, escala de 1080 de alto |
| Nucleo.lua | Modos, binds, barras, base de datos `ModosDB`, comandos `/modos`, `NS.despues` (tareas con demora) |
| Addons.lua | Qué addon va en cada modo (`A.FABRICA`, reglas por personaje), los que se prenden sí o sí (`A.NECESARIOS`) y la lista del pack (`A.PACK`) |
| Presets.lua | Las dos UIs armadas (`PR.PvE`, `PR.PvP`) y las **partes** (`PR.PARTES`) |
| PresetPvE.lua | Los marcos de ElvUI de PvE (sacados de MerfinUI) |
| Perfiles.lua | Perfiles de cada addon por modo: crear, copiar, poner presets y partes, MoveAnything por modo |
| ArenaGladius.lua | En Gladius, el trinket y los DR a la izquierda de cada marco |
| Placas.lua | Arreglo de las placas de ElvUI 6.09 con el foco |
| Ventanas.lua | Details en su lugar y el botón para esconder el chat |
| Listo.lua | "Listo para el pull" y aviso de durabilidad |
| Interfaz.lua | La barrita PvE / PvP y las ventanas de Modos |
| CDs.lua | Mis CDs: qué hechizos y abalorios ver al medio (`ModosMisCDs`, `ModosMisCDsUso`) |
| Disipables.lua | Buffs de Magia del enemigo marcados |
| Casteos.lua | PvE: casteos del objetivo y del foco en Quartz, y tu casteo en Quartz si no hay barra de la WA de clase |
| CellMerfin.lua | El perfil de Cell de MerfinUI |
| PisosWA.lua | El piso de la WA de clase |
| Rol.lua | Rol de PvE (Tank, DPS o Heal) por talento |
| Barras.lua | Con o sin Bartender, a la vista o escondidas |
| Auras.lua | Instala y actualiza solas las WeakAuras de cada paquete, carga por modo, arreglos al cargar (rojo fuera de rango) |
| AurasDatos.lua | Los textos de los paquetes de WeakAuras. **Se generó con una herramienta que no está en el repo: no editarlo a mano.** |
| AurasAvisos.lua | Paquetes de avisos de Modos aparte de AurasDatos (sacerdote sin Shadowform y tótem de aire). Sus fuentes están en `_desarrollo/wa/` |
| Reactivos.lua | Brillo dorado en los hechizos reactivos, en la WA de clase y en Mis CDs |
| Instalar.lua | El asistente de primeros pasos (`/modos instalar`) |

## Mecanismos que conviene conocer

**Paquetes de WeakAuras.**
- Cada paquete tiene `uid`, `version` y `modos = true` si es de Modos.
- Si sube la `version`, Modos lo reemplaza solo y deja las auras donde las había movido el jugador (`lugar = true`).
- Los paquetes por clase van en `extras[CLASE]`.
- **Para sumar uno nuevo:** hacerlo en un archivo aparte como `AurasAvisos.lua`, que se suma a `NS.AURAS_DATOS` al cargar, y no en AurasDatos.lua.

**Partes del preset (`PR.PARTES`).**
- Sirven para cambiar algo de una UI ya puesta sin volver a ponerla entera.
- **Cómo usarlas:** se agrega una parte o se le sube la `v`. El código de cada una está en `P.ponerParte` (Perfiles.lua).
- **Dónde se anota:** cada parte se anota una vez por personaje y modo, en `pj.partes["PvP:id"]`.
- **Opciones:** `una = true` la anota una sola vez por personaje (`"*:id"`). `siempre = true` la pone también en personajes sin preset.

**Arreglos de auras al cargar.**
- Algunas cosas se aplican sobre las auras ya instaladas en cada carga, antes de que WeakAuras las arme. Por ejemplo el rojo fuera de rango (`Auras.lua`) y el brillo de los reactivos (`Reactivos.lua`).
- Así sobreviven cuando un paquete se actualiza.

**Addons necesarios (`A.NECESARIOS`).**
- Los que tienen que estar prendidos sí o sí. Al entrar, si alguno está apagado, Modos lo prende y pide recargar. Si en Addons por modo lo dejaste en "Nunca", no se toca.
- **Los que cargan a pedido** (`LoadOnDemand`, como ElvUI_OptionsUI) no están cargados hasta que alguien los pide, así que para esos alcanza con que estén prendidos. Si se suma uno a la lista sin tener eso en cuenta, avisa en cada carga que no cargó.
- La prueba está en `pruebas/prueba_necesarios.lua`.

**Perfiles por modo.**
- **Cómo se llaman:** los perfiles propios son "Nombre - PvE" y "Nombre - PvP", **sin el reino**. Dos personajes con el mismo nombre en distintos reinos (por ejemplo, uno del PTR y el original) comparten esos perfiles. La parte privada de ElvUI sí lleva el reino.
- **Quartz:** no copia el perfil propio del otro modo (`sinCopiarModo`).
- **`/modos desdecero`:** pone al personaje como la primera vez, con perfiles nuevos (sufijo de generación).

## Herramientas y pruebas (en esta carpeta)

**Herramientas** (necesitan `lua5.1`; se corren desde la raíz del repo):
- `herramientas/wa.lua` lee y arma textos de WeakAuras:
  - `leer archivo.txt` muestra la tabla.
  - `resumen archivo.txt` muestra auras, carga y disparadores.
  - `armar tabla.lua` arma el texto desde una tabla.
- `herramientas/comparar.lua a.txt b.txt` dice si dos textos de WeakAuras son la misma tabla.
- `wa/avisos_sacerdote.lua` y `wa/totem_aire.lua` son las fuentes de los paquetes de `AurasAvisos.lua`. Para cambiar uno:
  1. Editar la tabla.
  2. Armar el texto.
  3. Pegarlo en `AurasAvisos.lua`.
  4. Subir su `version`.

**Pruebas:**
- `pruebas/prueba_tucasteo.lua`: tu casteo en PvE (Casteos.lua).
- `pruebas/prueba_necesarios.lua`: ElvUI se prende solo salvo en "Nunca" (Addons.lua).

**Lo que no está:**
- El simulador viejo (mock de la API de WoW y pruebas grandes) quedó desactualizado y no está acá. Si hace falta, se arma una prueba chica con lo justo del juego simulado, como las de esta carpeta.
- Para mirar el código de los addons de terceros (Quartz, ElvUI, WeakAuras, Gladius, etc.) está el pack del Release: `gh release download -R NawomeUI/modos -p Modos_Pack_Completo.zip`.

## Lo último (falta confirmarlo en el juego)

| Versión | Qué cambió |
|---|---|
| 1.0.42 | Quartz en PvP ya no copia el perfil de PvE (quedaba sin barra de casteo). Parte `quartzpvp` que arregla los perfiles que ya estaban mal |
| 1.0.43 | Macros de personaje por modo (de otra conversación) |
| 1.0.44 y 1.0.45 | Aviso muy visible de sacerdote sin Shadowform. Aviso chico de fuera del tótem de Wrath of Air para casters y heals: mago, brujo y sacerdote siempre, y druida, chamán y paladín según la rama con más puntos |
| 1.0.46 | Los reactivos (Execute, Overpower, Revenge, Victory Rush, Hammer of Wrath, Kill Shot, Mongoose Bite, Counterattack, Riposte, Rune Strike) brillan en dorado cuando están listos, en la WA de clase y en Mis CDs |
| 1.0.47 | En PvE, si no carga ninguna barra de casteo de la WA de clase (personaje sin talentos, talento que la WA no reconoce), tu casteo lo hace Quartz |
| 1.0.48 | ElvUI y WeakAuras se prenden solos si están apagados (`A.NECESARIOS`). Pasó en un personaje nuevo del PTR: no se ponía la UI y `/modos preset` no podía |
| 1.0.49 | ElvUI_OptionsUI también se prende solo: Nawoma lo tenía apagado, así que con ElvUI prendido igual no se abría `/ec`. Y los addons que cargan a pedido ya no avisan de gusto por no estar cargados |

## Pendiente

- **Que pruebe en el juego** de la 1.0.42 a la 1.0.49. Ya quedó instalada la 1.0.49 en `G:\Chromie\ChromieCraft_3.3.5a` (antes tenía la 1.0.38, de ahí que nada de esto se hubiera visto todavía en esa PC).
  - En Nawoma del PTR: entrar, recargar cuando lo pida y, si algo quedó mal, `/modos preset`.
  - Nawoma no tiene nada en `ModosDB.pj`, así que entra como personaje nuevo: hay que tocar PvE o PvP en la barrita, o `/modos instalar`.
  - Su `AddOns.txt` tenía ElvUI y ElvUI_OptionsUI apagados y quedaron prendidos a mano, con el original al lado como `AddOns.txt.respaldo-20261207`. Si el juego estaba abierto cuando se hizo, al salir lo reescribe y hay que volver a mirarlo.
- **Ofrecido y no hecho:**
  - el brillo de los reactivos en las barras de acción (Bartender o Blizzard),
  - un brillo para los procs que potencian hechizos que siempre se pueden usar (Hot Streak, Art of War, Brain Freeze, Maelstrom a 5, Rime, etc.).
- **Kit PvP por clase** (se arma en otra conversación): tiene que andar con o sin Modos. Cuando esté, del lado de Modos falta:
  - el corte de la clase en Mis CDs,
  - el resaltado de purgables,
  - un gancho para el "free cast",
  - los lugares del kit en el preset PvP,
  - que el kit cargue solo en PvP.
