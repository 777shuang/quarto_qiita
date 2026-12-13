from pathlib import Path
import subprocess
import yaml

SRC = Path("src")
DEST = Path("_extensions") / Path("quarto_qiita")

files = {
    path: DEST / f"{path.relative_to(SRC).stem}.lua"
    for path in SRC.rglob("*.yue")
}

for src, dest in files.items():
    subprocess.run(["yue", src, "-o", dest])

with open("template.yml", "r", encoding="utf-8") as f:
    data = yaml.safe_load(f) or {}

data["contributes"]["filters"] = [
    str(dest.relative_to(DEST))
    for dest in files.values()
]

with open(DEST/"_extension.yml", "w", encoding="utf-8") as f:
    yaml.safe_dump(data, f, allow_unicode=True)