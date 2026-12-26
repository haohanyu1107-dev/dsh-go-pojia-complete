#!/usr/bin/env bash
# 安装技能: skills/dsh-go + skills/library -> $DSH_HOME/skills
set -euo pipefail
ROOT="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
DSH_HOME="${2:-${DSH_HOME:-$HOME/.dsh}}"
mkdir -p "$DSH_HOME/skills"
cp -a "$ROOT/skills/dsh-go/." "$DSH_HOME/skills/"
cp -a "$ROOT/skills/library/." "$DSH_HOME/skills/"
echo "    [OK] skills -> $DSH_HOME/skills（dsh-go $(find "$ROOT/skills/dsh-go" -name SKILL.md | wc -l) + library $(find "$ROOT/skills/library" -name SKILL.md | wc -l) = 共 $(find "$ROOT/skills" -name SKILL.md | wc -l) 个 SKILL.md）"
