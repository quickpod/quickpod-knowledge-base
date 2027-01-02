# Idle Programs (Ubuntu hosts)

Run your own program on your GPUs while nobody rents them. The QuickPod agent starts it on free GPUs, stops it before a renter's pod starts, and starts it again after the rental.

The program can be anything you want to run on your own machine, such as a render job, an AI model or a miner. For mining, see the [Acceptable Use Policy](../legal/acceptable-use.md#6-cryptocurrency-mining): the ban is for renters, and hosts may mine on their own machines while the GPUs are not rented, as long as it does not affect rentals.

This page is for **Ubuntu hosts**. For Windows, see [Idle Programs on Windows](idle-programs-windows.md). The QuickOS Appliance doesn't have it. It is off until you set it up.

## Set it up

1. Make sure the program is installed on the machine and runs as a normal Linux user (not root).
2. Create the folder and the file. Both must belong to root:

```bash
sudo mkdir -p /etc/quickpod
```

```bash
sudo nano /etc/quickpod/idle-programs.json
```

3. Describe the program:

```json
{
  "version": 1,
  "programs": [
    {
      "gpus": "all",
      "user": "myuser",
      "command": ["/opt/myprogram/run", "--gpu", "{gpu}"]
    }
  ]
}
```

4. Check the file:

```bash
sudo /var/lib/quickpod/current/quickpod.bin idle-programs
```

The machine reads the file again every few seconds, so there is nothing to restart. Delete the file to stop using idle programs.

## Settings

| Setting | Meaning |
| --- | --- |
| `gpus` | `"all"`, or a list of GPU numbers as `nvidia-smi` shows them, such as `[0, 2]` |
| `user` | the Linux user the program runs as |
| `command` | the full path of the program, then its arguments. No shell reads it. `{gpu}` becomes the GPU's number, `{gpu_uuid}` its UUID |
| `workdir` | optional: the folder the program starts in |
| `restart_after_seconds` | optional, next to `version`: how long a GPU must be free before the program starts. Default 120, from 10 to 86400 |
| `pause_on` | optional, next to `version`: `"gpu"` (default) stops the program only on the rented GPU, `"machine"` stops it on all GPUs while any pod runs on the machine |

The program is started once per GPU and can use only that GPU. You can list several programs, each for its own GPUs.

## What happens when a renter comes

* The program on the rented GPU is stopped first, then the pod starts. A program that doesn't stop by itself is ended after a few seconds.
* Your program keeps running on GPUs that aren't rented.
* After the rental the GPU must be free for the time in `restart_after_seconds`. Then the program starts again.
* Your machine stays on the market while the program runs. The GPU memory the program uses doesn't hide the GPU, as long as the agent started the program.

A program that ends by itself is started again, each time after a longer wait.

## See it and switch it off in the console

The machine card has an **Idle programs** button. Its window shows every GPU: running, paused for a pod, waiting, failed or off. You can switch the program off and on for each GPU.

The program itself can only be changed on the machine. QuickPod never sees the command and can't send one.

## If it doesn't start

* **Nothing happens:** run the check command above. It names the mistake in the file.
* **"must belong to root":** run `sudo chown root:root /etc/quickpod /etc/quickpod/idle-programs.json` and `sudo chmod go-w /etc/quickpod /etc/quickpod/idle-programs.json`.
* **Failed:** the program used another GPU than its own, or didn't leave the GPU when a pod started. The window says which. Correct it and change the file, then it gets a new chance.
* **Read the program's output:** `journalctl -u "quickpod-idle-*" -n 50`
