# Disk layouts (disko)

Disk layouts are **named profiles**, selected by name — exactly like themes
in [`../modules/themes`](../modules/themes). A host picks its layout with the
`diskProfile` key on its profile in `flake.nix` (plus `diskDevice`, the raw
disk); at install time you pick with `--arg profile <name>`.

```
disks/
├── default.nix          # the named selector + disko CLI entry
├── lvm-xfs-home.nix     # the only profile for now
└── README.md
```

The selected profile is consumed in **both** places, so it is the single
source of truth for the whole layout:

- the [disko](https://github.com/nix-community/disko) CLI writes the
  partitions at install time (`default.nix` is the CLI entry, exposed as the
  flake package `.#disko`), and
- the NixOS side (`hosts/labbi/disko.nix`, `disko.enableConfig = true`)
  derives `fileSystems` from the same spec at evaluation time.

## Profiles

### `lvm-xfs-home`

Unencrypted LVM: xfs root + separate ext4 `/home` LV.

| Part   | Size | Filesystem | Mountpoint |
| ------ | ---- | ---------- | ---------- |
| boot   | 1M   | GPT        |            |
| esp    | 1G   | vfat       | `/boot`    |
| LVM    | rest | LVM2       |            |
| └ root | 100G | xfs        | `/`        |
| └ home | rest | ext4       | `/home`    |

There is no swap partition — swap is provided by zram
(`hosts/labbi/virtualisation.nix`). `/nix` and `/persist` are regular
directories on the root filesystem; `/persist` is for data that should
survive a reinstall of the system.

**Filesystem choices.** `root` is xfs: fast, robust, zero-maintenance. `home`
is ext4: mature, zero-maintenance, and `/home` does not need anything
special. `ESP` is vfat because UEFI requires it.

**`/home` is outside of root.** It lives on its own logical volume
(`main/home`), so home data stays intact when root is reformatted or the
system is reinstalled.

## Adding a profile

Copy `lvm-xfs-home.nix`, give it a name, and register it in the
`profiles` map in `default.nix`:

```nix
profiles = {
  lvm-xfs-home = import ./lvm-xfs-home.nix;
  # my-new-layout = import ./my-new-layout.nix;
};
```

The profile is an attrset with `description` and
`devices = { device }: { disk = { main = ...; }; };` — the
disko device table for a raw disk (`device`), plus any top-level `lvm_vg`
/ `mdadm` / `zpool` devices the layout needs (see the
[disko README](https://github.com/nix-community/disko) for all supported
device types).

## The `disko` flag

The labbi host profile in `flake.nix` carries `disko = true`. The NixOS side
of the layout is only imported while the flag is on; with `disko = false`,
the legacy layout in `hosts/labbi/hardware.nix` (the old xfs root) is used
instead.

## LVM

Everything below the ESP sits in a single LVM physical volume (partition
type `8E33`) in the volume group `main`:

| LV          | Size | Contents           |
| ----------- | ---- | ------------------ |
| `main/root` | 100G | xfs `/`            |
| `main/home` | rest | ext4 `/home`       |

At runtime the devices appear as `/dev/mapper/main-root` and
`/dev/mapper/main-home`. Booting an LVM root needs no special configuration:
the NixOS initrd always contains `lvm2` (whose udev rules activate the VG
and create the `/dev/mapper/*` nodes before the root FS is mounted), disko
adds the required `dm-*` kernel modules, and xfs/ext4 are built into the
default NixOS kernel.

## Installation (labbi)

The disk is (re)partitioned with disko — **one-time, destructive**.

```shell
# 1. Clone this repo
git clone <this-repo> /mnt/etc/nixos && cd /mnt/etc/nixos

# 2. Partition and format the disk (DESTRUCTIVE — back up first)
sudo nix run .#disko -- --mode disko ./disks/default.nix \
  --argstr device /dev/nvme0n1

# 3. Sanity-check the result
lsblk
sudo blkid

# 4. Install the system
sudo nixos-rebuild boot --flake '.#labbi'
# reboot, then:
sudo nixos-rebuild switch --flake '.#labbi'
```

Note: `--argstr profile <name>` selects a different disk profile (default:
`lvm-xfs-home`); `--argstr device` must match `diskDevice` on the host
profile.

**The one-time re-partition.** The flag is committed as `true`. To actually
move an existing disk over:

1. Back up the disk (the disko run wipes it).
2. Boot a live environment and run the disko command above (the pinned disko
   version, matching the flake input).
3. Check with `lsblk` / `blkid`, then `nixos-rebuild boot --flake '.#labbi'`.

Until step 2 is done, keep `disko = false` on the labbi profile so rebuilds
keep pointing at the old layout.
