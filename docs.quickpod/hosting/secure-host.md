# Secure Host & QuickOS Appliance

## What the Secure Host badge means

Machines with the **Secure Host** badge run the **QuickOS Appliance**, a locked-down system that the host can't log in to. QuickPod verifies at every start, and every hour:

* Secure Boot is on,
* only the signed QuickOS system booted,
* pod storage is encrypted to that machine.

The badge shows when the machine was last verified and its QuickOS version.

**Not covered:** the memory of a running pod is not encrypted, and QuickPod support can log in for maintenance (each support session is shown on the machine's screen and logged).

Renters can filter search with **Secure Host Only**, and network volumes attached on a Secure Host can't be read by that host.

## Host: install the QuickOS Appliance

The appliance **erases its install disk** and turns the machine into a dedicated host. It has no login and no command line, includes the NVIDIA driver, and accepts no incoming connections.

**Requirements**

* UEFI with **Secure Boot** (standard keys) and **TPM 2.0** (firmware TPM such as AMD fTPM / Intel PTT is fine). The firmware must measure into the SHA-256 PCR bank.
* Wired network.
* A USB stick of 4 GB or more. A second disk is recommended.
* A machine without an NVIDIA GPU is listed as a CPU machine.

**Steps**

1. Download the current ISO from **Hosting → Add machine → QuickOS Appliance** (the dialog shows the version and its SHA-256 checksum) and verify the checksum.
2. Write the ISO to the USB stick as a raw image (e.g. `dd`, Rufus in DD mode, balenaEtcher).
3. Boot from it and enrol the QuickOS key (`QUICKOS-MOK.cer`) when asked, as described in the dialog.
4. After installation, enrol the machine from its screen by entering your host key. It shows "OK: enrolled as machine …". The machine stays with that account until it is reinstalled.

**Updates:** the appliance updates itself and restarts only when no pod runs (or at the latest after 7 days). A failed update is rolled back automatically.

Then set prices and list the machine as usual: [Machine Settings & Pricing](machine-settings.md).
