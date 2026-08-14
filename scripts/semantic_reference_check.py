#!/usr/bin/env python3
"""Validate semantic cross-references across E, M and G capability layers."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ALIASES: dict[str, set[str]] = {
    "E005": {"distribution", "distributions"},
    "E013": {"constraint", "constraint focus", "bottleneck"},
    "E017": {"incentive", "incentives", "agency"},
    "E023": {"scenario", "scenarios"},
    "E027": {"design thinking"},
    "E055": {"disruption", "disruptive innovation"},
    "E073": {"definition", "definitions", "boundary"},
    "E088": {"delay", "delays", "time delays"},
    "E095": {"counterfactual", "counterfactuals"},
    "E096": {"confounding", "confounder"},
    "E104": {"reversibility", "reversible decisions"},
    "G010": {"consequence", "consequences", "welfare"},
    "E009": {"expected value"},
    "E025": {"experiment", "experiments", "experimentation"},
    "E026": {"ooda"},
    "E038": {"five forces", "industry structure"},
    "E045": {"information asymmetry", "signaling", "screening", "adverse selection"},
    "E050": {"goodhart", "metrics", "metric gaming"},
    "E051": {"autonomy", "motivation"},
    "E054": {"ambidexterity", "exploration", "exploitation"},
    "E056": {"jtbd", "jobs to be done"},
    "E060": {"triz"},
    "E061": {"little law", "flow"},
    "E063": {"lean", "lean flow"},
    "E065": {"fmea"},
    "E066": {"pdsa", "pdca", "standard improvement"},
    "E083": {"fishbone", "ishikawa"},
    "E091": {"cynefin"},
    "E097": {"dag"},
    "E103": {"brier", "brier scoring"},
    "E107": {"mcda"},
    "E108": {"kelly"},
    "E109": {"lindy"},
    "E111": {"swiss cheese"},
    "E116": {"scamper"},
    "E117": {"six hats"},
    "E120": {"double diamond"},
    "M009": {"steelman"},
    "M053": {"range", "ranges", "interval", "intervals"},
    "M054": {"leading indicator", "leading indicators"},
    "M059": {"value of information"},
    "M061": {"real option", "real options"},
    "M096": {"robust", "robust reasoning", "minimax"},
}

STOPWORDS = {
    "and", "or", "the", "a", "an", "of", "to", "with", "for", "under", "style",
    "analysis", "reasoning", "control", "thinking", "judgment", "design", "use", "review",
}


def normalize(text: str) -> str:
    text = text.lower().replace("’", "'").replace("–", "-")
    text = re.sub(r"[^a-z0-9\u4e00-\u9fff]+", " ", text)
    return " ".join(text.split())


def tokens(text: str) -> set[str]:
    return {t for t in normalize(text).split() if len(t) > 2 and t not in STOPWORDS}


def parse_titles(root: Path) -> tuple[dict[str, str], dict[str, str], dict[str, str]]:
    expert: dict[str, str] = {}
    for path in root.glob("references/expert-*.md"):
        text = path.read_text(encoding="utf-8")
        for match in re.finditer(r"^## (E\d{3}) — (.+)$", text, re.MULTILINE):
            expert[match.group(1)] = match.group(2).strip()

    models: dict[str, str] = {}
    catalog = (root / "references/model-catalog.md").read_text(encoding="utf-8")
    for match in re.finditer(r"^\| (M\d{3}) \| ([^|]+) \|", catalog, re.MULTILINE):
        models[match.group(1)] = match.group(2).strip()

    global_cards: dict[str, str] = {}
    for path in root.glob("references/global-*.md"):
        text = path.read_text(encoding="utf-8")
        for match in re.finditer(r"^## (G\d{3}) — (.+)$", text, re.MULTILINE):
            global_cards[match.group(1)] = match.group(2).strip()

    return expert, models, global_cards


def reference_label_segments(line: str) -> list[tuple[str, str]]:
    """Extract ID and nearby human label from Best/Tension lines."""
    results: list[tuple[str, str]] = []
    # Ranges are validated for existence but not label matching.
    for match in re.finditer(r"\b([EMG]\d{3})(?:–([EMG]\d{3}))?", line):
        ident = match.group(1)
        if match.group(2):
            results.append((ident, ""))
            results.append((match.group(2), ""))
            continue
        tail = line[match.end():]
        # Stop at next reference or punctuation. Preserve only the short label, not the explanatory clause.
        next_ref = re.search(r"\b[EMG]\d{3}\b", tail)
        end = next_ref.start() if next_ref else len(tail)
        segment = tail[:end]
        segment = re.split(r"[,.;:]", segment, maxsplit=1)[0]
        segment = re.split(r"\b(?:when|where|while|if|because|under|after|before)\b", segment, maxsplit=1)[0]
        label = segment.strip(" :-–—")
        results.append((ident, label))
    return results


def label_matches(ident: str, label: str, canonical: str) -> bool:
    if not label:
        return True
    nlabel = normalize(label)
    if not nlabel:
        return True
    if any(normalize(alias) in nlabel or nlabel in normalize(alias) for alias in ALIASES.get(ident, set())):
        return True
    ctokens = tokens(canonical)
    ltokens = tokens(label)
    if ctokens & ltokens:
        return True
    # Allow concise initialisms from canonical words.
    initials = "".join(word[0] for word in normalize(canonical).split() if word not in STOPWORDS)
    return len(nlabel) >= 3 and nlabel == initials


def main() -> int:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]).resolve()
    experts, models, globals_ = parse_titles(root)
    canonical = {**experts, **models, **globals_}
    errors: list[str] = []

    if sorted(experts) != [f"E{i:03d}" for i in range(1, 121)]:
        errors.append("Expert title map is not exactly E001-E120")
    if sorted(models) != [f"M{i:03d}" for i in range(1, 121)]:
        errors.append("Model title map is not exactly M001-M120")
    if sorted(globals_) != [f"G{i:03d}" for i in range(1, 25)]:
        errors.append("Global perspective title map is not exactly G001-G024")

    files = list(root.glob("references/expert-*.md")) + list(root.glob("references/global-*.md"))
    for path in sorted(files):
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
            if not (line.startswith("**Best combinations:**") or line.startswith("**Tension with:**")):
                continue
            for ident, label in reference_label_segments(line):
                if ident not in canonical:
                    errors.append(f"{path.name}:{number} invalid reference {ident}")
                    continue
                if not label_matches(ident, label, canonical[ident]):
                    errors.append(
                        f'{path.name}:{number} semantic mismatch: {ident} labeled "{label}" '
                        f'but canonical title is "{canonical[ident]}"'
                    )

    source_path = root / "references/global-sources.md"
    source_text = source_path.read_text(encoding="utf-8") if source_path.is_file() else ""
    source_ids = set(re.findall(r"^\| (GS\d{2}) \|", source_text, re.MULTILINE))
    if source_ids != {f"GS{i:02d}" for i in range(1, 25)}:
        errors.append("Global source ledger is not exactly GS01-GS24")
    for path in root.glob("references/global-*-??-??.md"):
        refs = set(re.findall(r"\bGS\d{2}\b", path.read_text(encoding="utf-8")))
        missing = refs - source_ids
        if missing:
            errors.append(f"{path.name} references missing global sources: {', '.join(sorted(missing))}")

    if errors:
        print("SEMANTIC REFERENCES: FAIL")
        for error in errors:
            print(f"ERROR: {error}")
        return 1

    print("SEMANTIC REFERENCES: PASS")
    print(f"Expert titles: {len(experts)}")
    print(f"Atomic model titles: {len(models)}")
    print(f"Global perspective titles: {len(globals_)}")
    print(f"Global source records: {len(source_ids)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
