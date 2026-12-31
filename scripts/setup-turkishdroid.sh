
#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/ahmeturesin/TurkishDroid.git"
DESTINATION="vendor/turkishdroid"

if [[ ! -d ".repo" ]]; then
    echo "ERROR: Run this script from the Android source root."
    exit 1
fi

if [[ -e "$DESTINATION" ]]; then
    echo "ERROR: $DESTINATION already exists."
    exit 1
fi

mkdir -p vendor
git clone --depth=1 "$REPO_URL" "$DESTINATION"

echo "TurkishDroid repository installed successfully."
