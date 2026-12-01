"""Merge lib/l10n/parts/<area>.<locale>.json into lib/l10n/app_<locale>.arb.

Each area owns one flat JSON object per locale (message keys plus optional
"@key" metadata). Keys must be unique across areas. Run before
`flutter gen-l10n`; `--check` only validates.
"""

import json
import os
import sys
import tempfile
from pathlib import Path

LOCALES = ("en", "vi", "zh")
ROOT = Path(__file__).resolve().parent.parent
PARTS = ROOT / "lib" / "l10n" / "parts"
OUT = ROOT / "lib" / "l10n"


def load(path: Path) -> dict:
    with path.open(encoding="utf-8") as handle:
        data = json.load(handle)
    if not isinstance(data, dict):
        raise SystemExit(f"{path}: expected a JSON object")
    return data


def main() -> int:
    check_only = "--check" in sys.argv
    areas = sorted({p.name.rsplit(".", 2)[0] for p in PARTS.glob("*.json")})
    errors = []
    merged = {locale: {"@@locale": locale} for locale in LOCALES}
    owners = {locale: {} for locale in LOCALES}
    for area in areas:
        for locale in LOCALES:
            path = PARTS / f"{area}.{locale}.json"
            if not path.exists():
                errors.append(f"missing {path.name}")
                continue
            for key, value in load(path).items():
                if key in owners[locale]:
                    errors.append(
                        f"{locale}: key '{key}' defined in both "
                        f"{owners[locale][key]} and {area}"
                    )
                    continue
                owners[locale][key] = area
                merged[locale][key] = value
    keys = {
        locale: {k for k in merged[locale] if not k.startswith("@")}
        for locale in LOCALES
    }
    for locale in LOCALES[1:]:
        for key in sorted(keys["en"] ^ keys[locale]):
            errors.append(f"key '{key}' is not present in both en and {locale}")
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    if check_only:
        return 0
    for locale in LOCALES:
        text = json.dumps(merged[locale], ensure_ascii=False, indent=2) + "\n"
        target = OUT / f"app_{locale}.arb"
        if target.exists() and target.read_text(encoding="utf-8") == text:
            continue
        # Replace atomically so concurrent gen-l10n runs never see a partial file.
        fd, temp = tempfile.mkstemp(dir=OUT, suffix=".tmp")
        with os.fdopen(fd, "w", encoding="utf-8", newline="\n") as handle:
            handle.write(text)
        os.replace(temp, target)
    return 0


if __name__ == "__main__":
    sys.exit(main())
