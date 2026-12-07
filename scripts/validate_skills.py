#!/usr/bin/env python3
"""Validate skills, plugin manifests, MCP recipes, and the catalog.

Checks each plugins/*/skills/*/SKILL.md against the Agent Skills spec
(https://agentskills.io/specification), that marketplace entries match plugin
manifests, that MCP recipes parse, and that docs/catalog.md lists every skill.
Standard library only. Exit code 1 on any error.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NAME_RE = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
errors: list[str] = []


def err(path: Path, msg: str) -> None:
    errors.append(f"{path.relative_to(ROOT)}: {msg}")


def frontmatter(path: Path) -> dict[str, str]:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        err(path, "missing YAML frontmatter")
        return {}
    end = text.find("\n---", 4)
    if end == -1:
        err(path, "unterminated frontmatter")
        return {}
    fields: dict[str, str] = {}
    for line in text[4:end].splitlines():
        m = re.match(r"^([A-Za-z_-]+):\s*(.*)$", line)
        if m:
            fields[m.group(1)] = m.group(2).strip().strip('"')
    if len(text) > 20000:
        err(
            path,
            f"SKILL.md is {len(text)} chars; Microsoft 365 Copilot caps it at 20,000",
        )
    body_lines = text[end + 4 :].count("\n")
    if body_lines > 500:
        err(path, f"body is {body_lines} lines; keep SKILL.md under 500")
    return fields


def check_skill(skill_md: Path) -> str | None:
    fm = frontmatter(skill_md)
    name, desc = fm.get("name", ""), fm.get("description", "")
    folder = skill_md.parent.name
    if not name:
        err(skill_md, "missing name")
    elif len(name) > 64 or not NAME_RE.match(name):
        err(skill_md, f"invalid name '{name}'")
    elif name != folder:
        err(skill_md, f"name '{name}' must match folder '{folder}'")
    if not desc:
        err(skill_md, "missing description")
    elif len(desc) > 1024:
        err(skill_md, f"description is {len(desc)} chars (max 1024)")
    elif "use when" not in desc.lower():
        err(skill_md, "description should say when to use it ('Use when ...')")
    for ref in re.findall(r"`((?:references|assets|scripts)/[^`]+)`", skill_md.read_text()):
        if not (skill_md.parent / ref).exists():
            err(skill_md, f"references missing file {ref}")
    return name or None


def main() -> int:
    market = ROOT / ".claude-plugin" / "marketplace.json"
    data = json.loads(market.read_text())
    for key in ("name", "owner", "plugins"):
        if key not in data:
            err(market, f"missing '{key}'")
    skills: list[str] = []
    for entry in data.get("plugins", []):
        pdir = ROOT / entry["source"]
        manifest = pdir / ".claude-plugin" / "plugin.json"
        if not manifest.exists():
            err(market, f"plugin '{entry['name']}' has no {manifest.relative_to(ROOT)}")
            continue
        if json.loads(manifest.read_text()).get("name") != entry["name"]:
            err(manifest, f"name must equal marketplace entry '{entry['name']}'")
        for skill_md in sorted(pdir.glob("skills/*/SKILL.md")):
            if n := check_skill(skill_md):
                skills.append(n)
    listed = {p.name for p in (ROOT / "plugins").iterdir() if p.is_dir()}
    declared = {e["name"] for e in data.get("plugins", [])}
    for extra in listed - declared:
        err(ROOT / "plugins" / extra, "plugin folder not listed in marketplace.json")
    for recipe in sorted((ROOT / "mcp-recipes").glob("*.json")):
        r = json.loads(recipe.read_text())
        for key in ("name", "display_name", "description", "config", "setup", "homepage"):
            if key not in r:
                err(recipe, f"missing '{key}'")
    catalog = (ROOT / "docs" / "catalog.md").read_text()
    for s in skills:
        if f"`{s}`" not in catalog:
            err(ROOT / "docs" / "catalog.md", f"skill '{s}' is not listed")
    sys.path.insert(0, str(ROOT / "scripts"))
    from update_skill_index import INDEX, render

    if not INDEX.exists() or INDEX.read_text(encoding="utf-8") != render():
        err(INDEX, "out of date; run python3 scripts/update_skill_index.py")
    for page in ("START-HERE.md", "llms.txt"):
        if not (ROOT / page).exists():
            errors.append(f"{page} is missing (onboarding entry point)")
    if len(set(skills)) != len(skills):
        errors.append("duplicate skill names across plugins")
    for e in errors:
        print(f"✗ {e}")
    print(f"{'✗' if errors else '✓'} {len(skills)} skills, {len(declared)} plugins checked")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
