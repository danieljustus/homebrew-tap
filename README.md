# Symaira Homebrew Tap

> **Current consolidation state (2026-09-30):** Browse, Operate and Scope source ownership has moved to optional modules in Symaira Brain; the `symaira-browse` repository no longer resolves on GitHub and Cockpit is tune-only. **No Brain-built module release artifacts exist yet.** This tap therefore continues to distribute only the historical tagged artifacts: `symbrowse` is deprecated and its v0.8.0 assets are no longer retrievable, so installing it fails with HTTP 404 (tracked in #33), and the released `symcockpit` v0.7.0 no longer contains `operate`/`scope` routes — those command families answer with a migration hint pointing at Symaira Brain. Do not create formulae, casks, versions or checksums for Brain-built modules before signed release assets and migration/rollback support exist. See [PB-2026-09-09](docs/product-boundaries.md).

![Symaira Homebrew Tap](docs/assets/social-preview.png)

[![Tap CI](https://github.com/danieljustus/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/danieljustus/homebrew-tap/actions/workflows/ci.yml)
[![License: Apache-2.0](https://img.shields.io/github/license/danieljustus/homebrew-tap)](https://github.com/danieljustus/homebrew-tap/blob/main/LICENSE)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/danieljustus/homebrew-tap/badge)](https://scorecard.dev/viewer/?uri=github.com/danieljustus/homebrew-tap)

Release-only Homebrew tap for Symaira tools and macOS apps. This repository distributes immutable prebuilt release artifacts; it never builds Symaira software from source.

## Installation

```bash
brew tap danieljustus/tap
```

## Maintained formulae

| Formula | Purpose | Install |
|---|---|---|
| `symaira` | Unified local-first workspace: CLI, MCP server and agent context (`symaira agents`) | `brew install symaira` |
| `symcockpit` | Mac hardware/system tuning; v0.7.0 and later are tune-only — `operate` and `scope` moved to optional Symaira modules | `brew install symcockpit` |
| `symeraseme` | Automated data-broker removal CLI | `brew install symeraseme` |
| `symfritz` | CLI for administering and analysing an AVM FRITZ!Box | `brew install symfritz` |

## Maintained macOS apps

| Cask | App | Install |
|---|---|---|
| `symaira-app` | Symaira (`Symaira.app`) | `brew install --cask symaira-app` |
| `symcockpit` | Symaira Cockpit | `brew install --cask symcockpit` |
| `symeraseme-app` | Symaira EraseMe (app only; the CLI stays with the `symeraseme` formula) | `brew install --cask symeraseme-app` |
| `symsoundworks` | Symaira Soundworks (links the bundled `symsound` CLI) | `brew install --cask symsoundworks` |
| `symvault` | Symaira Vault (`Symaira Vault.app`, links the `symvault` CLI) | `brew install --cask symvault` |

The CLI formula and macOS app cask use separate tokens for the same product: `symaira` is the CLI formula and `symaira-app` is the cask. The renamed app bundle is `Symaira.app`. `formula_renames.json` and `cask_renames.json` map `symdesk`/`symdesk-app` to the new tokens. `Formula/symaira.rb` and `Casks/symaira-app.rb` are written by the Symaira release workflow from the published v0.17.0 assets; this change (rename maps, stubs, README) is merged only after both files are on `main`.

Since v0.26.2 `symvault` ships as the signed, notarised `Symaira Vault.app` cask, which links the `symvault` CLI; the release workflow's tap PR adds `tap_migrations.json`, which moves existing formula installs to the cask. The protected Keychain store needs the signed app bundle, so there is no bare formula binary on macOS anymore. Linux builds stay available as `symaira-vault_<version>_linux_<arch>.tar.gz` assets on the GitHub release.

## Deprecated compatibility entries

Deprecated entries remain in the tap so existing Homebrew installations have a recognizable migration path. Entries are disabled where their formula/cask says so; the deprecated `symbrowse` formula is still offered, but its upstream repository and v0.8.0 assets no longer resolve, so installation fails with HTTP 404 (tracked in #33). None are recommendations for new installations.

| Legacy entry | Replacement or decision |
|---|---|
| `symfetch` | `symbrowse` historical artifact (no longer retrievable, #33); Browse source now belongs to Brain |
| `symbrowse` | Deprecated: source moved to the optional Browse module in `symbrain`; the historical v0.8.0 artifact and its upstream repository no longer resolve (#33) |
| `symguard`, `symmemory`, `symskills` and cask `symskills` | Historical Brain replacements; Brain itself is now `symaira` / `symaira-app` |
| formula `symbrain` and cask `symbrain` | Disabled compatibility stubs pointing at `symaira` / `symaira-app`; no rename mapping because the old app bundle is not in the new DMG |
| `symingest`, `symmeet`, `symprint`, `symroom`, `symseek` and casks `symingest`, `symmeet-agent` | `symaira` where the capability is included; review capability-specific migration notes before uninstalling |
| `symscope`, and casks `symoperate`, `symtune` | Disabled legacy entries. Scope and Operate now live as optional Brain modules; Tune is Cockpit-owned. No Brain-side tap artifact exists yet. |
| cask `symhub` | Discontinued; Symaira Desktop is the human-facing shell |

The standalone `symroom` formula is disabled because `symaira` ships the `symroom` binary since v0.10.0. If an old `symroom` installation blocks an upgrade:

```bash
brew uninstall symroom
brew reinstall symaira
```

Do not delete meeting, vault or other user data as part of this migration.

## Quick start

```bash
brew install --cask symvault
symvault --help

brew install symaira
symaira version

brew install --cask symaira-app
```

## Upgrade and uninstall

```bash
brew update
brew upgrade
```

Remove a CLI formula or app cask explicitly when it is no longer needed:

```bash
brew uninstall --cask symvault
brew uninstall --cask symaira-app
```

Use `brew uninstall --zap --cask <name>` only when you also want Homebrew's documented application preferences and caches removed. Review the cask's `zap` paths before using it.

## Release policy

- Formulae and casks point only to tagged GitHub release assets with pinned SHA-256 checksums.
- No entry uses `HEAD`, `main` or a source build.
- Release updates must be made only after the upstream tag and all referenced assets exist.
- Formula versions are derived by Homebrew from the versioned release URL; generated formulae must not add a redundant explicit `version` stanza.
- Archived upstream repositories are retained only as disabled or deprecated compatibility entries and must not be presented as maintained products.

## Ecosystem

- [Symaira](https://symaira.com)
- [Symaira Brain](https://github.com/danieljustus/symaira-brain)
- Symaira Browse (repository removed; source now in Brain)
- [Symaira Cockpit](https://github.com/danieljustus/symaira-cockpit)
- [Symaira Desktop](https://github.com/danieljustus/symaira-desktop)
- [Symaira EraseMe](https://github.com/danieljustus/symaira-eraseme)
- [Symaira Fritz](https://github.com/danieljustus/symaira-fritz)
- [Symaira Soundworks](https://github.com/danieljustus/symaira-soundworks)
- [Symaira Vault](https://github.com/danieljustus/symaira-vault)

## Contributing

This tap contains distribution metadata only. A contribution should reference an existing upstream release tag, use the exact published asset checksum and update the affected formula or cask without changing unrelated entries.

Before opening a pull request, run the relevant Ruby syntax checks, `brew style` and strict tap audits. Do not commit local build output, DMGs or credentials.

## Security

Report vulnerabilities in the distributed Symaira products to the security contact documented by the corresponding upstream repository. Never include passwords, tokens, private keys or personal data in an issue or pull request.

## License

This repository is licensed under the [Apache License 2.0](LICENSE). The `license` field in each formula describes the corresponding upstream binary.
