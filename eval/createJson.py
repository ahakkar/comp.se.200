"""
Creates a data json from the input folder's .js file names with the 
specified values
"""

import json
import pathlib
from pathlib import Path
import argparse
import sys

# Each factor is rated from 1 to 5, and multiplied by weight
FACTORS = ["criticality", "breadth", "complexity", "edge"]
OUT = pathlib.Path("prioMatrix.json")

def get_files(args) -> list[Path]:
    folder = Path(args.path)

    if not folder.exists():
        sys.exit(f"Error: '{folder}' does not exist")
    if not folder.is_dir():
        sys.exit(f"Error: '{folder}' is not a directory")

    return get_js_files(folder)


def main():
    parser = argparse.ArgumentParser(
            prog='createJson',
            description='Creates a JSON from a folder of .js files',
            epilog='v. 0.1'
    )
    parser.add_argument(
        "path",
        help="folder containing the .js files"
    )

    files = get_files(parser.parse_args())

    if len(files) == 0:
        sys.exit("Error: no .js files found")

    save_json(files)


def save_json(files: list[Path]):
    if OUT.exists():
        data = json.loads(OUT.read_text(encoding="utf-8"))
    else:
        data = {
            "factors" : [ "criticality", "breadth", "complexity", "edge"],
            "weights": {
                "criticality": 3, 
                "breadth": 2,
                "complexity": 1,
                "edge": 3
            },
            "functions": [],
        }

    existing = {f["name"] for f in data["functions"]}

    for file in files:
        name = file.name
        if name not in existing:
            data["functions"].append(
                {"name": name, "category": "", **{k: None for k in FACTORS}, "notes": ""}
            )

    OUT.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")


def get_js_files(folder: str | Path) -> list[Path]:
    """Return a sorted list of .js file paths in a folder."""
    return sorted(Path(folder).glob("*.js"))
    

if __name__ == "__main__":
    main()