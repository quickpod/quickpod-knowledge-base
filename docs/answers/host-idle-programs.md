# Can I run my own program or miner on my GPUs while nobody rents them?

Yes, on Ubuntu and Windows hosts, with Idle Programs. QuickPod starts your program on free GPUs, stops it on a GPU before a renter's pod starts there, and starts it again about two minutes after the rental. The machine stays listed meanwhile. It is off until you set it up. Once it is set up, the "Idle programs" button on the machine card shows it and switches it off and on. QuickPod cannot see or change the command.

Ubuntu: name the program in `/etc/quickpod/idle-programs.json` on the machine. Guide: https://docs.quickpod.io/hosting/idle-programs

Windows: right-click the QuickPod icon next to the clock, open Idle program, choose the program and tick "Run it while nobody rents this PC". It needs QuickPod for Windows 1.3.24 or newer, which PCs install by themselves when no pod is running. The program runs only while you are signed in to Windows. It normally stops when you use the PC, and comes back about twelve minutes after you last used the mouse or keyboard. Guide: https://docs.quickpod.io/hosting/idle-programs-windows

The QuickOS Appliance does not have it.
