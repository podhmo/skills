#!/usr/bin/env python3
"""Small local validator for the Agent Skills shape used in this repository."""

from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
errors = []
name_re = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")

for skill_md in sorted((ROOT / "skills").glob("*/SKILL.md")):
    skill_dir = skill_md.parent
    text = skill_md.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        errors.append(f"{skill_md}: missing YAML frontmatter")
        continue
    try:
        frontmatter = text.split("---\n", 2)[1]
    except IndexError:
        errors.append(f"{skill_md}: unterminated YAML frontmatter")
        continue
    fields = {}
    for line in frontmatter.splitlines():
        if not line.strip() or line.startswith(" ") or ":" not in line:
            continue
        key, value = line.split(":", 1)
        fields[key.strip()] = value.strip().strip('"')
    name = fields.get("name", "")
    description = fields.get("description", "")
    if name != skill_dir.name:
        errors.append(f"{skill_md}: name {name!r} != directory {skill_dir.name!r}")
    if not name_re.fullmatch(name):
        errors.append(f"{skill_md}: invalid skill name {name!r}")
    if not description:
        errors.append(f"{skill_md}: missing description")
    elif len(description) > 1024:
        errors.append(f"{skill_md}: description exceeds 1024 characters")

for path in sorted((ROOT / "skills").rglob("*.md")):
    text = path.read_text(encoding="utf-8")
    if "github.com/podhmo/" in text:
        errors.append(f"{path}: repository-specific podhmo URL in reusable skill content")

if errors:
    for error in errors:
        print(error, file=sys.stderr)
    sys.exit(1)
print("skills validated")
