# Guía de Onboarding — `antigravity-config`

Bienvenido. Este repositorio reúne un ecosistema auditado de **skills, plugins y metodología de ingeniería** para trabajar con **Google Antigravity** a nivel senior cuidando arquitectura, seguridad, cumplimiento legal y consumo de tokens.

---

## Arranque rápido (2 pasos)

1. **Clona este repositorio en tu carpeta de usuario:**
   - **Windows (PowerShell):**
     ```powershell
     cd ~
     git clone https://github.com/YanikTavera/antigravity-config.git
     cd .\antigravity-config
     ```
   - **macOS / Linux (Bash/Zsh):**
     ```bash
     cd ~
     git clone https://github.com/YanikTavera/antigravity-config.git
     cd ~/antigravity-config
     chmod +x ./scripts/sync.sh
     ```
2. **Abre Antigravity en la carpeta `antigravity-config`** y pega el prompt del `README.md` (o simplemente dile: *"Lee `ONBOARDING.md` y ayúdame a configurar mi entorno de Antigravity paso a paso."*).

Tu propio Antigravity seguirá el protocolo de abajo, te hará unas preguntas rápidas y te dejará todo listo **con tu propio perfil personal**.

---

## Protocolo de configuración asistida (para Antigravity)

Cuando el usuario te pida seguir esta guía, ejecuta los pasos **en orden**, confirmando con el usuario antes de sobrescribir archivos existentes o instalar plugins externos.

### Regla de privacidad
- Este repositorio público **no contiene reglas personales**. Los scripts de sincronización (`scripts/sync.ps1` / `scripts/sync.sh`) solo sincronizan skills y plugins custom y nunca sobrescriben `~/.gemini/GEMINI.md`.
- La bandera `-SkipRules` / `--skip-rules` se mantiene soportada por retrocompatibilidad.

---

### Paso 1 — Sincronizar skills y plugins custom

Detecta el sistema operativo del usuario y ejecuta el script de sincronización:

- **Windows (PowerShell):**
  ```powershell
  .\scripts\sync.ps1 -Mode apply
  ```
- **macOS / Linux (Bash):**
  ```bash
  ./scripts/sync.sh --mode apply
  ```

*(Opcional: ejecuta primero con `-DryRun` / `--dry-run` si el usuario quiere previsualizar antes.)*

Esto instalará en `~/.gemini/config/` todas las skills y plugins auditados (`web-legal-compliance`, `project-blueprint`, `local-security-guard`, `cyber-neo`, `caveman`, `growth-seo`, `ponytail`, `agent-skills`, `floorplan`, `egm`, `impeccable`, `taste-skill`, `wondelai-ux-design`) y mostrará qué plugins oficiales del Marketplace faltan.

---

### Paso 2 — Personalizar `~/.gemini/GEMINI.md` (entrevista breve)

Hazle al usuario estas **6 preguntas rápidas** en un solo mensaje (puede responder breve o saltar lo que no aplique):

1. **¿Cómo prefieres que te llame Antigravity** (nombre corto) y cuál es tu **nombre completo / rol**?
2. **¿Cuál es tu usuario de GitHub?** (para asignarte automáticamente en Pull Requests).
3. **¿Qué proyectos activos tienes** o en qué trabajas/estudias actualmente?
4. **¿Cuál es tu stack principal** (lenguajes, frameworks, bases de datos y herramientas)?
5. **¿Qué sistema operativo y equipo(s) usas** (Windows, macOS, Linux, preferencias especiales de terminal/entorno)?
6. **¿Quieres activar la Memoria Compartida con Gemini web** usando tu propio Google Drive y Google Docs? (Sí / No — si dice que sí, lo configuramos en el Paso 4).

Con sus respuestas:
1. Lee `templates/GEMINI.template.md`.
2. Reemplaza todos los marcadores `{{...}}` con sus datos reales (si dijo "No" a la pregunta 6, elimina la sección *Memoria Compartida con Gemini*).
3. Si el usuario ya tenía un `~/.gemini/GEMINI.md`, crea respaldo (`~/.gemini/GEMINI.md.bak`) y pregúntale si quiere fusionar sus reglas previas o reemplazarlo.
4. Escribe el archivo final en `~/.gemini/GEMINI.md`.
5. **Tip de portabilidad:** Si el usuario trabaja en varios equipos, recuérdale que puede respaldar su `~/.gemini/GEMINI.md` personal en un repositorio privado propio (sin colaboradores) o en su Google Drive personal.

---

### Paso 3 — Plugins oficiales del Marketplace (Sin cuentas obligatorias de seguridad)

Revisa `manifests/marketplace-plugins.json` y ayuda al usuario a instalar los plugins oficiales que le falten (usando el Marketplace de Antigravity):

| Plugin | Para qué sirve | Nota |
| :--- | :--- | :--- |
| `gemini-api` | Documentación oficial y skills de Gemini API | Sin OAuth extra. |
| `modern-web-guidance-plugin` | Buenas prácticas web modernas (Chrome) | Sin OAuth extra. |
| `gdocs`, `gdrive`, `gmail` | Integración con Google Workspace y Memoria Compartida | Opcionales si no usa Drive/Gmail; requieren iniciar sesión OAuth con su propia cuenta de Google. |
| `chrome-devtools-plugin` *(opcional)* | Inspección DOM, consola, red y rendimiento en Chrome real | Útil para desarrollo frontend/web. |
| `android-cli-plugin` *(opcional)* | Desarrollo móvil Android | Solo si desarrolla apps Android. |
| `sonarqube` *(opcional)* | Integración con SonarQube Cloud / Server | **No obligatorio.** La protección de secretos en prompts/escritura y la auditoría OWASP/CWE ya funcionan 100% en local y sin cuenta con `local-security-guard` + `cyber-neo` + `floorplan`. |

> **Escáneres locales OSS opcionales (0 cuentas):** Si el usuario quiere escaneo profundo adicional de historial Git o skills de terceros, puede instalar `gitleaks`, `semgrep`, `trivy` o `NVIDIA/SkillSpector` (`skillspector scan <ruta> --no-llm`). Ninguno exige cuenta.

---

### Paso 4 (Opcional) — Configurar Memoria Compartida con Gemini web

Si el usuario eligió activar esta función y ya autenticó `gdrive` y `gdocs`:

1. **Crea una carpeta en su Google Drive** llamada `Contexto IA - Gemini & Antigravity`.
2. **Crea un Google Doc dentro de esa carpeta** llamado `Contexto Maestro - Gemini & Antigravity` con estas secciones:
   - **1. Perfil y Preferencias** (resumen de su stack y estilo de trabajo).
   - **2. Proyectos Activos** (nombre, stack, objetivo y estado actual).
   - **3. Decisiones Técnicas Clave** (arquitectura, convenciones, restricciones).
   - **4. Bitácora de Sesiones y Avances** (tabla con columnas: `Fecha` | `Herramienta (Gemini / Antigravity)` | `Proyecto` | `Resumen de Avances` | `Siguientes Pasos`).
3. **Actualiza su `~/.gemini/GEMINI.md`** reemplazando `{{DRIVE_FOLDER_ID}}` y `{{MASTER_DOC_ID}}` con los IDs reales recién creados.
4. **Indícale cómo usarlo desde Gemini web:**
   - En Gemini web (con la extensión de Google Workspace activa), puede mencionar el documento con `@Google Drive Contexto Maestro - Gemini & Antigravity` para retomar contexto hecho en Antigravity, o pedirle a Antigravity *"sincroniza los avances de hoy en el documento maestro"* al terminar una sesión importante.

---

### Paso 5 — Guía rápida del día a día (tu nueva metodología)

Una vez terminado el setup, preséntale al usuario este resumen de cómo sacar el máximo provecho al entorno:

#### 1. Qué herramienta usar en cada situación
| Necesidad | Skill / Comando | Beneficio |
| :--- | :--- | :--- |
| Arrancar proyecto nuevo sin que la IA improvise | `project-blueprint` | Genera los 8 documentos base (PRD, Diseño, Arq, BD, Seguridad, Estilo, Pruebas, `AGENTS.md`). |
| Programación diaria limpia y ahorro de tokens | `ponytail` + `caveman` | `ponytail` fuerza YAGNI/diffs mínimos; `caveman`/`ultracave` recorta prosa conversacional. |
| Protección automática local contra secretos | `local-security-guard` (hooks activos) | Bloquea secretos en prompts y escrituras + `curl \| bash` 100% offline y sin cuenta. |
| Auditoría completa de seguridad (OWASP 2025 / CWE 25) | `cyber-neo` + `security-and-hardening` | Revisa secretos, lockfiles, cookies/sesiones, rate limiting, Docker y CI/CD sin SonarCloud. |
| Revisión de código antes de PR | `ponytail-review` o `code-review-and-quality` | Detecta bugs, riesgos de seguridad y sobre-ingeniería. |
| Entender un proyecto grande + auditar riesgos | `floorplan` | Mapeo offline (0 tokens) + Health Check de secretos, RLS, CORS y auth. |
| Planear feature compleja / TDD / debugging | `spec-driven-development`, `test-driven-development`, `debugging-and-error-recovery` | Menos retrabajo y pruebas antes de tocar lógica. |
| Revisar arquitectura sin sesgo | `egm` (`/egm:egm-review`, `egm-draft`) | Subagentes frescos (*Goldfish*) critican tu plan antes de codear. |
| SEO técnico, AI-SEO (GEO), contenido y pricing | `growth-seo` (`seo-audit`, `ai-seo`, `content-strategy`, `pricing`) | Optimiza indexación, citas en buscadores IA y monetización al lanzar productos. |
| Cumplimiento legal web | `web-legal-compliance` | Revisa licencias OSS, derechos de autor, IMPI, privacidad LFPDPPP/cookies y PROFECO. |
| Diseño UI / Frontend / UX | `impeccable`, `design-taste-frontend`, `refactoring-ui`, `ux-heuristics` | Interfaces con nivel de producción (sin look genérico). |
| Cuidar tu cuota semanal | `/compact` + elegir modelo según tarea | Compacta sesiones largas y reserva modelos pesados para arquitectura/auditorías. |

#### 2. Flujo estándar de trabajo en cualquier proyecto
1. Trabaja desde rama `develop` creando ramas `feat/*`, `fix/*` o `chore/*` (nunca commits directos a `main`).
2. Considera siempre los **3 pilares**: **Arquitectura sólida**, **Seguridad** y **Cumplimiento Legal**.
3. Sube cambios mediante **Pull Requests** detallados (contexto, cambios por archivo, seguridad y pruebas), con Assignee y Labels.
4. Si encuentras una skill o plugin nuevo en internet, **pídele primero a Antigravity que lo audite** bajo `SECURITY.md` antes de instalarlo.

#### 3. Cómo mantenerte actualizado en el futuro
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

#### 4. Cómo proponer una nueva skill o plugin
1. Haz un **Fork** de este repositorio y crea una rama desde `develop` (`feat/add-<nombre>`).
2. Audita el paquete siguiendo `SECURITY.md` y registra el dictamen en la tabla de auditorías.
3. Agrega la skill/plugin y actualiza `manifests/marketplace-plugins.json` (sin incluir datos personales ni secretos).
4. Abre un Pull Request hacia `develop` para revisión.
