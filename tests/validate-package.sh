#!/usr/bin/env bash
set -euo pipefail

package_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill="$package_root/skills/studio-shikagami"

test -f "$skill/SKILL.md"
test -f "$skill/agents/openai.yaml"
test -f "$skill/references/studio-examples.md"
test -f "$skill/references/cocos-windows.md"
test -f "$skill/references/backend-packet-data.md"
test -f "$skill/references/cocos-client-algorithm.md"
test -f "$skill/references/lead-programmer.md"
test -f "$package_root/AGENTS_STUDIO_SNIPPET.md"
test -x "$package_root/scripts/install.sh"
test -f "$package_root/scripts/install.ps1"
test -f "$package_root/scripts/install-lipeng.ps1"
test -f "$package_root/scripts/install-mark.ps1"
test -f "$package_root/scripts/install-zefeng.ps1"
test -f "$package_root/tests/validate-package.ps1"

for profile in lipeng mark zefeng; do
  test -f "$package_root/profiles/$profile/AGENTS_PROFILE.md"
  grep -q "STUDIO_PROFILE_BEGIN:$profile" "$package_root/profiles/$profile/AGENTS_PROFILE.md"
done

bash -n "$package_root/scripts/install.sh"
grep -q '^name: studio-shikagami$' "$skill/SKILL.md"
grep -q '\$studio-shikagami' "$skill/agents/openai.yaml"

if rg -n '/Users/kyouno|/Volumes/Garage|老大|鹏哥|鹿崽|CLAUDE_CONFIG_DIR|external_review|luzai-router-agent' "$package_root" \
  --glob '!**/validate-package.sh'; then
  echo "personal or machine-specific content found" >&2
  exit 1
fi

tmp="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp"
}
trap cleanup EXIT

mkdir -p "$tmp/project"
"$package_root/scripts/install.sh" "$tmp/project" >/dev/null
"$package_root/scripts/install.sh" "$tmp/project" >/dev/null
test "$(rg -c 'STUDIO_SHIKAGAMI_BEGIN' "$tmp/project/AGENTS.md")" = "1"
test -f "$tmp/project/skills/studio-shikagami/SKILL.md"
test -f "$tmp/project/skills/studio-shikagami/references/cocos-windows.md"
test -f "$tmp/project/skills/studio-shikagami/references/backend-packet-data.md"
test -f "$tmp/project/skills/studio-shikagami/references/cocos-client-algorithm.md"
test -f "$tmp/project/skills/studio-shikagami/references/lead-programmer.md"

python3 -c 'from html.parser import HTMLParser; from pathlib import Path; p=HTMLParser(); p.feed(Path("'"$package_root"'/HANDOFF.html").read_text(encoding="utf-8"))'

echo "validate-package: PASS"
