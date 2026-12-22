#!/usr/bin/env bash
detect_platform() {
  if [[ -f /etc/os-release ]] && grep -qi "bazzite" /etc/os-release; then
    DETECTED_OS="Bazzite (rpm-ostree / immutable)"
  elif pacman -Q ryoku-shell >/dev/null 2>&1; then
    DETECTED_OS="Ryoku Linux 2 (CachyOS + Hyprland + Quickshell)"
  elif [[ -d "${HOME}/.local/share/omarchy" ]] || command -v omarchy >/dev/null 2>&1; then
    DETECTED_OS="Omarchy 4.6.1"
  else
    DETECTED_OS="Arch / CachyOS curat"
  fi
}
