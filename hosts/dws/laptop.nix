# Laptop: Acer Aspire A315-42 (Ryzen 5 3500U, BIOS V1.08). Power profiles,
# upower, fwupd and zram are set up in modules/nixos/desktop/services.nix.
{ ... }:

{
  # No battery charge limit: the kernel has no charge_control_end_threshold
  # for this battery, and the out-of-tree acer-wmi-battery driver (tried
  # 2026-12-22) loads but finds no modes ("available modes:" empty,
  # health_mode -1), so this firmware has no Acer health mode.

  # Suspend uses S3 ("deep", the firmware default here), the lid suspends
  # (logind default). No hibernation: the 8.8 GiB swap partition is smaller
  # than RAM (14 GiB).
}
