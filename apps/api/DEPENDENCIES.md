# Backend dependency baseline — BC-01

**Sprint:** S0 · **Owner:** M3 (backend/DevOps) · **Review:** M1 + M4 · **Status:** candidate, review and validation pending · **Date:** 26 Dec 2026 (IST)

This candidate implements the dependency-management portion of approved A-03 (Flutter + FastAPI + PostgreSQL). It does not create an API, change the proposed contracts or schema, install anything on teammates' machines, connect a database, select an AI provider, or authorize S1. The existing README describes the historical NestJS proposal and is intentionally preserved. See [master plan](../../docs/governance/MASTER_PLAN.md) and [contributor instructions](../../AGENTS.md).

## Package choices

| Package | Version | Purpose |
|---|---|---|
| [FastAPI](https://pypi.org/project/fastapi/0.168.5/) | 0.168.5 | API routing, request/response validation, OpenAPI |
| [Uvicorn](https://pypi.org/project/uvicorn/0.58.0/) | 0.58.0 | ASGI server; minimal install without optional extras |
| [SQLAlchemy](https://pypi.org/project/SQLAlchemy/2.1.10/) | 2.1.10 | Database access and transactions |
| [Psycopg 3 (binary extra)](https://pypi.org/project/psycopg/3.3.11/) | 3.3.11 | PostgreSQL adapter with bundled native libraries |
| [Alembic](https://pypi.org/project/alembic/1.20.1/) | 1.20.1 | Versioned schema migrations (not migration execution) |
| [Pydantic Settings](https://pypi.org/project/pydantic-settings/2.16.4/) | 2.16.4 | Typed configuration; no embedded credentials |
| [pytest](https://pypi.org/project/pytest/9.2.0/) | 9.2.0 | Development-only automated tests |
| [HTTPX](https://pypi.org/project/httpx/0.29.0/) | 0.29.0 | Development-only HTTP/test client |

These exact direct versions were resolved by M1's Windows x64 Python 3.12.10 binary-only pip dry run; the release listings were checked on 26 Dec. The transitive constraints reproduce the versions reported by that same resolver, not an independently generated lock. Constraints do not force Windows-only transitive packages onto Linux; other platforms may require additional packages. Native Windows ARM64 Python 3.13 did not resolve the Psycopg binary extra in the earlier local check. Python runtime patch, dependency metadata compatibility, license review and a Linux CI resolver/audit remain required. Do not silently substitute versions or switch to a different backend stack.

## Security review and gates

- Python 3.12.10 was the last regular binary-installer release in the 3.12 series. The [3.12.16 security release](https://www.python.org/downloads/release/python-31216/) documents fixes unavailable in 3.12.10. Python.org now distributes security-only 3.12 releases in source form. M3 must propose a trustworthy, currently patched Python 3.12 distribution/runner and M1 must approve it before package installation and runtime testing. Do not use the old local 3.12.10 interpreter for network installs or exposed services as our accepted baseline.
- Starlette 1.11.2 (constrained from the dry run) is the patched release for [GHSA-x93w-7jmp-whwp](https://github.com/Kludex/starlette/security/advisories/GHSA-x93w-7jmp-whwp); it also exceeds the patched versions in [GHSA-jp82-jpqv-5vv3](https://github.com/advisories/GHSA-jp82-jpqv-5vv3) and [GHSA-x746-7m8f-x49c](https://github.com/advisories/GHSA-x746-7m8f-x49c). This is a targeted advisory check, not a complete vulnerability assessment.
- Audit the full resolved dependency tree on each supported platform with [PyPA pip-audit](https://github.com/pypa/pip-audit) in a separate approved tool environment. Review all reported vulnerabilities, unscanned packages, licenses, wheel provenance and bundled native libraries (including libpq/OpenSSL); pip-audit alone does not cover every component. Do not ignore findings or auto-fix without review.
- Use the approved package registry and binary wheels; do not disable TLS or execute unknown installers. Record tool versions, package inventory and audit evidence. No real/identifiable patient information, clinical files, tokens, credentials or secret configuration in the repo or logs.
- Higher risk dependencies (AI SDKs, vector extensions, OCR, authentication, hosting or telemetry exporters) are not introduced here. No service exposure or external provider connection is authorized.

## Verification — run after runtime approval

M3 verifies first in a clean, security-patched Python 3.12 environment. The examples below are PowerShell from the repository root; substitute the approved interpreter path. Do not overwrite M1's existing local environment until the replacement is reviewed. Run without any real data.

1. Check the approved interpreter's exact version, architecture and source. Make a separate disposable venv outside the repo or a clean ignored `.venv` after confirming its existing content.
2. Set `$py` to that approved environment's Python executable. Check the candidate resolution before installation:

   ```powershell
   & $py --version
   & $py -m pip --version
   & $py -m pip install --dry-run --ignore-installed --only-binary=:all: -r apps/api/requirements-dev.txt
   ```

3. With an independently approved, patched audit-tool environment, run the following from the repo root (record the auditor version and results). Stop if there are unresolved vulnerabilities, skipped packages, unexpected versions or missing wheels. Review the resolution against the candidate before installation.

   ```powershell
   & $auditPy -m pip_audit --version
   & $auditPy -m pip_audit -r apps/api/requirements-dev.txt
   ```

4. After the review gate, install in the approved clean isolated environment and verify the actual packages:

   ```powershell
   & $py -m pip install --only-binary=:all: -r apps/api/requirements-dev.txt
   & $py -m pip check
   & $py -c "import fastapi, uvicorn, sqlalchemy, psycopg, alembic, pydantic_settings, pytest, httpx; print('Dependency imports OK')"
   & $py -m pip freeze
   $sitePackages = & $py -c "import sysconfig; print(sysconfig.get_path('purelib'))"
   & $auditPy -m pip_audit --path $sitePackages
   ```

   `pip check` is a dependency-consistency check, not a security or API test. There is no backend application or backend test suite yet. Importing the adapter does not prove PostgreSQL connectivity.

5. Repeat resolution, import checks and audit on the chosen Linux CI runner; record any platform-specific changes. Produce reviewed, platform-appropriate locked/hash-verified requirements and CI checks before the build/release baseline is accepted.

## Acceptance and current evidence

- [x] M1 authorized preparing dependency configuration on a reviewed branch.
- [x] Exact candidate direct versions and transitive constraints transcribed from reported dry-run.
- [x] Runtime and dev-only manifests separated; existing architecture and source untouched.
- [x] Release listings and selected Starlette advisories reviewed.
- [ ] Patched interpreter/distribution selected and approved; license/provenance review recorded.
- [ ] Pinned resolver, full vulnerability audit, installation, import and dependency checks pass on approved target environments.
- [ ] Cross-platform lock/CI verified; M3 peer review and M1 acceptance recorded.

Earlier local evidence: PR #5 merged; M1 reported Python 3.12.10 venv creation, explicit executable/pip checks, isolated=True, ignore rule matched and clean Git status. No agreed candidate packages have been installed or imported in that environment. No full security scan, CI run, database connection or application test was performed for this PR. Do not mark BC-01 or Sprint 0 complete based on these files.
