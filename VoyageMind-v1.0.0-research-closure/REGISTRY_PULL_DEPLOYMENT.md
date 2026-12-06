# Registry Pull Deployment

**Result:** PASS. Images were pulled by digest from Docker Hub and exercised using Docker Compose on the local Docker Desktop engine.

## Published images

| Service | Registry reference | Digest | Platform | Source revision |
| --- | --- | --- | --- | --- |
| Backend | `docker.io/minglai/voyagemind-backend:1.0.0` | `sha256:f1345db943cdd1ae5dcdbfbc3587bb574c70ff3555fde9a950fec44529c50901` | `linux/amd64` | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` |
| Frontend | `docker.io/minglai/voyagemind-frontend:1.0.0` | `sha256:c295c57cbffa3cc88531f9eade9ce459e2d38381a64d3e9e3c427ab1fc7ec54a` | `linux/amd64` | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` |

The version tags were absent before publication. Remote OCI manifest digests matched the locally built images. No `latest` tag was pushed. `compose.release.yml` pins the verified digests and defaults the application-level research source SHA to the same revision recorded in OCI metadata.

## Deployment evidence

- Compose project: `voyagemind-v100-release`.
- Loopback URL: `http://127.0.0.1:4185`.
- Services `postgres`, `backend`, and `frontend`: all healthy.
- API health: healthy, PostgreSQL connected.
- Third-party notices: HTTP 200, title verified, 363,581 bytes.
- Trip create/list/read: passed. A synthetic trip remained present after backend restart and PostgreSQL restart.
- Playwright Chromium 1.65.1 full product journey: passed against the registry-pulled images. The application returned the exact source SHA in research evaluation metadata. 21 screenshots are under `screenshots/registry-pull-v1.0.0/`.
- Model provider: `FIXTURE_MODEL`; no paid model call or booking action occurred; reported local model cost: USD 0.

The isolated stack and its PostgreSQL volume were left running for review. No `docker compose down -v` was run.

Detailed machine-readable evidence: `CONTAINER_PUBLICATION.json`, `evidence/runtime-validation/registry-pull-deployment.json`, and `evidence/runtime-validation/browser-e2e-result.json`.