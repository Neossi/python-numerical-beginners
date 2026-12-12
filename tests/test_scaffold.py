# tests/test_scaffold.py
"""Smoke test: the whole scaffold must run end-to-end without raising."""
import runpy
from pathlib import Path

SCAFFOLD = Path(__file__).resolve().parents[1] / "book" / "book_scaffold.py"


def test_scaffold_runs(capsys):
    """Run book_scaffold.py as __main__; assert it prints the banner."""
    runpy.run_path(str(SCAFFOLD), run_name="__main__")
    out = capsys.readouterr().out
    assert "=== Python for Numerical Beginners" in out
    assert "=== scaffold executed successfully ===" in out