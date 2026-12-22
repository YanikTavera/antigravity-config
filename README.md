# Antigravity Config (`YanikTavera/antigravity-config`)

Ecosistema portable y auditado de **skills, plugins, plantillas y metodología de ingeniería** para **Google Antigravity** en **Windows**, **macOS** y **Linux**.

> **Privacidad por diseño:** Este repositorio público **no contiene ningún `GEMINI.md` con datos personales, tokens ni credenciales**. Cada persona genera y mantiene su propio `~/.gemini/GEMINI.md` a partir de `templates/GEMINI.template.md`.

---

## Inicio rápido — Replica este workflow en tu Antigravity

### Paso 1: Clona este repositorio en tu carpeta de usuario

**Windows (PowerShell):**
```powershell
cd ~
git clone https://github.com/YanikTavera/antigravity-config.git
cd .\antigravity-config
```

**macOS / Linux (Bash / Zsh):**
```bash
cd ~
git clone https://github.com/YanikTavera/antigravity-config.git
cd ~/antigravity-config
chmod +x ./scripts/sync.sh
```

### Paso 2: Abre Antigravity en la carpeta `antigravity-config` y pega este prompt

```text
Hola, acabo de clonar este repositorio compartido de configuración de Antigravity (`antigravity-config`) y quiero adoptar exactamente el mismo workflow de ingeniería, skills, plugins y metodología de trabajo, pero personalizado a mi perfil.

Por favor lee primero `ONBOARDING.md`, `templates/GEMINI.template.md`, `SECURITY.md` y `manifests/marketplace-plugins.json`, y guíame paso a paso cumpliendo estas reglas:

1. **Protege mis reglas personales:** Este repositorio público no debe sobrescribir mi `~/.gemini/GEMINI.md` (los scripts de sincronización solo instalan skills y plugins custom).
2. **Paso 1 (Skills y plugins auditados):** Detecta mi sistema operativo y sincroniza todas las skills y plugins custom del repo hacia mi `~/.gemini/config/` ejecutando `scripts/sync.ps1 -Mode apply` (Windows) o `./scripts/sync.sh --mode apply` (macOS/Linux) — muéstrame primero un `-DryRun` / `--dry-run` si lo prefieres.
3. **Paso 2 (Mi `GEMINI.md` personalizado):** Hazme en un solo mensaje las 6 preguntas de `ONBOARDING.md` (cómo quiero que me llames y mi rol, mi usuario de GitHub, mis proyectos/trabajo actual, mi stack principal, mi SO/hardware y si quiero activar la Memoria Compartida con Gemini web en mi Google Drive). Con mis respuestas, genera mi `~/.gemini/GEMINI.md` a partir de `templates/GEMINI.template.md` (creando respaldo `.bak` si ya tenía uno) manteniendo toda la metodología: flujo Git/PRs desde `develop`, estándar de 3 pilares (Arquitectura + Seguridad + Cumplimiento Legal con `web-legal-compliance`), auditoría anti-prompt-injection de `SECURITY.md` y estrategia de ahorro de tokens.
4. **Paso 3 (Plugins oficiales y seguridad):** Revisa qué plugins de `manifests/marketplace-plugins.json` me faltan en el Marketplace y guíame para instalarlos, incluyendo `sonarqube` + la skill `sonar-integrate` para activar el escaneo de secretos en prompts.
5. **Paso 4 (Memoria Compartida con Gemini web — solo si digo que sí):** Cuando tenga conectados `gdrive` y `gdocs` con mi propia cuenta de Google, crea en mi Drive la carpeta `Contexto IA - Gemini & Antigravity` y el documento `Contexto Maestro - Gemini & Antigravity`, guarda los IDs reales en mi `~/.gemini/GEMINI.md` y explícame cómo vincularlo desde Gemini web.
6. **Paso 5 (Resumen diario):** Al terminar, dame una guía corta de cuándo usar cada herramienta (`ponytail`, `floorplan`, `egm`, `agent-skills`, `web-legal-compliance`, `impeccable`, `/compact`) y el comando exacto para mantenerme actualizado en el futuro.

Empieza leyendo los archivos indicados, confirma mi sistema operativo y arrancamos con el Paso 1 y las preguntas del Paso 2.
```

---

## Estructura del repositorio

```text
antigravity-config/
├── ONBOARDING.md                     # Guía interactiva paso a paso para levantar el workflow
├── SECURITY.md                       # Protocolo anti-prompt-injection y bitácora de auditorías
├── rules/
│   └── README.md                     # Política de privacidad (GEMINI.md personal se mantiene fuera del repo)
├── templates/
│   ├── GEMINI.template.md            # Plantilla parametrizada de reglas globales
│   └── mcp_config.template.json      # Plantilla portable de MCP Servers (sin secretos ni rutas de un solo SO)
├── skills/
│   └── web-legal-compliance/         # Skill global de cumplimiento técnico-legal (OSS, IMPI, LFPDPPP, PROFECO)
├── plugins/
│   ├── agent-skills/                 # Addy Osmani SDLC Suite (v0.6.20: 26 skills + 5 agentes especialistas)
│   ├── egm/                          # Google Elephant-Goldfish Model (v0.2.0: diseño + revisión fresca sin sesgo)
│   ├── floorplan/                    # Floorplan (v0.11.0: mapa offline 0-tokens + Health Check RLS/secretos/CORS)
│   ├── impeccable/                   # Impeccable Design (v4.13.1)
│   ├── ponytail/                     # Ponytail Lazy Senior Dev (v5.4.0: YAGNI, -45% tokens de salida, review/audit)
│   ├── taste-skill/                  # Taste Skill Anti-Slop Frontend (v2.5.1)
│   └── wondelai-ux-design/           # Wondel.ai UX & Design (v1.8.0, 11 skills)
├── manifests/
│   └── marketplace-plugins.json      # Catálogo de plugins oficiales del Marketplace y commits auditados
├── scripts/
│   ├── sync.ps1                      # Sincronización en Windows (PowerShell)
│   └── sync.sh                       # Sincronización en macOS y Linux (Bash)
└── .gitignore                        # Bloqueo preventivo de GEMINI.md personal, tokens, auth y temporales
```

## Estrategia de eficiencia de tokens y cuota semanal

Para obtener calidad de ingeniero senior cuidando los límites semanales de Antigravity:

1. **Menos código innecesario y respuestas concisas (`ponytail`):** Pide activar `ponytail` en sesiones de desarrollo intenso para forzar YAGNI, biblioteca estándar primero y diffs mínimos (~45% menos tokens de salida), y usa `ponytail-review` / `ponytail-audit` para limpiar código muerto.
2. **No releer repositorios enteros (`floorplan`):** Genera `floorplan/` una vez por proyecto; sus scripts Node.js parsean imports, rutas HTTP y pantallas con **0 tokens**, permiten consultar `node floorplan/query.mjs` en sesiones futuras y corren un **Health Check** automático de secretos, tablas sin RLS, CORS abierto y endpoints sin login.
3. **Detectar fallas de diseño antes de programar (`egm` + `agent-skills`):** Usa `spec-driven-development` o `/egm:egm-review` con subagentes frescos (*Goldfish*) antes de cambios grandes para evitar retrabajos costosos, y `security-and-hardening` antes de desplegar.
4. **Higiene de sesión nativa:** Usa `/compact` cuando una conversación crezca demasiado y alterna a modelos más ligeros en tareas mecánicas simples, reservando el modelo más capaz para arquitectura, debugging complejo y auditorías.

## Cómo recibir futuras actualizaciones

Cada vez que se agreguen nuevas skills o plugins auditados a este repositorio:

- **Windows (PowerShell):**
  ```powershell
  cd ~\antigravity-config
  git pull
  .\scripts\sync.ps1 -Mode apply
  ```
- **macOS / Linux (Bash):**
  ```bash
  cd ~/antigravity-config
  git pull
  ./scripts/sync.sh --mode apply
  ```

*(Tu `~/.gemini/GEMINI.md` personal jamás se sobrescribe. Puedes agregar `-DryRun` / `--dry-run` para previsualizar antes.)*

## Post-instalación: Plugins oficiales y MCP

1. **Plugins oficiales del Marketplace (`manifests/marketplace-plugins.json`):**
   - `sonarqube` (luego ejecuta la skill `sonar-integrate` para instalar `sonarqube-cli`, hooks de secretos y MCP con la ruta correcta de tu SO).
   - `gemini-api`, `modern-web-guidance-plugin`.
   - `gdocs`, `gdrive`, `gmail` (Google Workspace — opcionales, requieren iniciar sesión OAuth con tu propia cuenta de Google).
   - *Opcionales según proyecto:* `chrome-devtools-plugin` o `android-cli-plugin`.
2. **MCP Servers adicionales:** Revisa `templates/mcp_config.template.json` y fusiona en `~/.gemini/config/mcp_config.json`.

## Cómo contribuir una nueva skill o plugin

1. Haz un **Fork** de este repositorio y crea una rama nueva partiendo de `develop` (`feat/add-<nombre>`).
2. Ejecuta primero la **auditoría de seguridad en cuarentena** descrita en [SECURITY.md](./SECURITY.md) (*prompt injection*, Unicode oculto, exfiltración, scripts y licencias) y documenta el dictamen en la tabla de auditorías.
3. Confirma con `git status` y `git diff` que no incluyes `GEMINI.md` personal, tokens ni rutas absolutas.
4. Abre un **Pull Request** hacia `develop` con el resumen de auditoría y cambios.
