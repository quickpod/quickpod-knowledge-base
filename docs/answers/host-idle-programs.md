# Can I run my own program or miner on my GPUs while nobody rents them?

Yes, on Ubuntu hosts, with Idle Programs. You name a program in `/etc/quickpod/idle-programs.json` on the machine. QuickPod starts it on free GPUs, stops it on a GPU before a renter's pod starts there, and starts it again about two minutes after the rental. The machine stays listed meanwhile. It is off until you set it up, and can be switched off and on per GPU with the "Idle programs" button on the machine card. QuickPod cannot see or change the command.

Windows hosts and the QuickOS Appliance do not have it. Guide: https://docs.quickpod.io/hosting/idle-programs
