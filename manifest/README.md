
# TurkishDroid Source Manifests

TurkishDroid is based on LineageOS 18.1 and PHH-TrebleDroid.

## Platform

- Android version: 11
- Base ROM: LineageOS 18.1
- GSI framework: PHH-TrebleDroid
- PHH branch: android-11.0

## Manifest Files

- `default.xml`: Project manifest reference.
- `treble.xml`: PHH-TrebleDroid Android 11 project definitions.

## Source Initialization

Initialize the LineageOS 18.1 source tree:

```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-18.1 --git-lfs --no-clone-bundle
```

## PHH Manifest Setup

Copy the PHH manifest into the Repo local manifests directory:

```bash
mkdir -p .repo/local_manifests
```

The PHH manifest must be available at:

`.repo/local_manifests/treble.xml`

Then synchronize the Android sources:

```bash
repo sync -c -j2
```

## Important

The files in this directory document source configuration.

They do not independently download, synchronize, or build Android sources.
