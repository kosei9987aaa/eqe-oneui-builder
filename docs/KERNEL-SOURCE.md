# Kernel source (official Motorola)

The port uses the stock eqe kernel unmodified (Android 13 GKI 5.15
base, vendor VNDK33). Official Motorola source, verified 2026-12-18:

- Kernel: https://github.com/MotorolaMobilityLLC/kernel-msm/tree/android-14-release-u2um34.27-38-5
  - Also: `android-14-release-u2ums34.27-38-1-2-3-1`
    (commit 96df307775a3f6294116363ca0c81befb11cdac6)
- Kernel modules: https://github.com/MotorolaMobilityLLC/motorola-kernel-modules/tree/android-14-release-u2um34.27-38-5
- Device tree: https://github.com/MotorolaMobilityLLC/kernel-devicetree/tree/android-14-release-u2um34.27-38-5

Verification: the devicetree branch contains eqe-specific files,
including `qcom/crow-eqe-base.dts`, `qcom/crow-eqe-evt1-jp-overlay.dts`
(Japan variant) and `qcom/crow-eqe-fingerprint-overlay.dtsi`.
U2UM34M is the Edge 50 Pro build family (cf. MotorolaMobilityLLC
kernel-msm issue #608, "Kernel Source for Motorola Edge 50 Pro -
U2UM34M.27-38-1").
