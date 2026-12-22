#!/usr/bin/env bash
set -euo pipefail

# Ryoku Omarchy Fusion v1.0.0 — Instalator 2-în-1 (Ryoku Linux 2 + Omarchy 4.6.1 + Omaryo + 918 Teme)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${HOME}/.ryoku-omarchy-backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

for arg in "$@"; do
  [[ "${arg}" == "--dry-run" ]] && DRY_RUN=1
done

source "${SCRIPT_DIR}/modules/detect.sh"
source "${SCRIPT_DIR}/modules/omarchy-bridge.sh"
source "${SCRIPT_DIR}/modules/ryoku-suite.sh"
source "${SCRIPT_DIR}/modules/i18n-ro.sh"

run_step() {
  local label="$1"; shift
  echo "  [..] ${label}"
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "       (simulare --dry-run) $*"
    return 0
  fi
  "$@"
  echo "  [OK] ${label}"
}

do_backup() {
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "  [DRY-RUN] Backup automat ar fi creat în ${BACKUP_DIR}"
    return 0
  fi
  mkdir -p "${BACKUP_DIR}"
  for d in "${HOME}/.config/hypr" "${HOME}/.config/ryoku" "${HOME}/.config/omarchy" "${HOME}/.local/share/applications"; do
    [[ -e "$d" ]] && cp -a "$d" "${BACKUP_DIR}/" || true
  done
  echo "✅ Backup complet salvat în: ${BACKUP_DIR}"
}

do_restore() {
  local latest
  latest="$(ls -1dt "${HOME}/.ryoku-omarchy-backup/"* 2>/dev/null | head -n 1 || true)"
  if [[ -z "${latest}" || ! -d "${latest}" ]]; then
    echo "[EROARE] Nu există niciun backup în ~/.ryoku-omarchy-backup/." >&2
    exit 1
  fi
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "[DRY-RUN] S-ar restaura din: ${latest}"
    return 0
  fi
  for sub in hypr ryoku omarchy applications; do
    if [[ -d "${latest}/${sub}" ]]; then
      dest="${HOME}/.config/${sub}"
      [[ "${sub}" == "applications" ]] && dest="${HOME}/.local/share/applications"
      mkdir -p "${dest}"
      cp -a "${latest}/${sub}/." "${dest}/"
    fi
  done
  echo "✅ Sistem restaurat complet din ${latest}"
}

do_health_check() {
  echo "=== Diagnosticare & Reparare Automată Ryoku-Omarchy Fusion ==="
  detect_platform
  echo "  • Sistem detectat: ${DETECTED_OS}"
  echo "  • Skill AI OS: $([[ -f "${HOME}/.ryoku/RYOKU-SKILL.md" ]] && echo 'OK' || echo 'Lipsește')"
  echo "  • Traducere RO: $([[ -f "${HOME}/.config/ryoku/i18n/ro.json" ]] && echo 'OK' || echo 'Lipsește')"
  echo "  • vkBasalt conf: $([[ -f "${HOME}/.config/vkBasalt/vkBasalt.conf" ]] && echo 'OK' || echo 'Lipsește')"
  if [[ "${DRY_RUN}" == "0" && -x "${HOME}/.local/bin/ryoku-aplica-romana" ]]; then
    "${HOME}/.local/bin/ryoku-aplica-romana" --quiet --no-restart || true
  fi
}

menu_choice() {
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "1) Instalare Completa 2-in-1 (Ryoku + Omarchy 4.6.1 + Omaryo + 918 Teme — Recomandat)"
    return 0
  fi
  local opts=(
    "1) Instalare Completa 2-in-1 (Ryoku + Omarchy 4.6.1 + Omaryo + 918 Teme — Recomandat)"
    "2) Doar Modulul Ryoku + OmaTools peste un Omarchy 4.6.1 existent"
    "3) Doar Modulul Omarchy 4.6.1 + Omaryo + 918 Teme peste un Ryoku Linux 2 existent"
    "4) Diagnosticare & Reparare Automata (Health Check)"
    "5) Dezinstalare / Restaurare Completa din Backup"
  )
  if command -v fzf >/dev/null 2>&1; then
    printf '%s\n' "${opts[@]}" | fzf --height=55% --layout=reverse --border=rounded --prompt="Ryoku-Omarchy Fusion > "
  else
    printf '%s\n' "${opts[@]}"
    read -rp "Alege opțiunea [1-5]: " idx
    echo "${opts[$((idx-1))]}"
  fi
}

echo "========================================================================"
echo "  RYOKU • OMARCHY FUSION v1.0.0  (100% Limba Română • Mod $( [[ $DRY_RUN -eq 1 ]] && echo DRY-RUN || echo LIVE ))"
echo "========================================================================"
detect_platform
echo "Sistem detectat: ${DETECTED_OS}"

CHOICE="$(menu_choice)"
case "${CHOICE}" in
  1*)
    do_backup
    run_step "Configurare Omarchy 4.6.1 Menu + Omaryo + Marketplace 918 teme" setup_omarchy_layer
    run_step "Integrare Ryoku Hub + Bare + AI Agents + LACT/vkBasalt + OmaTools" setup_ryoku_layer
    run_step "Sincronizare traduceri 100% Limba Română fără suprascriere" apply_ro_protection
    ;;
  2*)
    do_backup
    run_step "Instalare unelte Ryoku-* + Crash Doctor + AI Agents + OmaTools RO" setup_ryoku_layer
    run_step "Sincronizare traduceri 100% Limba Română" apply_ro_protection
    ;;
  3*)
    do_backup
    run_step "Activare Omarchy 4.6.1 Menu + Omaryo + Marketplace 918 teme" setup_omarchy_layer
    run_step "Sincronizare protecție Limba Română" apply_ro_protection
    ;;
  4*)
    do_health_check
    ;;
  5*)
    do_restore
    ;;
  *)
    echo "Ieșire."
    ;;
esac
echo "✅ Gata!"
