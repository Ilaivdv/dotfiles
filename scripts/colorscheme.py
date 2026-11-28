#!/usr/bin/python3
from argparse import ArgumentParser, Namespace
import subprocess


def main(args: Namespace) -> None:
    res = subprocess.call([
        "sed",
        "-i",
        rf"s/vim.cmd(.*)/vim.cmd(\"colorscheme {args.colorscheme}\")/",
        "tmp.txt",
    ])


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument(
            "colorscheme",
            choices=["catppuccin"]
            )
    main(parser.parse_args())
