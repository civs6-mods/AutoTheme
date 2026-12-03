import json
import subprocess
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

root = Path(__file__).resolve().parents[1]
subprocess.run([sys.executable, str(root / "scripts/verify.py")], check=True)
manifest = json.loads((root / "release-manifest.json").read_text())
archive = root / "dist" / f"AutoTheme-{manifest['version']}.zip"
archive.parent.mkdir(exist_ok=True)

with ZipFile(archive, "w", ZIP_DEFLATED) as package:
    for name in sorted(manifest["files"]):
        package.write(root / "mod" / name, f"AutoTheme/{name}")

    for name in ("README.md", "README.zh-CN.md", "LICENSE", "docs/MUSIC-CREDIT.txt",
                 "workshop/preview.png", "workshop/gallery/01-before.jpg",
                 "workshop/gallery/02-after.jpg"):
        package.write(root / name, name)
    for document in sorted((root / "docs").glob("*.md")):
        package.write(document, document.relative_to(root))

with ZipFile(archive) as package:
    assert package.testzip() is None
print(archive)
