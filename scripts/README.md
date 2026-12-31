
# TurkishDroid Build Scripts

This directory contains scripts used to prepare and integrate TurkishDroid into an Android source tree.

## apply-turkishdroid.sh

Integrates the TurkishDroid product configuration into the PHH-TrebleDroid Android 11 GSI target.

### Target

- PHH target: treble_a64_bvS
- Android: 11
- Base: LineageOS 18.1

### Usage

Run from the Android source root:

```bash
bash vendor/turkishdroid/scripts/apply-turkishdroid.sh
```

## setup-turkishdroid.sh

Clones the TurkishDroid repository into the Android source tree.

### Usage

Run from the Android source root:

```bash
bash vendor/turkishdroid/scripts/setup-turkishdroid.sh
```

### Requirements

- Git installed
- Network access
- Initialized Android source tree

## Important

These scripts are preparation tools. A successful Android build requires a synchronized LineageOS 18.1 and PHH-TrebleDroid source tree.
