#!/usr/bin/env bash
set -euo pipefail

package_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
project_root="${1:-}"

if [[ -z "$project_root" || ! -d "$project_root" ]]; then
  echo "Usage: scripts/install.sh /path/to/existing-project" >&2
  exit 2
fi

mkdir -p "$project_root/skills/studio-shikagami"
cp -R "$package_root/skills/studio-shikagami/." "$project_root/skills/studio-shikagami/"

agents_file="$project_root/AGENTS.md"
if [[ ! -f "$agents_file" ]]; then
  cp "$package_root/AGENTS_STUDIO_SNIPPET.md" "$agents_file"
elif grep -q 'STUDIO_SHIKAGAMI_BEGIN' "$agents_file"; then
  echo "[studio-shikagami] AGENTS.md already contains the workflow block"
else
  {
    printf '\n\n'
    cat "$package_root/AGENTS_STUDIO_SNIPPET.md"
  } >>"$agents_file"
fi

echo "[studio-shikagami] installed into: $project_root"
echo "[studio-shikagami] verify: test -f '$project_root/skills/studio-shikagami/SKILL.md'"
