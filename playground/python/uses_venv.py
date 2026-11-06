"""rich is only installed in .venv, so this resolves only if pyright found it."""

from rich.console import Console

console = Console()
console.print("Hello from .venv")
