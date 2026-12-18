# eqe One UI 7 builder (blob-free, WIP)

Builds the One UI 7 / Android 15 port for Motorola edge 50s pro
(**eqe**, XT2403-5) locally from a donor dump **you supply**.
This repo contains scripts, config and docs only — no Samsung or
Motorola proprietary images, APKs or jars.

**Status: NOT yet a working one-click builder.** See
`docs/BLOCKERS.md`. Do not flash anything produced by an unfinished
run; the script refuses to continue past validation until the patch
set is complete.

## What you supply

- Donor dump: Galaxy S23 Ultra (SM-S918B / dm3q) One UI 7.
  - Exact tested donor: `S918BXXU8ZYC3` (AP3A.240905.015.A2), a beta
    build Samsung's firmware server no longer serves.
  - Planned path: rebase to a stable One UI 7 build (e.g. DYD9) so
    users can obtain the donor themselves. Not done yet.
- Your eqe stock vendor/odm dump (from your own device/firmware).

## Kernel source

This port runs the stock eqe kernel unmodified. Official source:
see `docs/KERNEL-SOURCE.md`.

## Usage (once complete)

```sh
./scripts/build.sh --donor /path/to/dm3q-dump --vendor /path/to/eqe-vendor
```

AI disclosure: patching/build code written with heavy AI assistance
(Muse, Meta AI), directed and tested by the maintainer on real
hardware.
