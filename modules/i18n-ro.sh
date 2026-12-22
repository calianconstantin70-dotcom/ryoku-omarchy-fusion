#!/usr/bin/env bash
apply_ro_protection() {
  if [[ -x "${HOME}/.local/bin/ryoku-aplica-romana" ]]; then
    "${HOME}/.local/bin/ryoku-aplica-romana" --quiet --no-restart || true
  fi
}
