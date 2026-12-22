#!/usr/bin/env bash
setup_ryoku_layer() {
  mkdir -p "${HOME}/.local/bin" "${HOME}/.ryoku" "${HOME}/.config/vkBasalt"
  if [[ -d "${HOME}/.local/bin" ]]; then
    chmod +x "${HOME}/.local/bin"/ryoku-* 2>/dev/null || true
  fi
}
