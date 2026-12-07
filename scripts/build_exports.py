#!/usr/bin/env python3
"""Build per-agent exports of every skill into dist/.

dist/
  skills/<name>/            Plain skill folders (+ agents/openai.yaml for ChatGPT/Codex UI).
                            Copy into any skills directory: ~/.claude/skills, ~/.agents/skills
                            (Codex, Gemini CLI, GitHub Copilot), ~/.gemini/skills,
                            ~/.copilot/skills.
  zip/<name>.zip            Zip with the skill folder at the top. Upload to Claude.ai, ChatGPT,
                            the Gemini app, and Gemini Enterprise.
  zip-root/<name>.zip       Zip with SKILL.md at the archive root. Required by Microsoft 365
                            Copilot (Agent Builder and Copilot Chat skills).
  bundles/<plugin>.zip      All skills of one plugin, each in its own folder.
  release/                  Flat, uniquely named copies for GitHub release assets:
                            <skill>.zip (folder layout) and <skill>-m365.zip (root layout).
  manifest.json             Index of every skill with its plugin and description.

Standard library only; runs on Python 3.9+.
"""

from __future__ import annotations

import json
import re
import shutil
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"


def frontmatter(text: str) -> dict[str, str]:
    end = text.find("\n---", 4)
    fields: dict[str, str] = {}
    for line in text[4:end].splitlines():
        m = re.match(r"^([A-Za-z_-]+):\s*(.*)$", line)
        if m:
            fields[m.group(1)] = m.group(2).strip().strip('"')
    return fields


def title(name: str) -> str:
    return " ".join(w.capitalize() for w in name.split("-"))


def openai_yaml(name: str, description: str) -> str:
    short = description.split(". ")[0].rstrip(".")
    if len(short) > 120:
        short = short[:117].rstrip() + "..."
    short = short.replace('"', "'")
    return (
        "interface:\n"
        f'  display_name: "{title(name)}"\n'
        f'  short_description: "{short}"\n'
        "policy:\n"
        "  allow_implicit_invocation: true\n"
    )


def zip_dir(src: Path, dest: Path, arc_prefix: str) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED) as zf:
        for f in sorted(src.rglob("*")):
            if f.is_file():
                rel = f.relative_to(src).as_posix()
                zf.write(f, f"{arc_prefix}{rel}" if arc_prefix else rel)


def main() -> int:
    if DIST.exists():
        shutil.rmtree(DIST)
    market = json.loads((ROOT / ".claude-plugin" / "marketplace.json").read_text())
    index = []
    for plugin in market["plugins"]:
        pdir = ROOT / plugin["source"]
        bundle = DIST / "bundles" / f"{plugin['name']}.zip"
        bundle.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(bundle, "w", zipfile.ZIP_DEFLATED) as bz:
            for skill_md in sorted(pdir.glob("skills/*/SKILL.md")):
                src = skill_md.parent
                fm = frontmatter(skill_md.read_text(encoding="utf-8"))
                name = fm["name"]
                out = DIST / "skills" / name
                shutil.copytree(src, out)
                (out / "agents").mkdir(exist_ok=True)
                (out / "agents" / "openai.yaml").write_text(openai_yaml(name, fm["description"]))
                zip_dir(out, DIST / "zip" / f"{name}.zip", f"{name}/")
                zip_dir(out, DIST / "zip-root" / f"{name}.zip", "")
                release = DIST / "release"
                release.mkdir(exist_ok=True)
                shutil.copy(DIST / "zip" / f"{name}.zip", release / f"{name}.zip")
                shutil.copy(DIST / "zip-root" / f"{name}.zip", release / f"{name}-m365.zip")
                for f in sorted(out.rglob("*")):
                    if f.is_file():
                        bz.write(f, f"{name}/{f.relative_to(out).as_posix()}")
                index.append(
                    {"name": name, "plugin": plugin["name"], "description": fm["description"]}
                )
    (DIST / "manifest.json").write_text(json.dumps(index, indent=2) + "\n")
    print(f"✓ exported {len(index)} skills from {len(market['plugins'])} plugins to dist/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
