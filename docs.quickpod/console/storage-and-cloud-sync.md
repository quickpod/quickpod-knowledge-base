# Storage (Network Volumes)

Route: [console.quickpod.io/storage](https://console.quickpod.io/storage) (a product page when signed out).

QuickPod has two kinds of storage:

| | Pod disk | Network volume |
| --- | --- | --- |
| Where | on the host machine | on QuickPod's storage service |
| Lifetime | until the pod is destroyed | until you delete it |
| Price | the host's storage price, also while the pod is stopped | $0.05 per GB per month, free up to 10–100 GB from trust level Active |
| Encryption | QuickOS Appliance machines: encrypted to the machine | always, with your passphrase |

> To copy a folder between a pod and S3-compatible cloud storage (Amazon S3, Cloudflare R2, Backblaze B2, Wasabi, MinIO ...) or from one pod to another, use [File Transfers](file-transfers.md). The earlier Cloud Sync (with Dropbox and Google Drive) has been retired; for other destinations use your own tools (`rclone`, `rsync`) inside the pod.

## Network volumes

Use a volume for data that should outlive a pod: datasets, checkpoints, models.

### Create

**Storage → Create volume**:

* **Name:** 1–63 characters (letters, digits, `.`, `_`, `-`), starting with a letter or digit.
* **Size:** 1–500 GB.
* **Passphrase:** at least 12 characters, entered twice. Tick "I have stored my passphrase".

The encryption key is made **in your browser** from your passphrase. QuickPod never sees it. **If you lose the passphrase, the data is lost.** Nobody, including QuickPod support, can recover it. Keep it in a password manager.

Limits: up to **5 volumes and 500 GB in total** per account, and at least **$5 of credit** to create one.

### Attach

Attach a volume when you **create** (or reset) a pod: choose it under **Network volume**, enter its passphrase and a mount path (default **`/workspace/volume`**; system folders aren't allowed).

* A volume is attached to **one pod at a time**.
* Every **start** of the pod asks for the passphrase again.
* Only machines that support network volumes can attach one. Other offers show "This machine cannot attach a network volume". Volumes aren't available for VMs or interruptible pods.
* The host of a normal machine could technically read a volume while it is attached there. On a **Secure Host** (QuickOS Appliance), the host can't.

### Billing

Volumes cost **$0.05 per GB per month**, charged daily from your credit, **also while not attached**.

**Free storage:** from trust level **Active**, your volumes are free up to 10 GB (Active), 25 GB (Established), 50 GB (Trusted) or 100 GB (Partner). The free storage is taken off your oldest volumes first, and only storage beyond it is billed. The Storage page shows how much is still free. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

### Delete

A volume attached to a pod can't be deleted: stop or destroy that pod first. After deletion, support can restore a volume for 7 days.

## Tips

* Checkpoint training to the volume. Then a destroyed or interrupted pod costs minutes, not days.
* Don't keep a stopped pod around only for its disk. Copy the data to a volume or to your cloud storage ([File Transfers](file-transfers.md)) and destroy the pod.
