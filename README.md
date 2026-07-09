# benchboards

Collections of PCBs that allow benchmarking and integration testing Gerber
processors, automatic document-generation pipelines and LLMs.

## Layout

| Path | What |
|---|---|
| [`KiCad/`](KiCad) | First-party KiCad projects (full source: schematic + layout). |
| [`external/`](external) | Third-party open-hardware boards, vendored as their published fabrication outputs (Gerbers + drill, plus any pick-and-place). Provenance for each is in its `SOURCE.md`. See [`external/README.md`](external/README.md). |

## Releases

The [`Release fab packages`](.github/workflows/release.yml) workflow builds one
zip per board and attaches them all to a GitHub Release, alongside a
`SHA256SUMS` checksum file.

- **KiCad projects** (`KiCad/*`) are re-exported fresh at release time with
  `kicad-cli` (Gerbers + drill + pick-and-place + BOM + netlist).
- **External boards** (`external/*`) are gerber-only sets, packaged as-is
  (the `SOURCE.md` provenance file is excluded from the zip).

Cut a release either way:

- **Tag:** push a tag matching `v*` (e.g. `git tag v1.0.0 && git push origin v1.0.0`).
- **Manually:** run the workflow from the Actions tab and supply a tag name.

The KiCad re-export runs inside the official `ghcr.io/kicad/kicad:9.0` container;
bump that tag in the workflow when moving to a newer KiCad.
