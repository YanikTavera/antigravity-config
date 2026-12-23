# Local Security Guard — Protocolo Local de Secretos y Seguridad (Sin Cuenta)

Estas reglas sustituyen la dependencia obligatoria de servicios cloud (como SonarQube Cloud) con controles 100% locales y sin cuentas externas:

1. **Escaneo de secretos en prompts (PreInvocation):**
   - El hook local `local-security-guard` inspecciona automáticamente cada prompt antes de enviarlo al modelo.
   - Si a pesar del hook detectas una credencial real en texto del usuario (API key, contraseña, llave privada SSH/PGP/TLS, cadena de conexión con credenciales, token OAuth/Bearer o cookie de sesión), **detente de inmediato**, advierte al usuario que pudo quedar expuesta en historial/logs y recomiéndale rotarla en el origen antes de continuar.

2. **Cero secretos hardcodeados en código o commits:**
   - El hook `PreToolUse` bloquea escrituras con credenciales reales y comandos riesgosos (`curl | bash`, `irm | iex`, exfiltración de `~/.ssh` o tokens OAuth).
   - Antes de hacer `git commit` o abrir Pull Request, verifica `git diff --cached` y ejecuta un escaneo local de secretos (`python <cyber-neo>/scripts/scan_secrets.py --staged-only`, `gitleaks protect --staged` si está instalado, o el Health Check de `floorplan`).

3. **Auditoría profunda local de proyectos:**
   - Para auditorías completas (OWASP Top 10:2025, CWE Top 25, cookies/sesiones, rate limiting, RLS, CORS, lockfiles, Docker y CI/CD), usa la skill `cyber-neo` en conjunto con `security-and-hardening` y `floorplan`.
