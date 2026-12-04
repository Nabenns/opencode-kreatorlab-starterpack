#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: ./install.sh [--source DIR] [--dest DIR] [--dry-run]

Copy the four locally-owned skill directories into OpenCode's global skills directory.
No network access is performed.

Options:
  --source DIR  Source directory (default: ~/.claude/skills)
  --dest DIR    Destination (default: ~/.config/opencode/skills)
  --dry-run     Print planned copies without changing files
  -h, --help    Show this help
USAGE
}

source_dir="${HOME}/.claude/skills"
dest_dir="${HOME}/.config/opencode/skills"
dry_run=false
skill_ids=(
  kreatorlab-motion-3d
  kreatorlab-motion-graphics
  kreatorlab-video-editor
  voynann-naskah
)

while (($#)); do
  case "$1" in
    --source)
      (($# >= 2)) || { echo "Missing value for --source" >&2; exit 2; }
      source_dir="$2"
      shift 2
      ;;
    --dest)
      (($# >= 2)) || { echo "Missing value for --dest" >&2; exit 2; }
      dest_dir="$2"
      shift 2
      ;;
    --dry-run)
      dry_run=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

for skill_id in "${skill_ids[@]}"; do
  src="${source_dir%/}/${skill_id}"
  if [[ ! -d "$src" || ! -f "$src/SKILL.md" ]]; then
    echo "Missing source or SKILL.md: $src" >&2
    exit 1
  fi
  dest="${dest_dir%/}/${skill_id}"
  if [[ -e "$dest" ]]; then
    echo "Destination already exists, refusing to overwrite: $dest" >&2
    exit 1
  fi
done

for skill_id in "${skill_ids[@]}"; do
  src="${source_dir%/}/${skill_id}"
  dest="${dest_dir%/}/${skill_id}"
  if [[ "$dry_run" == true ]]; then
    printf 'Would copy: %s -> %s\n' "$src" "$dest"
  else
    mkdir -p "$dest_dir"
    cp -R "$src" "$dest"
    printf 'Copied: %s\n' "$dest"
  fi
done

if [[ "$dry_run" == true ]]; then
  echo "Dry run complete; no files changed."
else
  echo "Install complete. Restart OpenCode to refresh skill discovery."
fi
