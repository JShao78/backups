#!/bin/bash
exec /usr/bin/python3 -u - "$@" <<'PYTHON'
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import time
from zipfile import ZipFile

RIME = Path.home() / ".local/share/fcitx5/rime"
FCITX = Path("/Library/Input Methods/Fcitx5.app")
FCITX_CURL = FCITX / "Contents/bin/fcitx5-curl"
API = "https://api.github.com/repos/amzxyz"
MODEL = "wanxiang-lts-zh-hans.gram"
CONFIG_URL = "/config/addon/rime"


def curl(url, *args):
    return subprocess.check_output([
        "/usr/bin/curl", "--fail", "--silent", "--show-error", "--location",
        "--retry", "2", "--connect-timeout", "15", "--max-time", "300", *args, url,
    ])


def asset(release, name):
    metadata = json.loads(curl(f"{API}/{release}"))
    for entry in metadata["assets"]:
        if entry["name"] == name:
            checksum = entry.get("digest") or ""
            if not re.fullmatch(r"sha256:[0-9a-f]{64}", checksum):
                raise ValueError(f"{name} 缺少官方 SHA-256 校验值。")
            return entry["browser_download_url"], entry["size"], checksum[7:]
    raise ValueError(f"官方发布中找不到 {name}。")


def digest(path):
    sha = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            sha.update(chunk)
    return sha.hexdigest()


def download(file, release_asset):
    url, size, checksum = release_asset
    print(f"正在下载 {file.name}（{size / 1024**2:.1f} MB）……")
    curl(url, "--output", str(file))
    if file.stat().st_size != size or digest(file) != checksum:
        raise ValueError(f"{file.name} 校验失败。")


def extract_package(archive, prepared, dictionaries_only=False):
    with ZipFile(archive) as package:
        for entry in package.infolist():
            path = PurePosixPath(entry.filename)
            if path.is_absolute() or ".." in path.parts or stat.S_ISLNK(entry.external_attr >> 16):
                raise ValueError(f"{archive.name} 包含异常路径。")
            if entry.is_dir():
                continue
            name = path.name
            if dictionaries_only:
                if path.parent not in (PurePosixPath("."), PurePosixPath("dicts")):
                    continue
                path = PurePosixPath("dicts") / name

            if name.endswith(".custom.yaml") or ".userdb" in name:
                continue
            if path == PurePosixPath("default.yaml"):
                # 本机万象通过这个独立预设引用键位和输入规则。
                path = PurePosixPath("wanxiang_defaults.yaml")
            elif path.parent == PurePosixPath("."):
                if name != "version.txt" and not re.fullmatch(r"wanxiang[\w-]*(?:\.(?:schema|dict))?\.yaml", name):
                    continue
            elif path.parent == PurePosixPath("dicts"):
                if not name.endswith(".dict.yaml"):
                    continue
            elif path.parts[:2] not in (
                ("lua", "wanxiang"), ("lua", "data"), ("opencc", "wanxiang"),
            ) and not (path.parent == PurePosixPath("opencc") and name.startswith("wanxiang_")):
                continue

            output = prepared / path
            output.parent.mkdir(parents=True, exist_ok=True)
            with package.open(entry) as source, output.open("wb") as target:
                shutil.copyfileobj(source, target)


def changed_files(prepared):
    tracked = set(subprocess.check_output(
        ["/usr/bin/git", "-C", str(RIME), "ls-files", "-z"]
    ).decode(errors="surrogateescape").split("\0")) if (RIME / ".git").exists() else set()

    changes = []
    for source in sorted(prepared.rglob("*")):
        if not source.is_file():
            continue
        relative = source.relative_to(prepared)
        target = RIME / relative
        if relative.as_posix() in tracked:
            raise ValueError(f"更新与雾凇的 Git 文件重叠：{relative}")
        if any((RIME / part).is_symlink() for part in (relative, *relative.parents)):
            raise ValueError(f"更新路径含符号链接：{relative}")
        if target.exists() and not target.is_file():
            raise ValueError(f"更新路径不是普通文件：{relative}")
        if (not target.exists() or source.stat().st_size != target.stat().st_size
                or digest(source) != digest(target)):
            changes.append((source, target))
    return changes


def install_files(changes, backup):
    # 暂存和备份都在同一个卷上，逐文件原子替换。
    for _, target in changes:
        if target.exists():
            copy = backup / target.relative_to(RIME)
            copy.parent.mkdir(parents=True, exist_ok=True)
            os.link(target, copy)

    installed = []
    try:
        for source, target in changes:
            target.parent.mkdir(parents=True, exist_ok=True)
            os.replace(source, target)
            installed.append(target)
    except (OSError, KeyboardInterrupt):
        for target in reversed(installed):
            copy = backup / target.relative_to(RIME)
            if copy.exists():
                os.replace(copy, target)
            else:
                target.unlink()
        raise


def wait_for_fcitx():
    probe = [str(FCITX_CURL), CONFIG_URL, "--fail", "--max-time", "2"]
    for attempt in range(10):
        if subprocess.run(probe, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0:
            return
        if attempt == 0:
            subprocess.run(["/usr/bin/open", "-g", "-a", str(FCITX)], check=True)
        time.sleep(1)
    raise RuntimeError("小企鹅的中州韵插件未就绪。请先切到小企鹅，再双击一次。")


def update(stage, check_only):
    prepared = stage / "prepared"
    base = stage / "rime-wanxiang-base.zip"
    dictionaries = stage / "base-dicts.zip"
    download(base, asset("rime-wanxiang/releases/latest", base.name))
    extract_package(base, prepared)
    for name in ("wanxiang.schema.yaml", "wanxiang.dict.yaml", "wanxiang_defaults.yaml", "version.txt"):
        if not (prepared / name).is_file():
            raise ValueError(f"Base 发布包缺少 {name}。")

    download(dictionaries, asset("rime-wanxiang/releases/tags/dict-nightly", dictionaries.name))
    with ZipFile(dictionaries) as package:
        if not {"jichu.dict.yaml", "zi.dict.yaml"}.issubset(PurePosixPath(n).name for n in package.namelist()):
            raise ValueError("独立词库包缺少基础词库或字表。")
    extract_package(dictionaries, prepared, dictionaries_only=True)

    model_asset = asset("rime-wanxiang-data/releases/tags/LTS", MODEL)
    model = RIME / MODEL
    if model.is_file() and model.stat().st_size == model_asset[1] and digest(model) == model_asset[2]:
        print("语法模型已是最新，跳过下载。")
    else:
        download(prepared / MODEL, model_asset)

    version = (prepared / "version.txt").read_text().strip()
    changes = changed_files(prepared)
    print(f"万象 Base {version}，待更新 {len(changes)} 个文件。")
    if check_only:
        for _, target in changes:
            print(f"  {target.relative_to(RIME)}")
        print("检查完成。")
        return

    wait_for_fcitx()
    install_files(changes, stage / "backup")
    print("正在请求小企鹅重新部署……")
    try:
        subprocess.run([
            str(FCITX_CURL), f"{CONFIG_URL}/deploy", "--fail", "--show-error",
            "--max-time", "180", "-X", "POST", "-d", "{}",
        ], check=True, stdout=subprocess.DEVNULL)
    except subprocess.CalledProcessError as error:
        raise RuntimeError("万象文件已就位。小企鹅未确认部署请求，可再次双击重试。") from error
    print("小企鹅已接受重新部署请求。")


def main():
    parser = argparse.ArgumentParser(description="更新小企鹅的万象拼音 Base。")
    parser.add_argument("--check", action="store_true", help="下载并校验，列出待替换文件")
    args = parser.parse_args()
    if not (RIME / "wanxiang.schema.yaml").is_file() or not os.access(FCITX_CURL, os.X_OK):
        raise RuntimeError("未找到小企鹅或现有的万象拼音。")
    with (RIME.parent / ".wanxiang-update.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise RuntimeError("已有一个万象更新窗口在运行。") from None
        with tempfile.TemporaryDirectory(prefix=".wanxiang-update-", dir=RIME.parent) as stage:
            update(Path(stage), args.check)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit("已取消更新。")
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as error:
        sys.exit(f"更新失败：{error}")
PYTHON
