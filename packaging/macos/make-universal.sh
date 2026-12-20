#!/usr/bin/env bash
#
# Package Crusader for macOS as a universal (Apple Silicon + Intel) build.
#
# Expects release builds for both architectures to exist already:
#   src/target/aarch64-apple-darwin/release/{crusader,crusader-gui}
#   src/target/x86_64-apple-darwin/release/{crusader,crusader-gui}
#
# Produces, in the output directory (default: dist/):
#   Crusader.app                         universal GUI app bundle (ad-hoc signed),
#                                        with Crusader.icns generated from media/Crusader.png
#   crusader                             universal command line binary (ad-hoc signed)
#   Crusader-macOS-Universal.dmg         disk image: Crusader.app with an arrow to an
#                                        Applications link, and crusader-cli/crusader below
#
# The disk image's window layout is in dmg/settings.py. It is applied by dmgbuild,
# which is installed from PyPI into a temporary virtual environment (needs Python 3.11+
# and network access).
#
# Usage: packaging/macos/make-universal.sh [output-dir] [version]
#   version defaults to the VERSION constant in src/crusader-lib/src/lib.rs

set -euo pipefail

dmgbuild_version="2.0.0"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/../.." && pwd)"
out="${1:-$root/dist}"
version="${2:-}"

if [[ -z "$version" ]]; then
    version="$(sed -n 's/^const VERSION: &str = "\(.*\)";/\1/p' "$root/src/crusader-lib/src/lib.rs")"
fi
version="${version#v}"
if [[ -z "$version" ]]; then
    echo "error: could not determine version" >&2
    exit 1
fi
# CFBundleVersion / CFBundleShortVersionString must be numeric (e.g. 0.3.3).
bundle_version="${version%%-*}"

arm="$root/src/target/aarch64-apple-darwin/release"
x86="$root/src/target/x86_64-apple-darwin/release"
for bin in crusader crusader-gui; do
    for dir in "$arm" "$x86"; do
        if [[ ! -f "$dir/$bin" ]]; then
            echo "error: missing $dir/$bin (build both targets with --release first)" >&2
            exit 1
        fi
    done
done

rm -rf "$out"
mkdir -p "$out"

echo "==> Creating universal binaries"
lipo -create -output "$out/crusader" "$arm/crusader" "$x86/crusader"
lipo -create -output "$out/crusader-gui" "$arm/crusader-gui" "$x86/crusader-gui"

echo "==> Assembling Crusader.app (version $version)"
app="$out/Crusader.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
mv "$out/crusader-gui" "$app/Contents/MacOS/crusader-gui"
# Build the icon from the PNG master: iconutil needs every size in an .iconset.
iconset="$(mktemp -d)/Crusader.iconset"
mkdir -p "$iconset"
for size in 16 32 128 256 512; do
    sips -z "$size" "$size" "$root/media/Crusader.png" --out "$iconset/icon_${size}x${size}.png" >/dev/null
    double=$((size * 2))
    sips -z "$double" "$double" "$root/media/Crusader.png" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil --convert icns --output "$app/Contents/Resources/Crusader.icns" "$iconset"
rm -rf "$(dirname "$iconset")"
sed "s/@VERSION@/$bundle_version/g" "$here/Info.plist" > "$app/Contents/Info.plist"
printf 'APPL????' > "$app/Contents/PkgInfo"
# The standard macOS About panel shows Credits.rtf (the link to the project).
cp "$here/Credits.rtf" "$app/Contents/Resources/Credits.rtf"

echo "==> Ad-hoc signing"
codesign --force --sign - --timestamp=none "$out/crusader"
codesign --force --sign - --timestamp=none "$app"

echo "==> Verifying"
plutil -lint "$app/Contents/Info.plist"
for bin in "$out/crusader" "$app/Contents/MacOS/crusader-gui"; do
    archs="$(lipo -archs "$bin")"
    echo "$bin: $archs"
    [[ "$archs" == *x86_64* && "$archs" == *arm64* ]] || {
        echo "error: $bin is not universal" >&2
        exit 1
    }
done
codesign --verify --strict --verbose=2 "$out/crusader"
codesign --verify --deep --strict --verbose=2 "$app"

echo "==> Building disk image"
staging="$(mktemp -d)"
venv="$(mktemp -d)"
trap 'rm -rf "$staging" "$venv"' EXIT
python3 -m venv "$venv"
"$venv/bin/pip" install --quiet --disable-pip-version-check "dmgbuild==$dmgbuild_version"
ditto "$app" "$staging/Crusader.app"
mkdir "$staging/crusader-cli"
cp -p "$out/crusader" "$staging/crusader-cli/crusader"
dmg="$out/Crusader-macOS-Universal.dmg"
"$venv/bin/dmgbuild" -s "$here/dmg/settings.py" \
    -D staging="$staging" -D background="$here/dmg/background.png" \
    "Crusader $version" "$dmg"

echo "==> Done: $dmg"
