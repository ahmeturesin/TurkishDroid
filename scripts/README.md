
# TurkishDroid Build Scripts

## apply-turkishdroid.sh

This script integrates TurkishDroid configuration into the PHH-TrebleDroid Android 11 GSI target.

## Target

- PHH target: treble_a64_bvS
- Android: 11
- Base: LineageOS 18.1

## Usage

Run the script from the root directory of the synchronized Android source tree:

```bash
bash vendor/turkishdroid/scripts/apply-turkishdroid.sh
```

## Requirements

- LineageOS 18.1 source tree
- PHH-TrebleDroid Android 11 sources
- Generated PHH GSI product files
- TurkishDroid repository available at `vendor/turkishdroid/`

The script must be run after source synchronization.
