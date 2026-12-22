#!/usr/bin/env bash
setup_omarchy_layer() {
  local plugins_dir="${HOME}/.config/omarchy/plugins"
  [[ -d "${HOME}/.config/ryoku/subshells/nomarchy/plugins" ]] && plugins_dir="${HOME}/.config/ryoku/subshells/nomarchy/plugins"
  mkdir -p "${plugins_dir}" "${HOME}/.config/omarchy/themes"
  if command -v omarchy >/dev/null 2>&1 && [[ ! -d "${plugins_dir}/tahayvr.theme-marketplace" ]]; then
    omarchy plugin add https://github.com/tahayvr/omarchy-theme-marketplace-plugin --enable >/dev/null 2>&1 || true
  fi
}
