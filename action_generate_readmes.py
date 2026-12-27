"""Refresh navigation and instructions from current prints and matching views."""
import argparse
import os
from unittest.mock import patch
import catalogue
import action_documentation


def main(**kwargs):
    kwargs.setdefault("filter", "")
    kwargs.setdefault("markdown_only", False)
    selected = kwargs["filter"]
    if not kwargs["markdown_only"]:
        import working_pieces, working_coupler_books
        working_pieces.main(filter=selected)
        if any(selected in folder.name and part.get("taxonomy_3")=="timing_belt_coupler"
               for folder,part in catalogue.records()):
            with patch.dict(os.environ, OOBB_CACHED_VIEWS_ONLY="1"):
                working_coupler_books.main(filter_text=selected)
    action_documentation.main()
    catalogue.navigation()
    return catalogue.verify()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    parser.add_argument("--markdown-only", action="store_true")
    main(**vars(parser.parse_args()))
    import working_showcase
    working_showcase.main()
