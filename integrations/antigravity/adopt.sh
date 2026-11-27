#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

TARGETS=("${HOME}/.gemini/config")
if [[ -n "${GEMINI_HOME:-}" && "${GEMINI_HOME}" != "${HOME}/.gemini" ]]; then
  TARGETS+=("${GEMINI_HOME}/config")
fi

SKILL_DIRS=()
while IFS= read -r dir; do
  SKILL_DIRS+=("$dir")
done < <(
  find "${REPO_ROOT}/skills" "${REPO_ROOT}/tools" "${REPO_ROOT}/external" \
    -mindepth 2 -maxdepth 4 -name "SKILL.md" -exec dirname {} \; | sort -u
)

link_item() {
  local src="$1"
  local dest="$2"

  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink "$dest")"
    if [[ "$current" == "$src" ]]; then
      return 0
    fi
    if [[ "$current" == "${REPO_ROOT}/"* ]]; then
      ln -sfn "$src" "$dest"
      echo "updated: $dest -> $src"
      return 0
    fi
    echo "CONFLICT (symlink to other target): $dest -> $current (skipped)" >&2
    return 1
  elif [[ -e "$dest" ]]; then
    echo "CONFLICT (existing non-symlink): $dest (skipped)" >&2
    return 1
  else
    ln -s "$src" "$dest"
    echo "linked: $dest -> $src"
  fi
}

conflicts=0

for cfg_dir in "${TARGETS[@]}"; do
  echo "=== Adopting into ${cfg_dir} ==="
  mkdir -p "${cfg_dir}/skills"

  # Remove broken symlinks in skills/ that pointed into this repo
  while IFS= read -r -d '' link; do
    target="$(readlink "$link")"
    if [[ "$target" == "${REPO_ROOT}/"* && ! -e "$link" ]]; then
      rm "$link"
      echo "removed broken symlink: $link -> $target"
    fi
  done < <(find "${cfg_dir}/skills" -maxdepth 1 -type l -print0)

  link_item "${REPO_ROOT}/AGENTS.md" "${cfg_dir}/AGENTS.md" || ((conflicts++)) || true

  for skill_dir in "${SKILL_DIRS[@]}"; do
    skill_name="$(basename "$skill_dir")"
    link_item "$skill_dir" "${cfg_dir}/skills/${skill_name}" || ((conflicts++)) || true
  done
done

if (( conflicts > 0 )); then
  echo "Completed with ${conflicts} conflict(s)." >&2
  exit 1
fi

echo "Done. Linked ${#SKILL_DIRS[@]} skills into ${#TARGETS[@]} config target(s)."
