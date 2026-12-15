#!/usr/bin/env bash
# Points Formula/lps.rb at one lps release: its version and the four archive checksums.
# It downloads the release, checks every archive against checksums.txt and its build
# attestation, and only then rewrites the formula. Run it after each lps release:
#
#   scripts/bump.sh v0.1.2
#
# Then run brew install and brew test from this tap (see README.md), and commit.
set -euo pipefail
cd "$(dirname "$0")/.."

tag="${1:-}"
if ! printf '%s' "$tag" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'; then
  echo "usage: scripts/bump.sh vMAJOR.MINOR.PATCH" >&2; exit 2
fi
version="${tag#v}"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

gh release download "$tag" --repo lensproof/lps-cli --dir "$dir" \
  --pattern checksums.txt --pattern "lps_${version}_*.tar.gz"
(cd "$dir" && shasum -a 256 -c checksums.txt)
for archive in "$dir"/lps_"${version}"_*.tar.gz; do
  gh attestation verify "$archive" --repo lensproof/lps-cli --format json >/dev/null
  echo "attested: $(basename "$archive")"
done

python3 -I - "$version" "$dir/checksums.txt" Formula/lps.rb <<'PY'
import re, sys
version, sums_path, formula_path = sys.argv[1:4]
sums = {}
for line in open(sums_path):
    digest, name = line.split()
    sums[name] = digest
text = open(formula_path).read()
text, n = re.subn(r'^  version "[^"]+"$', f'  version "{version}"', text, flags=re.M)
assert n == 1, "Formula/lps.rb needs exactly one version line"
seen = set()
def repoint(m):
    target, gap = m.group(1), m.group(2)
    name = f"lps_{version}_{target}.tar.gz"
    assert name in sums, f"the release has no {name}"
    seen.add(target)
    return (f'url "https://github.com/lensproof/lps-cli/releases/download/v{version}/{name}"'
            f'{gap}sha256 "{sums[name]}"')
text = re.sub(r'url "[^"]*/lps_[^"_]+_((?:darwin|linux)_(?:amd64|arm64))\.tar\.gz"(\s+)sha256 "[0-9a-f]{64}"',
              repoint, text)
assert seen == {"darwin_arm64", "darwin_amd64", "linux_arm64", "linux_amd64"}, f"repointed only {sorted(seen)}"
open(formula_path, "w").write(text)
PY
ruby -c Formula/lps.rb >/dev/null
git --no-pager diff --stat
echo "Formula/lps.rb now points at $tag. Next: brew install and brew test from this tap, then commit."
