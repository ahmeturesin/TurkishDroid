
#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/ahmeturesin/TurkishDroid.git"
DESTINATION="vendor/turkishdroid"

if [[ ! -d ".repo" ]]; then
    echo "ERROR: Android source root not detected."
    exit 1
fi

if ! command -v git >/dev/null 2>&1; then
    echo "ERROR: Git is not installed."
    exit 1
fi

if [[ -e "$DESTINATION" ]]; then
    echo "ERROR: Destination already exists: $DESTINATION"
    echo "Remove or rename it before running this script."
    exit 1
fi

mkdir -p vendor

echo "Cloning TurkishDroid repository..."

git clone --depth=1 "$REPO_URL" "$DESTINATION"

echo "TurkishDroid repository installed successfully."
echo "Location: $DESTINATION"
