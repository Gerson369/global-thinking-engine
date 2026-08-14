#!/usr/bin/env python3
"""Static routing and control regression checks for the thinking-engine skill."""

from __future__ import annotations

import sys
from pathlib import Path

ATOMIC_CASES = {
    "root-cause diagnosis": ["M016", "M014", "M021", "M018"],
    "two-option decision": ["M056", "M055", "M060", "M065"],
    "high-stakes irreversible choice": ["M060", "M061", "M062", "M087"],
    "forecast": ["M045", "M046", "M044", "M049"],
    "complex strategy": ["M021", "M031", "M067", "M077"],
    "content strategy": ["M109", "M019", "M081", "M099"],
    "KPI or incentive design": ["M042", "M078", "M079", "M021"],
    "negotiation": ["M082", "M077", "M080", "M081"],
    "risk review": ["M087", "M088", "M090", "M092"],
    "crisis": ["M031", "M097", "M095"],
    "learning plan": ["M115", "M116", "M117", "M118"],
    "creative ideation": ["M110", "M111", "M112", "M114"],
}

EXPERT_SIGNALS = {
    "Root-cause or causal claim": ["E004", "E012", "E024", "E032"],
    "Complex recurring system": ["E002", "E013", "E014", "E015", "E036"],
    "Forecast or uncertain decision": ["E005", "E006", "E007", "E009", "E023", "E024"],
    "Irreversible or high-downside choice": ["E010", "E020", "E021", "E022", "E033"],
    "Industry or competitive positioning": ["E037", "E038", "E039", "E040", "E041", "E042"],
    "Strategic interaction or negotiation": ["E043", "E044", "E045", "E046", "E047", "E048"],
    "Organization, metrics or motivation": ["E049", "E050", "E051", "E052", "E053", "E054"],
    "Innovation, adoption or platform": ["E055", "E056", "E057", "E058", "E059", "E060"],
    "Operations, flow or reliability": ["E061", "E062", "E063", "E064", "E065", "E066"],
    "Skill learning or behavior change": ["E067", "E068", "E069", "E070", "E071", "E072"],
    "Ambiguous definition or confused framing": ["E073", "E074", "E075", "E080", "E081"],
    "Explanation or structured diagnosis": ["E079", "E081", "E082", "E083", "E084"],
    "Accumulation, loops or delayed effects": ["E085", "E086", "E087", "E088", "E089", "E090"],
    "Complexity or causal identification": ["E091", "E092", "E093", "E094", "E095", "E096", "E097", "E098", "E099"],
    "Forecast process or rough quantitative estimate": ["E100", "E101", "E102", "E103"],
    "Decision process, reversibility or allocation": ["E104", "E105", "E106", "E107", "E108"],
    "Shared resources, safety or automation": ["E110", "E111", "E112", "E113", "E114"],
    "Creative search, facilitation or review": ["E115", "E116", "E117", "E118", "E119", "E120"],
}

GLOBAL_ROUTE_SIGNALS = {
    "Structural momentum or unfavorable field": ["G001", "G002", "G006"],
    "Knowing–doing gap": ["G004"],
    "Consent, dignity or protected boundaries": ["G009"],
    "Institutional fairness": ["G011"],
    "Slow historical structure": ["G019"],
    "Future generations or irreversible inheritance": ["G020"],
    "Signal, noise or lossy representation": ["G022"],
    "Infeasible optimization or scale explosion": ["G023"],
    "Persistent structural contradiction": ["G024"],
}


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1])
    routing = (root / "references/routing-matrix.md").read_text(encoding="utf-8")
    protocol = (root / "references/expert-selection-protocol.md").read_text(encoding="utf-8")
    global_protocol = (root / "references/global-perspective-selection-protocol.md").read_text(encoding="utf-8")
    formats = (root / "references/output-formats.md").read_text(encoding="utf-8")
    gates = (root / "references/quality-gates.md").read_text(encoding="utf-8")
    skill = (root / "SKILL.md").read_text(encoding="utf-8")
    errors: list[str] = []

    for case, models in ATOMIC_CASES.items():
        matching = [line for line in routing.splitlines() if f"| {case.lower()} |" in line.lower()]
        if len(matching) != 1:
            errors.append(f"Expected one atomic route row for {case}, found {len(matching)}")
            continue
        missing = [model for model in models if model not in matching[0]]
        if missing:
            errors.append(f"Atomic route {case} missing models: {', '.join(missing)}")

    for signal, cards in EXPERT_SIGNALS.items():
        matching = [line for line in routing.splitlines() if line.startswith(f"| {signal} |")]
        if len(matching) != 1:
            errors.append(f"Expected one expert route row for {signal}, found {len(matching)}")
            continue
        missing = [card for card in cards if card not in matching[0]]
        if missing:
            errors.append(f"Expert route {signal} missing cards: {', '.join(missing)}")

    for signal, cards in GLOBAL_ROUTE_SIGNALS.items():
        matching = [line for line in routing.splitlines() if line.startswith(f"| {signal} |")]
        if len(matching) != 1:
            errors.append(f"Expected one global route row for {signal}, found {len(matching)}")
            continue
        missing = [card for card in cards if card not in matching[0]]
        if missing:
            errors.append(f"Global route {signal} missing cards: {', '.join(missing)}")

    for term in ["结论", "风险", "行动", "置信度", "默认不展示"]:
        if term not in formats:
            errors.append(f"Output formats missing required concept: {term}")

    for phrase in [
        "Do not reveal private chain-of-thought",
        "separate facts",
        "strongest alternative",
        "stop conditions",
        "high-risk",
        "activation gate",
        "global-perspective-selection-protocol.md",
        "specialist handoff",
        "Hide model names",
    ]:
        if phrase.lower() not in skill.lower():
            errors.append(f"SKILL.md missing control: {phrase}")

    for phrase in [
        "Candidate scoring",
        "Granularity and family control",
        "Model conflict arbitration",
        "Mandatory routing rules",
        "Expert synthesis standard",
        "E115–E120",
    ]:
        if phrase not in protocol:
            errors.append(f"Expert selection protocol missing section/control: {phrase}")

    for phrase in [
        "Activation test",
        "Selection limits",
        "Routing",
        "Integration rules",
        "Conflict arbitration",
    ]:
        if phrase not in global_protocol:
            errors.append(f"Global selection protocol missing section/control: {phrase}")

    for phrase in ["触发检查", "父卡与子卡", "全球视角完整性", "权利", "专业"]:
        if phrase not in gates:
            errors.append(f"Quality gates missing control: {phrase}")

    if errors:
        print("REGRESSION: FAIL")
        for error in errors:
            print(f"ERROR: {error}")
        return 1

    print("REGRESSION: PASS")
    print(f"Atomic routing cases checked: {len(ATOMIC_CASES)}")
    print(f"Expert routing signals checked: {len(EXPERT_SIGNALS)}")
    print(f"Global routing signals checked: {len(GLOBAL_ROUTE_SIGNALS)}")
    print("Activation, output, safety, granularity and conflict controls checked")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
