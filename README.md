# Homebrew tap for artools

[![Tests](https://github.com/Emperorex/homebrew-artools/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/Emperorex/homebrew-artools/actions/workflows/tests.yml)

[Homebrew](https://brew.sh) formulas for the [artools](https://artools.io) command-line tools, on macOS (Apple Silicon and Intel) and Linux (x86_64 and arm64).

| Tool | Replaces | Install |
| --- | --- | --- |
| [arfind](https://github.com/Emperorex/artools/tree/main/tools/arfind) | `find` | `brew install emperorex/artools/arfind` |
| [ardisk](https://github.com/Emperorex/artools/tree/main/tools/ardisk) | `du` | `brew install emperorex/artools/ardisk` |
| [argrep](https://github.com/Emperorex/artools/tree/main/tools/argrep) | `grep` | `brew install emperorex/artools/argrep` |

All three at once:

```bash
brew tap emperorex/artools
brew install arfind ardisk argrep
```

`brew upgrade` picks up new releases, and `man arfind` (and so on) shows each tool's manual page.

The formulas install the prebuilt binaries from the [artools releases](https://github.com/Emperorex/artools/releases), checked against their SHA-256 checksums. Source code, documentation and issues live in the [artools repository](https://github.com/Emperorex/artools).

## License

[MIT](LICENSE.md), the same as artools.
