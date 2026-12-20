# BootMedic

A bootable USB for troubleshooting a Windows desktop when Windows won't start. It runs from memory, checks internal drives and firmware, and lets you ask a local AI about the results.

**[Get BootMedic v0.1.0](https://github.com/jahurier/BootMedic/releases/tag/v0.1.0)** · [USB instructions](START-HERE.txt) · [Build notes](src/README.txt)

## Start here

1. Download **BootMedic.iso** (1.16 GB) from the release assets. It includes the model. The source ZIP is for developers.
2. On a working PC or Mac, open [balenaEtcher](https://etcher.balena.io/). Select **Flash from file**, choose the ISO and select a spare USB drive of at least 2 GB. **Flashing erases the selected drive.** Check its name and capacity. Keep the Windows installer separate.
3. Flash, wait for validation and eject. Cancel any prompts to reformat the USB.
4. Start the target PC and choose the USB in its one-time boot menu. Leave the first option selected. Press **1** for the report and photograph it before shutting down.

**If there's no display or firmware menu**, a USB program can't start until the motherboard can boot it. Try a single display over HDMI on the graphics card and check the motherboard manual. Avoid clearing TPM or Secure Boot keys. Have the BitLocker recovery key before changing firmware settings.

## What it can do

| Option | Behavior |
| --- | --- |
| 1 · Report | Shows boot mode, visible firmware settings, TPM, hardware, disk layout, basic SMART status and Windows boot file checks. |
| 2 · Offline AI | Explains scan results using Qwen2.5 1.5B on the CPU. First use verifies the model. It can take several minutes. |
| 3 · Search | Asks for approval before sending your search terms to Microsoft Learn or DuckDuckGo over wired Ethernet. You can ask the local model about a result. |
| 4 · Windows 11 | Shows partial compatibility checks. Use Microsoft PC Health Check to confirm eligibility. |
| 5 · Recovery | Explains next steps, including when to use Windows Startup Repair. |
| 6 · Rescan | Refreshes the evidence. **R** restarts and **P** powers off. |

![Example read-only scan from a virtual PC with no internal disk](docs/legacy-bios.png)

The diagnostic console requests read-only access and skips USB disks. The AI cannot run commands. Advice can be wrong. There is no automatic partition conversion, bootloader rewrite, firmware reset or Windows installation.

The UEFI start menu can try the first existing Windows EFI loader once with confirmation. Use it only with a single trusted Windows installation. Windows can write to disk once it starts. Firmware may see fewer devices than Linux. A [loader not found message](docs/loader-not-found.png) does not establish that the drive is damaged.

## Requirements and limits

- Intel or AMD x86-64 PC with USB boot. 4 GB RAM recommended. Legacy BIOS or 64-bit UEFI. Enforced Secure Boot can reject this unsigned image.
- US keyboard layout. Wired Ethernet with DHCP is optional. Driver support is limited. Search providers can block requests.
- The USB boot mode may differ from the installed Windows boot mode. An unknown reading is inconclusive.
- Experimental build. Tested in QEMU with BIOS and UEFI, including simulated Windows boot files. Local inference was tested separately. Physical PCs and a complete Windows boot have not been verified.

## Verify and build

Download the checksum with the ISO. From the download directory on macOS, run `shasum -a 256 -c BootMedic.iso.sha256`. On Windows, compare `Get-FileHash .\BootMedic.iso -Algorithm SHA256` in PowerShell with the checksum file.

Run `python3 -B src/check.py` for the diagnostic checks. To rebuild in a clean checkout with Docker, Bash, curl and shasum available, run `bash src/build.sh`. It downloads the model and runtime sources, verifies both hashes, and assembles the ISO. Debian packages can change between builds.

See the [model license](src/Qwen-LICENSE), [llama.cpp license](src/llama-LICENSE), [Debian package inventory](src/debian-build-packages.txt) and [upstream sources](src/README.txt).
