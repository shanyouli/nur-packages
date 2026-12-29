import json
import os
import urllib.request


SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
RELEASE_URL = "https://api.github.com/repos/AnInsomniacy/aria2-next/releases/latest"
PLATFORMS = {
    "x86_64-linux": "linux-x86_64",
    "aarch64-linux": "linux-aarch64",
    "x86_64-darwin": "macos-x86_64",
    "aarch64-darwin": "macos-arm64",
}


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
    with open(os.path.join(SCRIPT_DIR, "release.json"), "w", encoding="utf-8") as file:
        json.dump(output, file, indent=2)
        file.write("\n")


if __name__ == "__main__":
    main()
