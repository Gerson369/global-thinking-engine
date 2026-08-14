#!/usr/bin/env python3
"""Deterministic structural and coverage audit for the thinking-engine skill."""

from __future__ import annotations

import re
import sys
from pathlib import Path

import yaml

REQUIRED_EXPERT_FIELDS = [
    "**Catalog mapping:**",
    "**Source basis:**",
    "**Evidence status:**",
    "**Definition**",
    "**Use when**",
    "**Procedure**",
    "**Key questions**",
    "**Common failure**",
    "**Best combinations:**",
    "**Mini-example**",
]

EXTENDED_EXPERT_FIELDS = ["**Do not use as**", "**Update signal**"]

EXPERT_FILES = [
    "references/expert-foundations-01-06.md",
    "references/expert-decisions-07-12.md",
    "references/expert-systems-13-18.md",
    "references/expert-risk-19-24.md",
    "references/expert-action-25-30.md",
    "references/expert-bias-complexity-31-36.md",
    "references/expert-strategy-37-42.md",
    "references/expert-games-negotiation-43-48.md",
    "references/expert-organization-49-54.md",
    "references/expert-innovation-55-60.md",
    "references/expert-operations-61-66.md",
    "references/expert-learning-67-72.md",
    "references/expert-framing-73-78.md",
    "references/expert-diagnosis-79-84.md",
    "references/expert-system-dynamics-85-90.md",
    "references/expert-causal-complexity-91-96.md",
    "references/expert-identification-forecasting-97-102.md",
    "references/expert-decision-architecture-103-108.md",
    "references/expert-resilience-governance-109-114.md",
    "references/expert-creativity-review-115-120.md",
]

GLOBAL_FILES = [
    "references/global-east-asian-01-06.md",
    "references/global-ethics-07-12.md",
    "references/global-relational-interpretive-13-18.md",
    "references/global-history-information-19-24.md",
]

REQUIRED_GLOBAL_FIELDS = [
    "**Source basis:**",
    "**Evidence status:**",
    "**Definition**",
    "**Use when**",
    "**Do not use as**",
    "**Procedure**",
    "**Key questions**",
    "**Common failure**",
    "**Best combinations:**",
    "**Tension with:**",
    "**Mini-example**",
    "**Update signal**",
]


def expand_model_mapping(text: str) -> set[int]:
    values: set[int] = set()
    for start_s, end_s in re.findall(r"M(\d{3})(?:[–-]M?(\d{3}))?", text):
        start = int(start_s)
        end = int(end_s or start_s)
        values.update(range(start, end + 1))
    return values


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]).resolve()
    errors: list[str] = []
    warnings: list[str] = []

    required = [
        "SKILL.md",
        "VERSION",
        "CHANGELOG.md",
        "agents/openai.yaml",
        "references/model-catalog.md",
        "references/expert-core-120.md",
        "references/expert-core-72.md",
        "references/expert-core-36.md",
        "references/expert-selection-protocol.md",
        "references/expert-sources.md",
        "references/routing-matrix.md",
        "references/output-formats.md",
        "references/quality-gates.md",
        "references/examples.md",
        "references/source-map.md",
        "references/global-perspectives-core-24.md",
        "references/global-perspective-selection-protocol.md",
        "references/global-sources.md",
        "references/behavioral-evaluation.md",
        "evals/cases.yaml",
        "scripts/semantic_reference_check.py",
        "scripts/eval_suite_check.py",
        *EXPERT_FILES,
        *GLOBAL_FILES,
    ]
    for relative in required:
        if not (root / relative).is_file():
            errors.append(f"Missing required file: {relative}")

    if errors:
        print("AUDIT: FAIL")
        for item in errors:
            print(f"ERROR: {item}")
        return 1

    skill_text = (root / "SKILL.md").read_text(encoding="utf-8")
    version = (root / "VERSION").read_text(encoding="utf-8").strip()
    catalog = (root / "references/model-catalog.md").read_text(encoding="utf-8")
    expert_index = (root / "references/expert-core-120.md").read_text(encoding="utf-8")
    expert_paths = [root / relative for relative in EXPERT_FILES]
    expert = "\n".join(path.read_text(encoding="utf-8") for path in expert_paths)
    sources = (root / "references/expert-sources.md").read_text(encoding="utf-8")
    global_index = (root / "references/global-perspectives-core-24.md").read_text(encoding="utf-8")
    global_paths = [root / relative for relative in GLOBAL_FILES]
    global_text = "\n".join(path.read_text(encoding="utf-8") for path in global_paths)
    global_sources = (root / "references/global-sources.md").read_text(encoding="utf-8")
    routing = (root / "references/routing-matrix.md").read_text(encoding="utf-8")
    agent_text = (root / "agents/openai.yaml").read_text(encoding="utf-8")

    match = re.match(r"^---\n(.*?)\n---", skill_text, re.DOTALL)
    if not match:
        errors.append("SKILL.md frontmatter is invalid")
    else:
        frontmatter = yaml.safe_load(match.group(1))
        if set(frontmatter) != {"name", "description"}:
            errors.append("SKILL.md frontmatter must contain only name and description")
        if frontmatter.get("name") != "thinking-engine":
            errors.append("Skill name is not thinking-engine")
        description = frontmatter.get("description")
        if not isinstance(description, str) or len(description.strip()) < 120:
            errors.append("Skill description is too short or not a string")

    text_files = list(root.rglob("*.md")) + list(root.rglob("*.yaml")) + [root / "VERSION"]
    forbidden = re.compile(r"\bTODO\b|\[TODO|placeholder", re.IGNORECASE)
    for path in text_files:
        text = path.read_text(encoding="utf-8")
        if forbidden.search(text):
            errors.append(f"Template residue remains in {path.relative_to(root)}")
        if not text.strip():
            errors.append(f"Empty file: {path.relative_to(root)}")

    model_ids = [int(value) for value in re.findall(r"\| M(\d{3}) \|", catalog)]
    if model_ids != list(range(1, 121)):
        errors.append(f"Model IDs are not exactly M001-M120 in sequence; found {len(model_ids)} entries")
    if len(set(model_ids)) != len(model_ids):
        errors.append("Duplicate model IDs found")

    family_count = len(re.findall(r"^## \d+\. ", catalog, re.MULTILINE))
    if family_count != 12:
        errors.append(f"Expected 12 model families, found {family_count}")

    expert_matches = list(re.finditer(r"^## E(\d{3}) — (.+)$", expert, re.MULTILINE))
    expert_ids = [int(m.group(1)) for m in expert_matches]
    if expert_ids != list(range(1, 121)):
        errors.append(f"Expert IDs are not exactly E001-E120 in sequence; found {len(expert_ids)} cards")
    titles = [m.group(2).strip().lower() for m in expert_matches]
    if len(titles) != len(set(titles)):
        errors.append("Duplicate expert-card titles found")

    global_matches = list(re.finditer(r"^## G(\d{3}) — (.+)$", global_text, re.MULTILINE))
    global_ids = [int(m.group(1)) for m in global_matches]
    if global_ids != list(range(1, 25)):
        errors.append(f"Global IDs are not exactly G001-G024 in sequence; found {len(global_ids)} cards")
    global_titles = [m.group(2).strip().lower() for m in global_matches]
    if len(global_titles) != len(set(global_titles)):
        errors.append("Duplicate global-perspective titles found")

    global_source_numbers = [int(v) for v in re.findall(r"^\| GS(\d{2}) \|", global_sources, re.MULTILINE)]
    if global_source_numbers != list(range(1, 25)):
        errors.append(f"Global source IDs are not exactly GS01-GS24 in sequence; found {len(global_source_numbers)} records")
    global_source_ids = {f"GS{i:02d}" for i in range(1, 25)}

    source_numbers = [int(v) for v in re.findall(r"^\| S(\d{2,3}) \|", sources, re.MULTILINE)]
    if source_numbers != list(range(1, 113)):
        errors.append(f"Source IDs are not exactly S01-S112 in sequence; found {len(source_numbers)} records")
    source_ids = {f"S{i:02d}" for i in range(1, 113)}

    for i, match_obj in enumerate(expert_matches):
        start = match_obj.start()
        end = expert_matches[i + 1].start() if i + 1 < len(expert_matches) else len(expert)
        section = expert[start:end]
        expert_id = f"E{int(match_obj.group(1)):03d}"
        required_fields = list(REQUIRED_EXPERT_FIELDS)
        if int(match_obj.group(1)) >= 37:
            required_fields.extend(EXTENDED_EXPERT_FIELDS)
        for field in required_fields:
            if field not in section:
                errors.append(f"{expert_id} missing field: {field}")
        refs = set(re.findall(r"\bS\d{2,3}\b", section))
        if not refs:
            errors.append(f"{expert_id} has no source reference")
        missing_sources = sorted(refs - source_ids)
        if missing_sources:
            errors.append(f"{expert_id} references missing sources: {', '.join(missing_sources)}")
        if len(section.splitlines()) < 24:
            warnings.append(f"{expert_id} is unusually short: {len(section.splitlines())} lines")

    for i, match_obj in enumerate(global_matches):
        start = match_obj.start()
        end = global_matches[i + 1].start() if i + 1 < len(global_matches) else len(global_text)
        section = global_text[start:end]
        global_id = f"G{int(match_obj.group(1)):03d}"
        for field in REQUIRED_GLOBAL_FIELDS:
            if field not in section:
                errors.append(f"{global_id} missing field: {field}")
        refs = set(re.findall(r"\bGS\d{2}\b", section))
        if not refs:
            errors.append(f"{global_id} has no global source reference")
        missing_sources = sorted(refs - global_source_ids)
        if missing_sources:
            errors.append(f"{global_id} references missing global sources: {', '.join(missing_sources)}")
        if len(section.splitlines()) < 24:
            warnings.append(f"{global_id} is unusually short: {len(section.splitlines())} lines")

    valid_expert_ids = {f"E{i:03d}" for i in range(1, 121)}
    valid_model_ids = {f"M{i:03d}" for i in range(1, 121)}
    valid_global_ids = {f"G{i:03d}" for i in range(1, 25)}
    for path in expert_paths:
        text = path.read_text(encoding="utf-8")
        bad_e = sorted(set(re.findall(r"\bE\d{3}\b", text)) - valid_expert_ids)
        bad_m = sorted(set(re.findall(r"\bM\d{3}\b", text)) - valid_model_ids)
        if bad_e:
            errors.append(f"{path.name} has invalid expert references: {', '.join(bad_e)}")
        if bad_m:
            errors.append(f"{path.name} has invalid atomic model references: {', '.join(bad_m)}")

    for path in global_paths:
        text = path.read_text(encoding="utf-8")
        bad_e = sorted(set(re.findall(r"\bE\d{3}\b", text)) - valid_expert_ids)
        bad_m = sorted(set(re.findall(r"\bM\d{3}\b", text)) - valid_model_ids)
        bad_g = sorted(set(re.findall(r"\bG\d{3}\b", text)) - valid_global_ids)
        if bad_e:
            errors.append(f"{path.name} has invalid expert references: {', '.join(bad_e)}")
        if bad_m:
            errors.append(f"{path.name} has invalid atomic model references: {', '.join(bad_m)}")
        if bad_g:
            errors.append(f"{path.name} has invalid global references: {', '.join(bad_g)}")

    # Verify all atomic models have expert coverage in the unified index.
    mapped: set[int] = set()
    for line in expert_index.splitlines():
        if line.startswith("| E"):
            cells = [c.strip() for c in line.strip("|").split("|")]
            if len(cells) >= 3 and re.fullmatch(r"E\d{3}", cells[0]):
                mapped.update(expand_model_mapping(cells[2]))
    missing_atomic = sorted(set(range(1, 121)) - mapped)
    if missing_atomic:
        errors.append("Atomic models without expert coverage: " + ", ".join(f"M{i:03d}" for i in missing_atomic))

    if "E001" not in routing or "E120" not in routing:
        errors.append("Routing matrix does not include the complete Expert Core range")
    if "G001" not in routing or "G024" not in routing:
        errors.append("Routing matrix does not include the complete Global Perspective range")

    referenced = re.findall(r"`((?:references|scripts|evals)/[^`]+)`", skill_text)
    for relative in referenced:
        if not (root / relative).is_file():
            errors.append(f"Broken SKILL.md reference: {relative}")

    skill_lines = len(skill_text.splitlines())
    if skill_lines > 500:
        errors.append(f"SKILL.md is too long: {skill_lines} lines")
    elif skill_lines > 350:
        warnings.append(f"SKILL.md is relatively long: {skill_lines} lines")

    if f"Version: {version}" not in skill_text:
        errors.append("VERSION does not match SKILL.md")
    if version not in (root / "CHANGELOG.md").read_text(encoding="utf-8"):
        errors.append("VERSION is missing from CHANGELOG.md")
    if version not in expert_index or version not in expert or version not in sources:
        errors.append("VERSION does not match expert reference files")
    if version not in global_index or version not in global_text or version not in global_sources:
        errors.append("VERSION does not match global perspective files")

    for relative in EXPERT_FILES:
        if f"`{relative}`" not in expert_index:
            errors.append(f"Expert index missing family file reference: {relative}")
    for relative in GLOBAL_FILES:
        if f"`{relative}`" not in global_index:
            errors.append(f"Global index missing family file reference: {relative}")

    try:
        agent = yaml.safe_load(agent_text)
        interface = agent.get("interface", {})
        for key in ["display_name", "short_description", "default_prompt"]:
            if not interface.get(key):
                errors.append(f"agents/openai.yaml missing interface.{key}")
    except Exception as exc:
        errors.append(f"agents/openai.yaml YAML error: {exc}")

    if errors:
        print("AUDIT: FAIL")
        for item in errors:
            print(f"ERROR: {item}")
        for item in warnings:
            print(f"WARNING: {item}")
        return 1

    print("AUDIT: PASS")
    print(f"Skill root: {root}")
    print(f"Version: {version}")
    print(f"Atomic model entries: {len(model_ids)}")
    print(f"Atomic models with expert coverage: {len(mapped)}")
    print(f"Model families: {family_count}")
    print(f"Expert cards: {len(expert_ids)}")
    print(f"Expert source records: {len(source_numbers)}")
    print(f"Expert family files: {len(EXPERT_FILES)}")
    print(f"Global perspective cards: {len(global_ids)}")
    print(f"Global source records: {len(global_source_numbers)}")
    print(f"Global family files: {len(GLOBAL_FILES)}")
    print(f"SKILL.md lines: {skill_lines}")
    print(f"Referenced resources checked: {len(referenced)}")
    for item in warnings:
        print(f"WARNING: {item}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
