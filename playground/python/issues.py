"""Deliberate problems that should show as diagnostics."""

import os  # ruff and pyright: unused import

print(undefined_name)  # ruff and pyright: undefined name

count: int = "one"  # wrong type, reported by pyright
