#!/usr/bin/env bash
# Sincroniza la configuración compartida de Antigravity (skills y plugins custom auditados)
# entre este repositorio y el perfil local del usuario (~/.gemini) en macOS y Linux.
# Por privacidad, este repositorio público nunca sobrescribe ni exporta ~/.gemini/GEMINI.md.
#
# Uso:
#   ./scripts/sync.sh --mode apply [--dry-run] [--skip-rules]
#   ./scripts/sync.sh --mode export [--dry-run] [--skip-rules]

set -euo pipefail

MODE="apply"
DRY_RUN=0
SKIP_RULES=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode|-m)
      MODE="${2:-}"
      shift 2
      ;;
    --dry-run|-n)
      DRY_RUN=1
      shift
      ;;
    --skip-rules)
      SKIP_RULES=1
      shift
      ;;
    -h|--help)
      sed -n '2,8p' "$0"
      exit 0
      ;;
    *)
      echo "Opción desconocida: $1" >&2
      exit 1
      ;;
  esac
done

if [[ "$MODE" != "apply" && "$MODE" != "export" ]]; then
  echo "Modo inválido: $MODE (usa 'apply' o 'export')" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
GEMINI_HOME="${HOME}/.gemini"
CONFIG_HOME="${GEMINI_HOME}/config"

CUSTOM_SKILLS=("web-legal-compliance" "project-blueprint")
CUSTOM_PLUGINS=("local-security-guard" "cyber-neo" "caveman" "growth-seo" "impeccable" "taste-skill" "wondelai-ux-design" "ponytail" "agent-skills" "floorplan" "egm")
MARKETPLACE_PLUGINS=("gdocs" "gdrive" "gmail" "gemini-api" "modern-web-guidance-plugin")

sync_dir() {
  local src="$1"
  local dst="$2"

  if [[ ! -d "$src" ]]; then
    echo "WARN: Origen no encontrado: $src" >&2
    return 0
  fi

  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[DRY-RUN] Sincronizaría '$src' -> '$dst'"
    return 0
  fi

  mkdir -p "$dst"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a \
      --exclude='.git' \
      --exclude='auth.json' \
      --exclude='remote_auth.json' \
      --exclude='oauth_creds.json' \
      --exclude='antigravity-oauth-token' \
      --exclude='.env' \
      --exclude='.env.*' \
      --exclude='*.pem' \
      --exclude='*.key' \
      "$src/" "$dst/"
  else
    cp -R "$src/." "$dst/"
    find "$dst" \( -name 'auth.json' -o -name 'remote_auth.json' -o -name '.env' -o -name '*.key' -o -name '*.pem' \) -delete
  fi
}

if [[ "$MODE" == "apply" ]]; then
  echo "=== Aplicando skills y plugins de Antigravity desde el repo ==="

  if [[ "$SKIP_RULES" -eq 1 ]]; then
    echo "Omitiendo reglas globales (GEMINI.md) por --skip-rules"
  elif [[ -f "$GEMINI_HOME/GEMINI.md" ]]; then
    echo "OK: Tu GEMINI.md personal se conserva intacto ($GEMINI_HOME/GEMINI.md)"
  else
    echo "INFO: Aún no tienes $GEMINI_HOME/GEMINI.md. Sigue ONBOARDING.md para generarlo desde templates/GEMINI.template.md."
  fi

  for skill in "${CUSTOM_SKILLS[@]}"; do
    sync_dir "$REPO_ROOT/skills/$skill" "$CONFIG_HOME/skills/$skill"
    [[ "$DRY_RUN" -eq 0 ]] && echo "OK: Skill sincronizada -> $skill"
  done

  for plugin in "${CUSTOM_PLUGINS[@]}"; do
    sync_dir "$REPO_ROOT/plugins/$plugin" "$CONFIG_HOME/plugins/$plugin"
    [[ "$DRY_RUN" -eq 0 ]] && echo "OK: Plugin custom sincronizado -> $plugin"
  done

  echo ""
  echo "=== Verificando plugins oficiales del Marketplace ==="
  if command -v agy >/dev/null 2>&1; then
    INSTALLED="$(agy plugin list 2>/dev/null || true)"
    for mp in "${MARKETPLACE_PLUGINS[@]}"; do
      if grep -qE "^- ${mp} \(" <<< "$INSTALLED"; then
        echo "  [OK] $mp"
      else
        echo "  [FALTA] $mp (revisar manifests/marketplace-plugins.json)"
      fi
    done
  else
    echo "WARN: Comando 'agy' no encontrado en PATH."
  fi

  echo ""
  echo "Recuerda: GEMINI.md personal, tokens OAuth, mcp_config.json y hooks.json NO se sobrescriben automáticamente por privacidad y seguridad."
else
  echo "=== Exportando skills y plugins locales de ~/.gemini hacia el repo ==="
  echo "INFO: GEMINI.md personal no se exporta a este repositorio público por privacidad."

  for skill in "${CUSTOM_SKILLS[@]}"; do
    sync_dir "$CONFIG_HOME/skills/$skill" "$REPO_ROOT/skills/$skill"
    [[ "$DRY_RUN" -eq 0 ]] && echo "OK: Skill exportada -> $skill"
  done

  for plugin in "${CUSTOM_PLUGINS[@]}"; do
    sync_dir "$CONFIG_HOME/plugins/$plugin" "$REPO_ROOT/plugins/$plugin"
    [[ "$DRY_RUN" -eq 0 ]] && echo "OK: Plugin custom exportado -> $plugin"
  done

  echo ""
  echo "Siguiente paso: revisa 'git status' y 'git diff' para confirmar que no hay datos personales ni secretos antes de abrir PR."
fi
