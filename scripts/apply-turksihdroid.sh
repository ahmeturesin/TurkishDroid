
#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(pwd)"
PHH_DIR="$ROOT_DIR/device/phh/treble"
TARGET="$PHH_DIR/treble_a64_bvS.mk"
CUSTOM_MK="vendor/turkishdroid/gsi/product.mk"

if [[ ! -d "$ROOT_DIR/.repo" ]]; then
    echo "ERROR: Android source root not detected."
    exit 1
fi

if [[ ! -f "$PHH_DIR/generate.sh" ]]; then
    echo "ERROR: PHH generate.sh not found."
    exit 1
fi

if [[ ! -f "$ROOT_DIR/$CUSTOM_MK" ]]; then
    echo "ERROR: TurkishDroid product.mk not found."
    exit 1
fi

echo "Generating PHH GSI products..."

(
    cd "$PHH_DIR"
    bash ./generate.sh
)

if [[ ! -f "$TARGET" ]]; then
    echo "ERROR: treble_a64_bvS.mk was not generated."
    exit 1
fi

if ! grep -Fq "$CUSTOM_MK" "$TARGET"; then
    printf '\n$(call inherit-product, %s)\n' "$CUSTOM_MK" >> "$TARGET"
fi

echo "TurkishDroid integration completed."
echo "Target: treble_a64_bvS"
