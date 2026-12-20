BootMedic personal recovery image, x86-64. The ISO is ready to flash.
Rebuild from a fresh directory with src/ beneath it and run bash src/build.sh.
Requires Docker with amd64 support, bash, curl, shasum and internet access.
The scripts select current Debian trixie packages so rebuilds will vary.
Base kernel in this build is Debian 6.12.122-1, amd64.
The docker containers and packages used here are for building and emulation.
The actual initramfs includes only selected commands and libraries.

Model from https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF
Q4_K_M, Apache 2.0. Runtime from https://github.com/ggml-org/llama.cpp
b5046, MIT. Modifications to the simple example and CPU flags are in
engine.sh and portable.sh. Debian sources at https://sources.debian.org/
Use Python 3.11 or later to run python3 -B src/check.py.

The virtual test disk is synthetic. Its EFI and BCD placeholders demonstrate
detection only and cannot boot Windows. The boot menu sees only devices
exposed by the firmware. Its view may differ from the Linux scan.
