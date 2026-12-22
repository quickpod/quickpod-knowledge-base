# Machine Setup

Add a machine from the console: **Hosting → Add machine**. Your e-mail address must be verified first. The dialog shows the exact commands with your host key filled in. **Keep that key private**: anyone holding it can add machines to your account.

You can host on three platforms:

| Platform | For | Notes |
| --- | --- | --- |
| **Ubuntu 24.04 / 26.04 LTS** | Linux machines you also manage yourself | standard or server install |
| **Windows 11** | gaming / workstation PCs | runs in a dedicated WSL2 Ubuntu |
| **QuickOS Appliance** | dedicated machines | locked-down OS, earns the **Secure Host** badge; see [Secure Host & QuickOS Appliance](secure-host.md) |

Ubuntu 22.04 and other distributions are **not supported**, and machines running old host software are refused.

## Networking: relay only, no open ports

Hosts **do not open or forward any ports**. Renters reach your machine through a QuickPod relay that your machine connects to with outbound connections only. A public IP isn't needed, and CGNAT works. You just need a stable outbound internet connection (HTTPS).

## Ubuntu 24.04 / 26.04

Before you start:

* Use a clean standard Ubuntu 24.04 or 26.04 install with the NVIDIA driver working (`nvidia-smi`) for GPU machines.
* Don't create local users named `user` or `quickpod`.
* If you can, leave **unpartitioned disk space**. The installer builds the pod storage area (XFS) there. Otherwise it uses a loopback file on the existing filesystem.

Install as root (`sudo su -`):

```bash
wget -O install.bin https://data1.quickpod.io/install.bin && chmod 755 ./install.bin && ./install.bin --no-open-ports YOUR_HOST_KEY
```

Useful options:

```bash
./install.bin --help                                   # all options
./install.bin --no-open-ports --no-partitioning KEY    # do not touch unpartitioned space
./install.bin --no-open-ports --storage-size 500 KEY   # size of the loopback storage file, in GB
./install.bin --no-open-ports -v 3 KEY                 # verbose output when an install fails
```

The install log is written to `quickpod_host_install.log`. The old `--open-ports` mode is refused.

**Moving an older install to relay mode:**

```bash
wget -O relay-setup.sh https://data1.quickpod.io/relay-setup.sh
sudo bash relay-setup.sh
```

**Updates** are automatic: the machine checks every hour and installs signed updates by itself.

## Windows 11

Requirements: Windows 11 (build 22000 or newer, 64-bit; Windows 10 is not supported), at least 8 GB RAM and 120 GB free disk, and NVIDIA Windows driver 535 or newer. Don't install a Linux NVIDIA driver inside WSL.

Install from an **administrator PowerShell**:

```powershell
irm https://data1.quickpod.io/install-windows.ps1 | iex
```

Options: `-ApiKey <key>`, `-Ubuntu 24.04|26.04` (default 24.04), `-Rent auto|always|manual`, `-Yes`, `-DryRun`, `-SkipDefenderExclusions`, `-UnblockDownloads`.

* The installer sets up a dedicated WSL2 Ubuntu, takes 15–30 minutes, and may reboot and continue by itself.
* It adds the Microsoft Defender exclusions it needs (QuickPod folders and its own processes), unless you pass `-SkipDefenderExclusions`.
* The programs are signed by **Dosvak LLC** (verified publisher).
* The agent runs as the `QuickPodAgent` service with a tray icon: **blue** = rentable, **grey** = not rentable, **amber** = needs attention.
* Turn off sleep, so the machine stays reachable.
* After the install you choose the **machine mode** (Interruptible or Dedicated). See [Machine Settings & Pricing](machine-settings.md#windows-machine-mode).
* Tools: `quickpod-win-agent doctor` (add `--bundle` to collect diagnostics for support) and `quickpod-win-uninstall`.

## QuickOS Appliance

See [Secure Host & QuickOS Appliance](secure-host.md).

## After installing

The machine appears under **Hosting**. Set prices and options, then switch the listing **On**. See [Machine Settings & Pricing](machine-settings.md).

Help: [Discord](https://discord.gg/quickpod) (host channels unlock after you link your Discord in the console), or help@quickpod.io.
