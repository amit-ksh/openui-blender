# OpenUI for Blender

**Model-generated UI, streamed into native Blender panels.** A pure-Python extension (no wheels, no binaries) that renders OpenUI Lang with real `UILayout` widgets in the 3D Viewport sidebar while the answer streams, and lets the answer tune the scene through a small set of whitelisted, undoable object, material and modifier tools.

[![CI](https://github.com/amit-ksh/openui-blender/actions/workflows/ci.yml/badge.svg)](https://github.com/amit-ksh/openui-blender/actions/workflows/ci.yml)
![Conformance](https://img.shields.io/badge/OpenUI%20conformance-59%2F59%20%C2%B7%2012%2F12-brightgreen)
![Blender](https://img.shields.io/badge/Blender-4.2%20LTS%2B%20(CI%204.2%2C%20local%205.2)-e87d0d)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

> Unofficial. Not affiliated with Thesys. The Python core ports the logic of the MIT-licensed [OpenUI](https://github.com/thesysdev/openui) language runtime. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Built for the Burn The Chat buildathon, Renderer track.

## Install

Blender 4.2 LTS or newer: **Edit > Preferences > Get Extensions > Install from Disk...** and pick `openui_blender-0.1.0.zip`, then press **N** in the 3D Viewport and open the **OpenUI** tab.

The entry has an offline mode (recorded streams, no key, no network) so you can try it straight after installing, and live presets for OpenAI-compatible endpoints (Nebius DeepSeek V4.1 Flash is the default preset).

Full details, usage and the "For judges" section: [blender/README.md](blender/README.md). User guide (install, first UI, tools, safety, connecting a model): [hosted guide](https://amit-ksh.github.io/openui-connector/guide.html).

## Conformance

The Python core runs the official OpenUI 1.0 fixtures, pinned and unedited in [`spec-fixtures/1.0/`](spec-fixtures/PINNED.md), and its system prompt is byte-compared against reference output. Observed in this repository:

| Core | Language | Level 1, program | Level 2, interactions | Prompt goldens |
|---|---|---:|---:|---:|
| Blender | Python | 59/59 | 12/12 | 5/5 |

Level 2 runs against a headless fake renderer, as the fixture README describes; the host's real widget wiring has its own tests (counts are in [blender/README.md](blender/README.md)).

## Run the tests

```
bash blender/tools/test.sh               # system Python, then Blender's Python when found (set BLENDER=...)
bash blender/tools/test.sh --no-blender  # pure-Python suites only
```

## Release archives

```
bash blender/tools/package.sh   # dist/openui_blender-<v>.zip (add --no-blender for the python zip fallback)
```

| Archive | Contents |
|---|---|
| `openui_blender-<v>.zip` | the Blender extension (`blender_manifest.toml` and `__init__.py` at the root) |

## Repository layout

| Folder | What is in it |
|---|---|
| `blender/` | `openui_blender/` (the extension), `tests/`, `tools/` |
| `tools/` | Sample-stream generator and the opt-in live test |
| `spec-fixtures/` | Official OpenUI conformance fixtures, never edited |
| `docs/` | Design notes, decisions and handoff |
| `.github/workflows/ci.yml` | Blender host core (Python 3.11 and 3.13), UI and extension tests on Blender 4.2 LTS, and packaging |

Design notes: [architecture](docs/02-architecture.md), [Blender adapter](docs/06-blender-adapter.md), [security](docs/09-security.md), [testing](docs/10-testing-and-conformance.md), [decisions](docs/12-decisions.md), [submission checklist](docs/11-submission-checklist.md), [handoff](docs/HANDOFF.md).

## Sibling renderers

The same OpenUI design for other hosts: [Godot](https://github.com/amit-ksh/openui-godot) and [PowerShell (WPF)](https://github.com/amit-ksh/openui-powershell).

## License

[MIT](LICENSE), Copyright (c) 2026 Amit Sharma. Third-party notices: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Unofficial; not affiliated with Thesys.
