#!/usr/bin/python3
from argparse import ArgumentParser, Namespace
import subprocess, os


COLORSCHEMES = {
        "catppuccin": {
            "nvim": "catppuccin-nvim",
            "ghostty": "Catppuccin Mocha"
            },
        "nord": {
            "nvim": "nord",
            "ghostty": "Nord"
            },
        "kanagawa": {
            "nvim": "kanagawa-dragon",
            "ghostty": "Kanagawa Dragon"
            },
        "tokyonight": {
            "nvim": "tokyonight-moon",
            "ghostty": "TokyoNight Moon"
            },
        "gruvbox": {
            "nvim": "gruvbox",
            "ghostty": "Gruvbox Dark"
            },
        "gruvbox-material": {
            "nvim": "gruvbox-material",
            "ghostty": "Gruvbox Material Dark"
            },
        "vague": {
            "nvim": "vague",
            "ghostty": "Vague"
            },
        "rose-pine": {
            "nvim": "rose-pine-moon",
            "ghostty": "Rose Pine Moon"
            },
        }

NVIM_PATH = f"{os.environ['DOTFILES']}/nvim/init.lua"
GHOSTTY_PATH = f"{os.environ['DOTFILES']}/ghostty/config.ghostty"


def change_colorscheme(args: Namespace) -> None:
    subprocess.call([
        "sed",
        "-i",
        rf"s/vim.cmd(\"colorscheme.*\")/vim.cmd(\"colorscheme {COLORSCHEMES[args.colorscheme]['nvim']}\")/", NVIM_PATH,
    ])
    subprocess.call([
        "sed",
        "-i",
        rf"s/theme = .*/theme = {COLORSCHEMES[args.colorscheme]['ghostty']}/",
        GHOSTTY_PATH,
    ])
    subprocess.call([
        "kill",
        "-s",
        "USR2",
        subprocess.check_output(("pgrep", "ghostty")).decode().strip()
        ])


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument(
            "colorscheme",
            choices=[k for k in COLORSCHEMES]
            )
    change_colorscheme(parser.parse_args())
