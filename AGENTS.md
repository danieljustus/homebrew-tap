# homebrew-tap/ — Symaira Homebrew Distribution Tap

## Current product contract

[PB-2026-09-09](docs/product-boundaries.md) is the accepted target, not a release manifest. Browse and Operate become optional Brain modules; the standalone `symvault` CLI/service remains. The separate credential-management app is removed only after Brain UI parity and migration gates pass. Keep current formulae/casks and compatibility commands until real replacement artifacts, signatures/checksums, conflict handling and rollback are verified. Never deprecate an install path merely because the target architecture changed. Do not let managed runtime updates overwrite Homebrew-owned binaries.

**Role**: Independent Git repository. Hosts Homebrew formulae and casks for released Symaira binaries and macOS apps.

## OVERVIEW

Standalone Homebrew tap under `danieljustus/tap`. It consumes immutable assets from tagged upstream GitHub releases and never builds Symaira software from source. This repository owns distribution metadata only.

## STRUCTURE

```
homebrew-tap/
├── .github/workflows/ci.yml   # Ruby syntax and strict tap audit
├── README.md                  # tap landing page and migration guide
├── formula_renames.json       # formula rename map (symdesk → symaira)
├── cask_renames.json          # cask rename map (symdesk-app → symaira-app)
├── tap_migrations.json        # formula moved to a cask (symvault)
├── Formula/                   # CLI formulae
│   ├── symaira.rb
│   ├── symcockpit.rb
│   ├── symeraseme.rb
│   ├── symfritz.rb
│   └── …                      # disabled legacy compatibility stubs, including symbrain and symbrowse
└── Casks/                     # macOS applications and legacy stubs
    ├── symaira-app.rb
    ├── symcockpit.rb
    ├── symeraseme-app.rb
    ├── symsoundworks.rb
    ├── symvault.rb            # signed CLI wrapper, rendered by the symaira-vault release
    └── …                      # disabled legacy stubs, including symbrain
```

Maintained entries are the current product surfaces: the `symaira`, `symcockpit`, `symeraseme`, `symfritz` and `symsound` formulae, plus the `symaira-app`, `symcockpit`, `symeraseme-app`, `symsoundworks` and `symvault` casks. Legacy formulae and casks, including `symbrain` and `symbrowse`, remain as disabled stubs so existing users get an explicit migration path.

## WHERE TO LOOK

| Task | Location | Notes |
|------|----------|-------|
| Add or update a CLI formula | `Formula/sym<name>.rb` | Mirror a tagged upstream release asset and its exact SHA-256 |
| Add or update a macOS app cask | `Casks/sym<name>.rb` | Mirror a published DMG and verify the bundle path inside it |
| Update a formula release | formula `url` + `sha256` | Homebrew derives the formula version from the versioned URL; do not add a redundant `version` stanza |
| Update a cask release | `version`, `url`, `sha256` | Keep the URL interpolation tied to `#{version}` |
| Update a generated entry | `Formula/symaira.rb`, `Casks/symvault.rb`, `Formula/symsound.rb`, `Casks/symsoundworks.rb` | Rendered by the upstream release (`DO NOT EDIT` header): `scripts/release/package.py` in `danieljustus/symaira`, `scripts/homebrew-cask.sh` in `danieljustus/symaira-vault`, `scripts/homebrew-tap.sh` in `danieljustus/symaira-soundworks`. Change the generator upstream, not the file here |
| Rename or move a token | `formula_renames.json`, `cask_renames.json`, `tap_migrations.json` | See Migration notes; a formula rename cannot target a cask |
| Tap installation instructions | `README.md` | `brew tap danieljustus/tap` |

## CONVENTIONS

- **Mirror, do not build**: formulae download prebuilt release artifacts. No `go build`, Swift compilation or model download occurs in a formula.
- **Release pinning**: every formula and cask points to a specific tagged release — never `HEAD`, `main` or an unversioned URL.
- **Checksums**: every URL has the exact published SHA-256. Never invent or recalculate a checksum from a different asset.
- **Formula versions**: formula URLs contain the release version and Homebrew derives the stable version from them. GoReleaser-generated formulae must not retain a redundant explicit `version` stanza. Run the strict tap audit after every generated update.
- **Naming**: formula tokens match CLI binaries (`sym<tool>`). Cask `name` values use the human-facing Symaira brand. When a CLI formula and cask share a product, keep the formula token and use the `-app` cask suffix, for example `symaira` and `symaira-app`. Exception: `symvault` ships only as a cask whose token is the CLI binary name, because the signed wrapper bundle carries the CLI; there is no `symvault` formula.
- **Bundle paths**: the cask `app` stanza must match the actual bundle path in the published DMG. A display-name change does not automatically mean the `.app` bundle directory changed.
- **Deprecation**: an absorbed or removed upstream remains as a parseable `disable!` stub; do not delete it without a migration plan. Name the replacement with `replacement_formula:`/`replacement_cask:` once a released artifact ships the capability.
- **Formula metadata**: every maintained formula declares `desc` and `license` matching its upstream binary.
- **Worktree hygiene**: coordinator and worker worktrees live under `.worktrees/`, which is ignored and must never be committed.

## ANTI-PATTERNS

- **Never** add a `head` URL pointing at `main`.
- **Never** compile inside a formula or bundle models into a cask.
- **Never** publish a formula or cask before its upstream release tag and referenced asset exist.
- **Never** edit `formula_renames.json`, `cask_renames.json` or `tap_migrations.json` without checking downstream `brew install` and upgrade behavior.
- **Never** leave a rename entry pointing at a removed formula; the strict audit fails with `Invalid targets`.
- **Never** overwrite an unrelated binary or silently hide a Homebrew link conflict.
- **Never** commit local DMGs, build output, credentials or personal data.

## VALIDATION

Run from the repository checkout with Homebrew available:

```bash
ruby -c Formula/symaira.rb
ruby -c Casks/symaira-app.rb
brew style Formula/symaira.rb Casks/symaira-app.rb
brew audit --tap danieljustus/tap --strict
```

The repository-owned `Tap CI` workflow repeats the syntax and strict-audit checks on macOS, including the rename and migration maps.

For a release update, verify the exact release asset and checksum before changing the formula/cask, then run representative formula tests. For `symaira`, remember that the formula ships `symaira` plus the `symdesk`, `symbrain` and `symroom` compatibility symlinks; the standalone `symroom` formula is disabled and conflicts with `symaira`.

## MIGRATION NOTES

- `symdesk` was renamed to `symaira` and `symdesk-app` to `symaira-app` with Symaira v0.17.0 (`formula_renames.json`, `cask_renames.json`). The `symbrain` formula and cask are disabled with `symaira` and `symaira-app` as replacements; `symaira` keeps `symdesk` and `symbrain` as command symlinks.
- `symvault` moved from a formula to the signed cask with v0.26.2. `tap_migrations.json` sends the deleted formula to `danieljustus/tap/symvault`. A formula rename cannot target a cask, so the old `openpass` → `symvault` formula rename was removed.
- `symbrowse` is disabled with `symaira` as replacement: every Symaira release installs `symbrowse` from its signed worker archive (plus `symoperate`, `symscope` and `symbrowse-webkit-helper` on macOS). `symfetch`, `symscope` and the `symoperate` cask name `symaira` as replacement too.
- `symguard`, `symmemory` and `symskills` migrate to `symaira` (absorbed into Brain, which merged into Symaira).
- `symingest`, `symmeet`, `symprint`, `symroom` and `symseek` migrate to `symaira` where the capability is included.
- `symtune` migrates to `symcockpit`.
- `symhub` is discontinued; Symaira is the human-facing shell.
- `symroom` is shipped by `symaira` (before v0.17.0 by `symdesk`, since v0.10.0). Users with the disabled standalone formula should run `brew uninstall symroom` and then `brew reinstall symaira`.

This is a separate Git repository from the parent Symaira workspace. Changes here do not modify any upstream product repository.
