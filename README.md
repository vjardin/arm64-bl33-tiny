# Minimal BL33 Stub for ARM Trusted Firmware

Tested on Marvell Armada 8040.

## What is BL33?

In ARM Trusted Firmware (TF-A), the boot process follows a chain of bootloaders:

- BL1: First stage bootloader in ROM (EL3)
- BL2: Trusted boot firmware (EL1-S)
- BL31: EL3 runtime firmware (secure monitor)
- BL32: Secure-EL1 payload (optional, e.g., OP-TEE)
- BL33: Non-secure world bootloader (typically U-Boot or UEFI)

BL33 is the final stage that TF-A hands off control to. It runs in non-secure
EL2 or EL1 and is responsible for loading the operating system.

## Why This Minimal Stub?

This project provides a tiny BL33 image (~32 bytes) useful for:

- Testing TF-A builds without a full bootloader
- Verifying the boot chain reaches BL33
- Debugging early platform bring-up
- Reducing complexity when troubleshooting TF-A

The stub simply prints 'B' to the UART (AP806 at 0xF0512000) to confirm
execution, then enters an infinite low-power loop using WFE (Wait For Event).

## Building

Prerequisites: AArch64 cross-compiler toolchain.

```sh
make

# Custom toolchain prefix, for instance from Buildroot
# make CROSS_COMPILE=aarch64-none-elf-

# Clean build artifacts
make clean
```

Output: `bl33_stub.bin` - raw binary ready for TF-A integration.

## Integration with TF-A

Copy `bl33_stub.bin` to your TF-A build as the BL33 image:

```
make PLAT=<platform> BL33=/path/to/bl33_stub.bin all fip
```

This is sufficient because:

- TF-A only requires a valid entry point at the BL33 load address
- No initialization is needed (TF-A already configured the CPU and memory)
- The WFE loop is power-efficient and keeps the CPU in a known state

## License

Public domain. Use freely for any purpose.
