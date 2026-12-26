# Host Health Checks

How to confirm that a machine you host is healthy, and what to send us when it is not. The commands are for **Ubuntu 24.04 / 26.04** hosts and only read state: none of them changes anything.

Windows hosts see the same state in the QuickPod tray app, and QuickOS Appliances have no shell: for both, use the console checks below.

## In the console first

**Hosting** shows, per machine, whether it is **online** and **listed**. Warnings about a machine arrive as notifications (the bell) and, for the important ones, by e-mail:

| Notice | Meaning |
| --- | --- |
| Machine offline | the machine stopped reporting in |
| Machine unlisted: pod guard not in force | see [Pod guard](#pod-guard) below |
| Idle GPUs still have VRAM allocated | a process outside QuickPod is holding GPU memory; those GPUs can't be rented until it ends |
| Machine Reports banner | a renter reported a problem with the machine |

[Contracts](contracts.md) shows the pods on your machines. A pod with status **exited** is stopped: its disk is kept on your machine and earns the storage rate until the renter starts or deletes it.

## Quick check on the machine

```bash
systemctl is-active docker quickpod quickpod-relay-agent quickpod-guard
```

A healthy machine prints `active` four times.

| Service | What it does |
| --- | --- |
| `docker` | runs the pods |
| `quickpod` | the host software: reports the machine in and starts, stops and bills pods |
| `quickpod-relay-agent` | the outbound connection renters reach their pods through |
| `quickpod-guard` | the pod guard, which protects renters' pods from access by the host |

More detail on one of them:

```bash
systemctl status quickpod --no-pager
```

## GPU

```bash
nvidia-smi
```

Every GPU should be listed, with no errors. On a machine with no pod running, memory use should be close to zero. If an idle GPU shows memory in use, find the process in the lower table of the output and stop it.

## Disk

```bash
df -h /var/lib/docker
```

Pods and their images live here. A nearly full disk makes new pods fail to start.

## Docker

```bash
sudo docker info --format '{{.ServerVersion}} {{.Driver}} {{.Plugins.Authorization}}'
```

The last value should be `[quickpod-guard]`.

## Logs

```bash
tail -n 50 /var/lib/quickpod/quickpod-daemon.log
```

The host software's own log. The install log is `quickpod_host_install.log`, in the directory you ran the installer from.

## Pod guard

The pod guard is part of the host software. If it is not in force, the machine is **unlisted automatically** and **listed again automatically** once the host software reports it as in force. While it is unlisted for this reason, listing it by hand is refused.

```bash
systemctl status quickpod-guard --no-pager
systemctl is-enabled quickpod-guard
sudo ls -la /run/docker/plugins/
```

Healthy: the service is `active (running)` and `enabled`, and the directory holds `quickpod-guard.sock`.

If the machine was unlisted for the guard and these look healthy, or you can't tell what is wrong, send us the output (see below) instead of changing the setup.

## Things to avoid

* **Don't stop or disable `quickpod-guard`**, and don't remove it from `/etc/docker/daemon.json`. While docker is configured to use the guard and the guard is down, docker refuses every request.
* **Don't run `docker exec`, `docker logs`, `docker inspect`, `docker cp` or `docker attach` against renters' containers.** The guard refuses or records them. `docker ps`, `docker info` and `docker stats` are fine.
* **Don't restart docker or reboot while renters have pods on the machine.** Unlist first, or announce it: [Schedule maintenance or takedown](machine-settings.md#schedule-maintenance-or-takedown).
* **Be careful with other software that manages docker** on the same machine (monitoring agents, container managers, other marketplaces' agents). Anything that inspects, cleans up or reconfigures containers can collide with the host software.

## What to send support

Open a ticket on the console's [Support](https://console.quickpod.io/support) page with the machine's number and the output of:

```bash
systemctl is-active docker quickpod quickpod-relay-agent quickpod-guard
systemctl status quickpod-guard --no-pager
sudo ls -la /run/docker/plugins/
nvidia-smi
df -h /var/lib/docker
tail -n 50 /var/lib/quickpod/quickpod-daemon.log
```

Say what changed on the machine recently, if anything: package updates, driver updates, a reboot, new software.

## Related

* [Machine Setup](machine-setup.md)
* [Machine Settings & Pricing](machine-settings.md)
* [Contracts](contracts.md)
