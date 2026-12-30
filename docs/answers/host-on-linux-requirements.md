# What are the requirements to host on Linux or Ubuntu?

- Ubuntu 24.04 or 26.04 LTS, a clean standard install. Ubuntu 22.04 and other distributions are not supported.
- For GPU machines, a working NVIDIA driver (`nvidia-smi` shows the GPU).
- A stable outbound internet connection. No open ports, port forwarding or public IP are needed.
- No local users named `user` or `quickpod`. Unpartitioned disk space for pod storage is best.
- A host account with a verified e-mail address.

Start under Hosting → Add machine: it shows the install command with your host key. A dedicated machine can run the QuickOS Appliance instead.
