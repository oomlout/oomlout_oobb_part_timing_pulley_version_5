"""Project-base alias for the original timing catalogue command."""
from make_all import main, cli


if __name__ == "__main__":
    cli(populate_default=True)
    import working_showcase
    working_showcase.main(render=True)
