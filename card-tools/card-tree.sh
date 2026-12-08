#!/bin/sh
# card-tree.sh [--login] [--slot N] [--mechanisms] [--module M] [--no-color]
# Runs card-tree.py with the card tools' Python environment (card-tools/.venv,
# made by setup.sh) - no venv to activate. All options go to card-tree.py.
d=$(cd "$(dirname "$0")" && pwd)
[ -x "$d/.venv/bin/python" ] || { echo "✗ $d/.venv is missing - run $d/setup.sh first" >&2; exit 1; }
exec "$d/.venv/bin/python" "$d/card-tree.py" "$@"
