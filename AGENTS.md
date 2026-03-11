# Repository Guidelines

## Project Structure & Module Organization
- `pybtool/` contains the core library modules (e.g., `device.py`, `smp.py`, `crypto.py`, `scapy_ext.py`, `helpers.py`, `constants.py`).
- `pyproject.toml` defines packaging metadata and dependencies.
- `README.md` and `LICENSE` are the top-level docs.
- There is no `tests/` directory yet.

## Build, Test, and Development Commands
- `python -m pip install -e .` installs the package in editable mode for local development.
- `python -m pip install .` installs the package normally.
- `python -m build` builds sdist/wheel artifacts (requires the `build` package).
- `python -c "import pybtool"` is a quick sanity check that the package imports.

## Coding Style & Naming Conventions
- Use 4-space indentation and keep code PEP 8 aligned with the existing style.
- Prefer type hints; follow `snake_case` for functions/variables and `PascalCase` for classes.
- Keep constants in `ALL_CAPS` (see `pybtool/constants.py`).
- Match existing module patterns when adding new Bluetooth/Scapy logic.

## Testing Guidelines
- No automated tests are present today.
- If you add tests, use `pytest` and place files under `tests/` with `test_*.py` naming.
- Keep tests lightweight and avoid requiring real Bluetooth hardware by default.

## Commit & Pull Request Guidelines
- Commit messages are short, imperative, and use simple sentence case (e.g., "fix send_command stall").
- Avoid prefixes or ticket IDs unless the repo adopts them later.
- PRs should include purpose, how to test, and Bluetooth hardware/OS details if relevant; link related issues.

## Security & Configuration Tips
- Bluetooth HCI access may require elevated privileges; document permission changes you introduce.
- Use only authorized devices and sanitize any captured data before sharing.

## Agent-Specific Instructions
- Keep changes minimal, elegant, and focused on the request.
- Prefer try/except over guard checks for error handling.
- Review changes with a security mindset before finalizing.
