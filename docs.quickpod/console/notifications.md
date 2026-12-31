# Notifications

Route: `/notifications` (login required).

An account-level feed of events: pod state changes, billing, storage, clusters, hosting telemetry (for hosts) and system notices.

## What you can do

* read recent notifications and see the unread count
* mark one or all as read
* mute or unmute a category: Billing, Pods, Storage, Clusters, System, **From QuickPod** (messages sent to you by the QuickPod team) and, for host accounts, Hosting telemetry

Notices worth knowing:

* **Machine of your pod offline / back online** (category Pods): when the machine of a running pod goes offline, and once more when it is back. A pod gets at most one "offline" notice an hour.
* **Machine offline** (hosts): when one of your machines goes offline. You also get an e-mail.
* **Your stopped pod was deleted** (category Pods): when a machine has been offline for more than 7 days, your stopped pods on it are deleted ([Pods](pods.md)). One notice per pod, in the console only; it is not sent while Pods is muted.
* **Maintenance or takedown** announced by a host for a machine with pods of yours.
* **Low credit** (category Billing).

Muting a category also stops some e-mails: the **low-balance e-mail** ([Settings](settings.md#balance-alerts)) is not sent while Billing is muted, and the **stale-pod reminder** ([Pods](pods.md)) is not sent while Pods is muted.

Important e-mails (e.g. a host machine going offline, security notices) are still sent by e-mail too. Keep your e-mail address current.

To get events in your own system instead of reading them here, add a webhook: [Events & Webhooks](events-and-webhooks.md).

For live incidents, also check [System Status](https://console.quickpod.io/system-status) and the system-status channel on [Discord](https://discord.gg/quickpod).
