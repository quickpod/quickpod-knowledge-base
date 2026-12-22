# Interruptible Pods & Reservations

Two ways to pay less than the on-demand price. Both depend on the host offering them for that machine.

## Interruptible (spot) pods

When a host offers spot pricing, the Create Pod dialog lets you choose:

* **On demand:** runs until you stop it.
* **Interruptible:** typically **half the on-demand price**. It can be paused when someone rents the hardware on demand, or when the host of an Interruptible-mode Windows PC uses the machine, and **you pay only while it runs**.

When paused, your pod's disk is kept and the pod starts again by itself when the hardware is free.

**Good for:** training with regular checkpoints, batch jobs, rendering, anything that can resume.
**Not for:** live demos, APIs or notebooks that must stay up.

Interruptible pods can't use network volumes or reservations, and aren't available for VMs. Machines marked **Interruptible only** offer no on-demand choice.

## Reservations (7 or 30 days)

On machines that accept reservations, choose **Reserve 7 days** or **Reserve 30 days** under Billing in the Create Pod dialog. The discount is set by the host (typically 10% for 7 days, 20% for 30 days).

* The full amount is **taken from your credit when the pod is created**. It covers the pod and its disk for the whole period. Bandwidth is billed as usual.
* The hardware stays yours for the whole period, also while the pod is stopped. You can stop, start or reset the pod on the same hardware at any time.
* **Destroying the pod early gives no refund.**
* **If the machine fails,** the time it couldn't deliver is refunded to your credit automatically. Offline time is refunded, and if the machine is offline for 24 hours the reservation ends and the rest is refunded.
* After the period, the pod continues at the normal hourly price unless you renew.

Reservations aren't available for VMs or interruptible pods.

## Prices that drop by themselves

Hosts can lower the price of idle machines automatically. If an offer is a little above your budget, check again later. The price you rent at stays the same for your pod.
