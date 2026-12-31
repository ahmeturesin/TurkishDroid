
# TurkishDroid Build Guide

## Project Base

- Android version: 11
- ROM base: LineageOS 18.1
- GSI framework: PHH-TrebleDroid
- Initial test device: Samsung Galaxy J4 (j4lte)

## GSI Target

- PHH target: treble_a64_bvS
- Architecture: ARM
- Binder bitness: 64-bit
- Build variant: userdebug

## Source Preparation

1. Initialize the LineageOS 18.1 source repository.
2. Add the PHH-TrebleDroid Android 11 manifest.
3. Synchronize the Android source repositories.
4. Run the PHH GSI generation script.
5. Integrate the TurkishDroid product configuration.
6. Build and test the generated GSI image.

## Important

The build configuration in this repository is currently a project configuration template.

A successful build requires validation against the actual LineageOS 18.1 and PHH-TrebleDroid source trees.
