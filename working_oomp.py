"""Enrich populated source YAML using OOMP v5, then write parts/working.yaml."""

from pathlib import Path

import oomp
import yaml


def main(**kwargs):
    if kwargs.get("catalogue_only"):
        import catalogue
        return catalogue.sync_sources(kwargs.get("root", catalogue.ROOT),kwargs.get("filter",""))
    parts = []
    for path in sorted(Path("parts_source").glob("*/working.yaml")):
        with path.open(encoding="utf-8") as handle:
            option = yaml.safe_load(handle)
        part = oomp.add_part(**option, make_files=True)
        parts.append(part)
    print(f"Enriched {len(parts)} timing pulley and belt coupler parts through OOMP")
    return parts


if __name__ == "__main__":
    main()
