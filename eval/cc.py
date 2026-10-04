"""
Uses lizard package to analyze the input folder's .js files for metrics
"""

import argparse
import json
import lizard
import sys
from pathlib import Path

def existing_dir(value: str) -> Path:
    p = Path(value)
    if not p.is_dir():
        raise argparse.ArgumentTypeError(f"'{value}' is not a valid directory")
    return p


def analyze_file(path: Path) -> dict | None:
    """Return metrics for the function in a .js file (1 file = 1 function)."""
    funcs = lizard.analyze_file(str(path)).function_list
    if not funcs:
        return None

    # Prefer the function whose name matches the file (add -> add.js),
    # else fall back to the most complex one
    fn = next((f for f in funcs if f.name + ".js" == path.name), None) \
        or max(funcs, key=lambda f: f.cyclomatic_complexity)

    return {
        "ccn": fn.cyclomatic_complexity,
        "nloc": fn.nloc,
        "params": fn.parameter_count,
    }


def collect_metrics(folder: Path) -> dict[str, dict]:
    metrics = {}
    for path in sorted(folder.glob("*.js")):
        result = analyze_file(path)
        if result is None:
            print(f"Warning: no function found in {path.name}", file=sys.stderr)
            continue
        metrics[path.name] = result
    return metrics


def print_table(metrics: dict[str, dict]) -> None:
    print(f"{'name':<24}{'ccn':>5}{'nloc':>6}{'params':>8}")
    print("-" * 43)
    for name, m in metrics.items():
        print(f"{name:<24}{m['ccn']:>5}{m['nloc']:>6}{m['params']:>8}")


def ccn_to_rating(ccn: int) -> int:
    """Map cyclomatic complexity to the 1-5 scale."""
    if ccn <= 2:
        return 1
    if ccn <= 5:
        return 2
    if ccn <= 10:
        return 3
    if ccn <= 20:
        return 4
    return 5


def update_json(metrics: dict[str, dict], json_path: Path) -> None:
    if not json_path.exists():
        sys.exit(f"Error: '{json_path}' not found. Run createJson first.")

    data = json.loads(json_path.read_text(encoding="utf-8"))

    updated = 0
    seen = set()

    for entry in data["functions"]:
        key = entry["name"]
        if key in metrics:
            entry["complexity"] = ccn_to_rating(metrics[key]["ccn"])
            seen.add(key)
            updated += 1

    json_path.write_text(
        json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8"
    )

    print(f"Updated {updated} entries in {json_path}")
    missing = set(metrics) - seen
    if missing:
        print(f"Not in JSON (skipped): {', '.join(sorted(missing))}", file=sys.stderr)



def main():
    parser = argparse.ArgumentParser(
        prog="metrics",
        description="Run lizard on a folder of .js files",
    )
    parser.add_argument(
        "path",
        type=existing_dir,
        help="folder containing the .js files"
        )
    parser.add_argument(
        "--update",
        action="store_true",
        help="write the code complexity into the JSON file instead of printing"
        )
    parser.add_argument(
        "--json",
        type=Path,
        default=Path("prioMatrix.json"),
        help="JSON file to update (default: prioMatrix.json)"
        )
    args = parser.parse_args()

    metrics = collect_metrics(args.path)
    if not metrics:
        sys.exit("Error: no analyzable .js files found")

    if args.update:
        update_json(metrics, args.json)
    else:
        print_table(metrics)


if __name__ == "__main__":
    main()