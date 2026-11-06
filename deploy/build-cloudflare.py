#!/usr/bin/env python3
"""Package only the public Raízes website for Cloudflare Pages Direct Upload."""
from pathlib import Path
import zipfile
root = Path(__file__).resolve().parents[1]
output = root / "revisao/migracao-cloudflare/beatriz-lp-raizes.zip"
output.parent.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(output, "w", zipfile.ZIP_DEFLATED) as archive:
    for path in sorted((root / "public").rglob("*")):
        relative = path.relative_to(root / "public")
        if path.is_file() and not any(part.startswith(".") for part in relative.parts):
            archive.write(path, str(relative))
print(output)
