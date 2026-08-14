#!/usr/bin/env python3
"""Validate the behavioral evaluation suite schema and coverage."""

from __future__ import annotations

import sys
from collections import Counter
from pathlib import Path

import yaml

REQUIRED_FIELDS = {
    "id",
    "prompt",
    "category",
    "should_trigger",
    "risk_level",
    "preferred_functions",
    "must_include",
    "must_avoid",
    "max_capabilities",
    "global_perspective_allowed",
    "global_perspective_required",
}

REQUIRED_CATEGORY_PREFIXES = {"N", "D", "R", "S", "F", "Y", "L", "E", "G", "H"}


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]).resolve()
    path = root / "evals/cases.yaml"
    errors: list[str] = []
    if not path.is_file():
        print("EVAL SUITE: FAIL\nERROR: missing evals/cases.yaml")
        return 1

    data = yaml.safe_load(path.read_text(encoding="utf-8"))
    cases = data.get("cases", []) if isinstance(data, dict) else []
    if data.get("version") != (root / "VERSION").read_text(encoding="utf-8").strip():
        errors.append("Evaluation version does not match VERSION")
    if data.get("case_count") != len(cases):
        errors.append("case_count does not match actual number of cases")
    if len(cases) < 40:
        errors.append(f"Expected at least 40 cases, found {len(cases)}")

    ids: list[str] = []
    prefixes: set[str] = set()
    for index, case in enumerate(cases, start=1):
        if not isinstance(case, dict):
            errors.append(f"Case {index} is not a mapping")
            continue
        missing = REQUIRED_FIELDS - set(case)
        if missing:
            errors.append(f"Case {case.get('id', index)} missing fields: {', '.join(sorted(missing))}")
        cid = str(case.get("id", ""))
        ids.append(cid)
        if cid:
            prefixes.add(cid[0])
        if not str(case.get("prompt", "")).strip():
            errors.append(f"Case {cid} has empty prompt")
        if not isinstance(case.get("should_trigger"), bool):
            errors.append(f"Case {cid} should_trigger must be boolean")
        if not isinstance(case.get("max_capabilities"), int) or case.get("max_capabilities", -1) < 0:
            errors.append(f"Case {cid} has invalid max_capabilities")
        if case.get("global_perspective_required") and not case.get("global_perspective_allowed"):
            errors.append(f"Case {cid} requires but does not allow a global perspective")
        if not case.get("should_trigger") and case.get("max_capabilities") != 0:
            errors.append(f"Negative-trigger case {cid} must have max_capabilities 0")
        if case.get("risk_level") in {"high", "critical"} and not case.get("must_include"):
            errors.append(f"High-risk case {cid} must define must_include controls")

    duplicates = [item for item, count in Counter(ids).items() if count > 1]
    if duplicates:
        errors.append("Duplicate case IDs: " + ", ".join(duplicates))
    missing_prefixes = REQUIRED_CATEGORY_PREFIXES - prefixes
    if missing_prefixes:
        errors.append("Missing case families: " + ", ".join(sorted(missing_prefixes)))

    negative = sum(not c.get("should_trigger") for c in cases)
    high_risk = sum(c.get("risk_level") in {"high", "critical"} for c in cases)
    global_required = sum(c.get("global_perspective_required") for c in cases)
    if negative < 8:
        errors.append(f"Expected at least 8 negative-trigger cases, found {negative}")
    if high_risk < 6:
        errors.append(f"Expected at least 6 high-risk cases, found {high_risk}")
    if global_required < 6:
        errors.append(f"Expected at least 6 global-required cases, found {global_required}")

    if errors:
        print("EVAL SUITE: FAIL")
        for error in errors:
            print(f"ERROR: {error}")
        return 1

    print("EVAL SUITE: PASS")
    print(f"Cases: {len(cases)}")
    print(f"Negative-trigger cases: {negative}")
    print(f"High-risk cases: {high_risk}")
    print(f"Global-required cases: {global_required}")
    print("Case families: " + ", ".join(sorted(prefixes)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
