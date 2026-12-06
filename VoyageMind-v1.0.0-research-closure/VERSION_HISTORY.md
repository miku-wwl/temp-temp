# VoyageMind Version History

**Record date:** 2026-12-06 (client date, Pacific/Auckland)

## Released stages

| Tag | Target commit | Stage and disposition |
| --- | --- | --- |
| `v0.1.0` | `4d084d2c84efd44abe655fd2a43c195929d39cf4` | Initial research-ready travel-planning product baseline. Existing release preserved. |
| `v0.1.1` | `54fb7fadd4abd74a6d43e2cfb6910292a7e33b96` | Runtime and container distribution; formal GitHub Release. |
| `v0.2.0-research` | `4d2fb182642b670e174a2c31f65eddff9e869c0b` | Planning evaluation foundation. Research checkpoint tag. |
| `v0.3.0-research` | `b5fadb58a94898086a7535ea6ef6fe3b47851f7c` | Memory and context engineering. Research checkpoint tag. |
| `v0.4.0-research` | `4d0d7fb5fee5574e93ddfea0437577bcafcbdba3` | Multi-agent fixture comparison. Research checkpoint tag. |
| `v0.5.0-research` | `40a8f4cfca3e3a4768b209a96f1de121d20bbb4c` | Read-only public tool adapters and browser boundary. Research checkpoint tag. |
| `v0.6.0-optimization` | `2b11af659eb8226ffaf3ad26f0ad13438330b6fc` | DSPy/GEPA offline integration and live-run budget guard. Research checkpoint tag. |
| `v0.7.0-agent-learning` | `f4a40cf9d12853d2474a3d440c890a9942c23ecf` | Reward and CPU policy-learning research. Research checkpoint tag. |
| `v0.9.0-rc` | `5e82fff015c8d7b61ccbab7d4416f6eb84dd6b06` | Product integration candidate and research limitations. Release candidate tag. |
| `v1.0.0` | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` | Formal research-ready product release. GitHub Release published after final main CI, image, Registry Pull, and browser gates. Overall research disposition remains `PARTIAL_GO`. |

There is no `v0.8.0` tag; the approved stage sequence moves from the v0.7 learning checkpoint to v0.9 product integration.

## Release engineering merges

| PR | Main commit | Change |
| --- | --- | --- |
| #5 | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` | Application v1.0.0 source and core research integration. This is the source revision used for the published application images and stable tag. |
| #6 | `8e0c410717de33a787d362bd88d8c095a98ba440` | Reproducible release-image workflow and packaging. |
| #7 | `e184ee07b35c44ebc8048cd3d75f66064720ef8d` | Digest-pinned release Compose and checksum-path correction. |
| #8 | `2ab3ed80cb870af002c64f970395d3222b1ea782` | Pass the pinned image revision to runtime research manifests by default. |

The final `main` commit is `2ab3ed80cb870af002c64f970395d3222b1ea782`; its exact main CI run `47676327509` passed. The v1.0.0 application tag remains on the exact source revision used to build the images. The release attaches the final digest-pinned Compose file from `main`, so runtime research records the image's actual application revision.

## Preserved releases

The original `v0.1.0` and `v0.1.1` GitHub Releases remain intact. Research checkpoint tags are not presented as separate formal GitHub Releases. No existing tag or release was moved, deleted, or overwritten.

## Current release

- Title: **VoyageMind v1.0.0 — Autonomous Travel Planning & Agent Research Platform**
- URL: https://github.com/miku-wwl/voyage-mind/releases/tag/v1.0.0
- Tag object SHA-1: `1bf4925f970f2bedab49359332c4576e24041e99`
- Peeled target commit: `43c71711281d2bfcd38fb93eb9ca77c3cbf37938`
- Assets: `compose.release.yml`, `CONTAINER_PUBLICATION.json`