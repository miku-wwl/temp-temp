# Security and Dependency Validation

## Automated gates

The exact application source merge `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` passed VoyageMind CI run `47671663579`; the later packaging-only main commits and PRs #6 and #7 also passed their CI runs. The gates include:

- Full-history secret scan and GitGuardian checks: passed.
- Ruff and mypy: passed.
- Python locked-environment dependency audit and frontend npm/pnpm dependency audit: passed.
- Frontend lint, Vitest/browser tests, TypeScript build, and generated third-party notice verification: passed.
- PostgreSQL migrations and integration tests: passed.
- Chromium end-to-end product journey and persisted-state check after API restart: passed.
- Backend and frontend container builds, `linux/amd64` OCI source/revision/version labels, runtime health checks, and Trivy scans at the configured HIGH/CRITICAL severity threshold: passed.

These are the configured CI gates; they do not mean that every optional research extra, every advisory severity, or every future provider has been independently cleared.

## Supply-chain and license records

The frontend production build creates `/THIRD_PARTY_NOTICES.txt` from its installed production dependency inventory and serves it through the production frontend. The application image build asserts that the file is present, and CI checks the HTTP endpoint. The override directory retains pinned upstream license text and provenance for package archives that omit separate license files. Three MIT-declared packages still lack a separate text file in their npm archives; the generated notice identifies their metadata and source links. This limitation is disclosed rather than represented as a bundled upstream license file.

Python runtime distributions retain their `.dist-info/licenses` text in the backend image. Repository and third-party license scope is also documented in the README and root license files.

## Conditional research dependency note

The optional DSPy research environment is not installed in the runtime container. The v0.6 research record identified `diskcache==5.6.3` in the DSPy optional dependency tree and cited an upstream unsafe-pickle advisory requiring write access to the cache directory. DSPy caching is disabled in the runner, but that configuration does not remove the package advisory. Recheck current advisories and the resolved extra before enabling DSPy in a shared or untrusted environment.

## Remaining warnings and scope

- CI emitted GitHub's Node.js 20 action-runtime deprecation warning for pinned actions that are being run under Node.js 24. The workflows passed; action migration remains maintenance.
- The Vite build keeps a large MapLibre chunk warning (approximately 1.1 MB in local stage acceptance); the build is successful.
- Live API keys, private user data, paid services, cloud resources, and HELD_OUT_TEST rows were not used.
- Trivy results apply to the images and databases seen by the recorded CI runs, not to future rebuilt layers or a continuously current CVE database.
