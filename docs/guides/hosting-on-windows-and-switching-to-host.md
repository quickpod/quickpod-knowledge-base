# Becoming a Host and Hosting on a Windows PC

## Switch a regular account to a host account

Open Become a Host in the console while signed in. The e-mail address must be verified. Read and accept the Hosting Agreement and confirm the switch. The switch is permanent: a host account cannot be switched back. A host account is also a full user account: credit, pods and templates stay, and the account can keep renting machines.

## Windows 11 requirements

Windows 11 (64-bit), an NVIDIA GPU with Windows driver 535 or newer, at least 8 GB of RAM and 120 GB of free disk. Windows 10 is not supported. The installer runs from an administrator PowerShell, sets up a dedicated WSL2 Ubuntu and takes 15 to 30 minutes. The exact command with the host key is shown under Hosting, Add machine. Keep the host key private.

## Machine mode on Windows: Interruptible or Dedicated

A Windows host chooses a machine mode when the PC is added, and can change it later:

- Interruptible: the PC runs interruptible (spot) pods only. The owner can pause it at any time, and it pauses by itself when the owner uses the PC (keyboard or mouse activity, an intensive program, another app using the GPU). Pods resume after the PC has been idle for a while (10 minutes by default).
- Dedicated (On demand): the PC accepts on-demand rentals and interruptible pods. On-demand rentals are not paused, and a host cannot end a rental.

A paused machine takes no new pods and its offers are hidden.

## Good to know for every host

- No ports are opened or forwarded. The machine connects to a QuickPod relay with outbound connections only.
- Turn off sleep so the PC stays reachable. The tray icon is blue when rentable, grey when not, amber when it needs attention.
- Host software updates itself and installs only updates signed by QuickPod.
- Unlisting a machine blocks new rentals only. Running rentals continue.
- New hosts start at a 25% platform fee. The Host Participation Program lowers it in steps to 17% with the qualifying units kept active (a GPU with 16 GB or more, or every 16 threads of a CPU-only machine).
