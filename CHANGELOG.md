# Changelog

All notable changes to this manuscript project.
Format: Keep a Changelog. Versioning: semantic (0.x = draft).

## [Unreleased]

### Added
- `Makefile` with `test`, `figures`, `book`, `clean`, `distclean` targets.
- `book/metadata.yaml` for Pandoc PDF build.
- `tests/test_scaffold.py`: smoke test that runs `book_scaffold.py` as `__main__`.
- `book/` placeholder chapter files (29 files) so `make book` succeeds end-to-end.

### Fixed
- **2026-12-11 — Scaffold ran only 2 lines.** Chapter functions were defined
  inside `part*()` but never called. Added explicit "run this part" calls at
  the end of each `part*()` function (Option A). See `book_scaffold.py`.
- **2026-12-11 — Ch17 mathtext `ValueError`.** `r"$\\sin x$"` (doubled
  backslashes in raw string) caused `ParseException` at `savefig`. Fixed to
  `r"$\sin x$"` in Snippets 17.1 and 17.2.
- **2026-12-11 — `pytest` collected 0 items.** `tests/test_scaffold.py` did
  not exist and pytest was run from `tests/`. Created the file; standardized
  on `pytest` from repo root.
- **2026-12-11 — Pandoc missing / Homebrew Tier-3 error.** Installed via
  `conda install -c conda-forge pandoc` (official `.pkg` also acceptable).

### Changed
- (none yet)

## [0.1.0] — 2026-12-11
- Initial scaffold from which this project is being developed.