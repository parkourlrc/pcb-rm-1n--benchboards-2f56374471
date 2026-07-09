# External boards

Third-party **open-hardware** boards vendored here as benchmarking / integration-test
fixtures for Gerber processors and document-generation pipelines. Each board is stored
as the fabrication outputs published by its upstream project (Gerbers + drill, plus any
pick-and-place files) and is **redistributed unmodified**. See each board's `SOURCE.md`
for the exact upstream repository, path, ref, and retrieval date.

These files remain the work of their original authors and are covered by the license of
their respective upstream projects — consult each upstream repository for licensing and
attribution terms before redistributing.

| Board | Description | Upstream |
|---|---|---|
| `glasgow` | Glasgow Interface Explorer, rev C1 | [GlasgowEmbedded/glasgow](https://github.com/GlasgowEmbedded/glasgow) |
| `ulx3s` | ULX3S ECP5 FPGA board (incl. `.pos`) | [emard/ulx3s](https://github.com/emard/ulx3s) |
| `pocketbeagle` | PocketBeagle AM335x SBC | [beagleboard/pocketbeagle](https://github.com/beagleboard/pocketbeagle) |
| `olimex-esp32-evb-revA` | Olimex ESP32-EVB, rev A | [OLIMEX/ESP32-EVB](https://github.com/OLIMEX/ESP32-EVB) |
| `olimex-esp32-evb-revI` | Olimex ESP32-EVB, rev I | [OLIMEX/ESP32-EVB](https://github.com/OLIMEX/ESP32-EVB) |
| `kimballa-qfn20` | QFN-20 breakout | [kimballa/breakout-boards](https://github.com/kimballa/breakout-boards) |
| `kimballa-micromatch20` | MicroMatch-20 breakout | [kimballa/breakout-boards](https://github.com/kimballa/breakout-boards) |
| `kimballa-so8fet` | SO-8 FET breakout (panelized) | [kimballa/breakout-boards](https://github.com/kimballa/breakout-boards) |

These are gerber-only sets (no KiCad source), so the release workflow packages them
as-is. The KiCad projects under [`../KiCad`](../KiCad) are, by contrast, re-exported
fresh (Gerbers + drill + pick-and-place + BOM + netlist) by `kicad-cli` at release time.
