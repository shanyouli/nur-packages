import json
import os
import subprocess
import sys
import urllib.request


SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
RELEASE_URL = "https://api.github.com/repos/AnInsomniacy/aria2-next/releases/latest"
PLATFORMS = {
    "x86_64-linux": "linux-x86_64",
    "aarch64-linux": "linux-aarch64",
    "x86_64-darwin": "macos-x86_64",
    "aarch64-darwin": "macos-arm64",
}

# 与 firefox-addons / firefox 的 update.py 保持一致：CI（nix run .#updatePy）
# 调用时固定传入 argv[1]="1" 表示更新后需要提交；本地手动执行不带参数则只写文件
IS_COMMIT = sys.argv[1] if len(sys.argv) > 1 else None


def commit_release(old_version, new_version):
    os.chdir(SCRIPT_DIR)
    subprocess.run(["git", "add", "./release.json"], check=False)
    if old_version:
        msg = f"chore(🤖): 更新 aria2-next {old_version} -> {new_version}"
    else:
        msg = f"chore(🤖): 新增 aria2-next {new_version}"
    subprocess.run(["git", "commit", "-m", msg], check=False)


def main():
    request = urllib.request.Request(
        RELEASE_URL,
        headers={"Accept": "application/vnd.github+json", "User-Agent": "nur-packages"},
    )
    token = os.getenv("GITHUB_TOKEN", "").strip()
    if token:
        request.add_unredirected_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(request, timeout=30) as response:
        release = json.load(response)

    version = release["tag_name"].removeprefix("v")
    assets = {asset["name"]: asset for asset in release["assets"]}
    platforms = {}
    for system, suffix in PLATFORMS.items():
        name = f"aria2-next-{version}-{suffix}"
        asset = assets[name]
        digest = asset.get("digest")
        if not digest or not digest.startswith("sha256:"):
            raise RuntimeError(f"Release asset {name} has no SHA-256 digest")
        platforms[system] = {"asset": name, "sha256": digest.removeprefix("sha256:")}

    output = {"version": version, "platforms": platforms}
    rendered = json.dumps(output, indent=2) + "\n"

    target = os.path.join(SCRIPT_DIR, "release.json")
    old_version = None
    if os.path.isfile(target):
        with open(target, encoding="utf-8") as file:
            current = file.read()
        try:
            old_version = json.loads(current).get("version")
        except json.JSONDecodeError:
            old_version = None
        if current == rendered:
            # 无变化时不重写、不提交，避免 CI 因空 diff 创建无 commit 的 PR
            return

    with open(target, "w", encoding="utf-8") as file:
        file.write(rendered)

    if IS_COMMIT:
        commit_release(old_version, version)


if __name__ == "__main__":
    main()
