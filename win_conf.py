import winreg
import re


def is_admin():
    try:
        with winreg.OpenKey(
            winreg.HKEY_LOCAL_MACHINE,
            r"SYSTEM\CurrentControlSet\Control\Session Manager\Environment",
            0,
            winreg.KEY_SET_VALUE,
        ):
            return True
    except:
        return False


def set_env(name: str, value: str):
    # HKEY_LOCAL_MACHINE 存储系统级变量
    # Environment 子键
    # 注意需要展开变量时, 注册表类型为 REG_EXPAND_SZ 而非 REG_SZ

    key = winreg.OpenKey(
        winreg.HKEY_LOCAL_MACHINE,
        r"SYSTEM\CurrentControlSet\Control\Session Manager\Environment",
        0,
        winreg.KEY_SET_VALUE | winreg.KEY_WOW64_64KEY,  # 需要写入权限
    )

    if re.search(r"%.+?%", value):
        reg_type = winreg.REG_EXPAND_SZ
    else:
        reg_type = winreg.REG_SZ

    winreg.SetValueEx(key, name, 0, reg_type, value)
    winreg.CloseKey(key)


def setup(envs: dict[str, str]):
    if not is_admin():
        print("Please run script as Adminstrator")
        return

    for key, val in envs.items():
        set_env(key, val)

