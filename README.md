# Lunaris AOSP 16.2 — Samsung Galaxy Tab A7 Lite LTE (`SM-T225` / `gta7lite`)

Device tree, local manifest, and GitHub Actions build workflow for porting **Lunaris AOSP 16.2 (Android 16 QPR2)** to the **Samsung Galaxy Tab A7 Lite LTE (`SM-T225`, `gta7lite`)**.

## Device Specifications

| Component | Specification |
| --- | --- |
| Model | Samsung Galaxy Tab A7 Lite LTE (`SM-T225`, codename `gta7lite`) |
| SoC | MediaTek MT8768T / `mt6765` (8× Cortex-A53) |
| GPU | Imagination PowerVR GE8320 |
| RAM | 3 GB + 2 GB LZ4 ZRAM |
| Display | 8.7" LCD, 800×1340, 60 Hz, 213 dpi (`sw601dp` tablet layout) |
| Partition Layout | Non-A/B (A-only) with Dynamic Partitions (`super` ~5.5 GB) |
| Cellular | LTE FDD/TDD + WCDMA + GSM (`Lf/Lt/W/G`, MTK CCCI + `IRadio@1.5`) |

## Key Porting & Optimization Highlights

All Lunaris AOSP 16.2 features are kept intact — nothing is stripped:

- **Android 16 QPR2 (`bp4a`) Compatibility**:
  - Uses `LineageOS/android_hardware_mediatek` (`lineage-23.2`) + `lib_driver_cmd_mt66xx` (`KimKhoaDev/android_hardware_mediatek@16.2`) for MT6631 Wi-Fi/AP/P2P.
  - Uses `gta7lite/android_kernel_samsung_mt6765` (`lineage-23.0`) with `CONFIG_XFRM_MIGRATE` and `DrvGen.py` fixes.
  - Bundles `libbinder-v32` prebuilt compat library in `device/samsung/mt6765-common` (removed from `hardware/lineage/compat` on `lineage-23.2`) and updates `-ndk_platform.vendor` references to `-ndk.vendor`.
- **Full LTE / RIL Support**:
  - Inherits `vendor/lineage/config/common_full_tablet.mk`, sets `TARGET_IS_WIFI-ONLY := false`, uses `gta7lite_defconfig`, removes `wifi-only`/`noril` props, and applies `manifest_ril.xml` (`@1.5::IRadio`) + `vendor_ril.prop` (`Lf/Lt/W/G`) + `umts_*` SELinux `file_contexts`.
- **Tablet UX Optimizations**:
  - Full tablet UI (`PRODUCT_CHARACTERISTICS := tablet`, 4-way rotation including lockscreen & Setup Wizard, split-screen & freeform multi-window, `LMOFreeform`, `LMOFreeformSidebar`, adaptive brightness via AMS `tsl2540`).
  - Fixes `ExactCalculator` `sw600dp` portrait clipping at 213 dpi and disables bogus proximity-sensor wake checks (device has no proximity sensor).
- **Performance Optimizations (MT8768T + PowerVR GE8320 + 3 GB RAM)**:
  - `TARGET_ENABLE_BLUR := true` + `TARGET_LOW_END_BLUR := true` (`kawase_darkmoon` GPU-friendly blur) + `config_avoidGfxAccel=false`.
  - `TARGET_OPTIMIZED_DEXOPT := true` (`speed-profile` / `speed` ART compilation) & `SURFACE_FLINGER_BOOST := true` (`uclamp.min=135`).
  - Threaded SkiaGL (`skiaglthreaded`), disabled SF/GL backpressure stalls, 3 GB Dalvik heap profile, PSI-based LMKD tuning, and post-boot eMMC read-ahead (`128 KB`) & VM writeback tuning.

## Building Locally

```bash
mkdir -p lunaris-16.2 && cd lunaris-16.2
repo init -u https://github.com/Lunaris-AOSP/android.git -b 16.2 --git-lfs --depth=1

mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/KimKhoaDev/android_device_samsung_gta7lite/16.2/local_manifests/gta7lite.xml \
  -o .repo/local_manifests/gta7lite.xml

repo sync -c --no-clone-bundle --no-tags --optimized-fetch --prune --force-sync -j$(nproc)

source build/envsetup.sh
breakfast gta7lite userdebug
mka bacon
```

Set `export WITH_GMS=true` before `breakfast` if you want a GMS build instead of VANILLA.

## Building with GitHub Actions

Go to **Actions → Build Lunaris AOSP 16.2 (gta7lite) → Run workflow**:

- Choose `build_variant` (`userdebug`, `user`, `eng`), `with_gms` (`false` / `true`), and `build_target` (`bacon`, `bootimage`, `recoveryimage`).
- For full `bacon` ROM builds (~250 GB disk required), set `runner_label` to a self-hosted runner or GitHub larger runner (`ubuntu-24.04` standard runners work for validation and lightweight targets, but lack the ~250 GB disk needed for a full AOSP sync + compile).
- Built images (`Lunaris-AOSP-*.zip`, `boot.img`, `dtbo.img`, `recovery.img`, `vbmeta.img`, `SHA256SUMS.txt`) are automatically published to GitHub Releases.

## Credits

- [Lunaris-AOSP](https://github.com/Lunaris-AOSP)
- [gta7lite](https://github.com/gta7lite) (`mt6765-common`, kernel, vendor blobs)
- [dazecjx](https://github.com/dazecjx/android_device_samsung_gta7lite) (SM-T225 LTE bringup & RIL fixes)
- [srnoth](https://github.com/srnoth/galaxy-tab-a7-lite-lineageos) (hardware sensor & display notes)
- [LineageOS](https://github.com/LineageOS)
