# Lens Proof Homebrew tap

```sh
brew install lensproof/tap/lps
```

`lps` signs and validates files with the Lens Proof Sign API. Source, release notes, and how to verify a download:
[lensproof/lps-cli](https://github.com/lensproof/lps-cli).

The formula installs the release archives published by that repository's release workflow, checked against the
SHA-256 sums in this formula.

## Updating the formula after an lps release

```sh
scripts/bump.sh v0.1.2
brew install --build-from-source ./Formula/lps.rb && brew test lps && brew uninstall lps
git commit -am "lps 0.1.2"
```

`bump.sh` downloads the release, checks every archive against `checksums.txt` and its build
attestation, and only then rewrites the version and the four checksums. Until the formula is
bumped, `brew install` and `brew upgrade` keep installing the previous release.
