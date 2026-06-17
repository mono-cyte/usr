import os
import sys


def fmt_env(string: str):
    if sys.platform.startswith("win"):
        return f"%{string}%"  # %VAR%
    elif os.name == "posix":
        return f"${string}"  # $VAR
    else:
        print("Unsupported Platform")
        raise


def xdg_env(path: str):
    XDG_HOME: str = "XDG_HOME"
    XDG_CONFIG: str = "XDG_CONFIG_HOME"
    XDG_DATA: str = "XDG_DATA_HOME"
    XDG_CACHE: str = "XDG_CACHE_HOME"
    YAZI_CONFIG_HOME: str = "YAZI_CONFIG_HOME"
    CARGO_HOME: str = "CARGO_HOME"
    RUSTUP_HOME: str = "RUSTUP_HOME"

    env: dict[str, str] = {
        XDG_HOME: path,
        XDG_CONFIG: os.path.join(fmt_env(XDG_HOME), ".config"),
        XDG_DATA: os.path.join(fmt_env(XDG_HOME), ".local"),
        XDG_CACHE: os.path.join(fmt_env(XDG_HOME), ".cache"),
        YAZI_CONFIG_HOME: os.path.join(fmt_env(XDG_CONFIG), "yazi"),
        CARGO_HOME: os.path.join(fmt_env(XDG_HOME), ".cargo"),
        RUSTUP_HOME: os.path.join(fmt_env(XDG_HOME), ".rustup"),
    }
    return env


import win_conf


def main():
    current_dir = os.path.dirname(__file__)
    envs = xdg_env(current_dir)
    win_conf.setup(envs)


if __name__ == "__main__":
    main()
