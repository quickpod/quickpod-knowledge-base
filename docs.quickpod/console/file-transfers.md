# File Transfers

Route: `/transfers` (login required), under **Resources → File Transfers**.

Copy a folder between a running pod and your cloud storage, or from one of your pods to another, without your own computer in between.

* **Nothing is installed in the pod.** The copy goes over the pod's existing SSH (SFTP) access.
* **Nothing is deleted** on either side. Files that are already at the destination and unchanged are skipped.
* **No file is kept by QuickPod.** The files pass through QuickPod's transfer service on their way and are not stored there.

For data that should live on QuickPod and outlast a pod, use a [network volume](storage-and-cloud-sync.md).

## Kinds of copy

| Kind | Use it to |
| --- | --- |
| **Cloud storage to pod** | bring a dataset or a model into a pod |
| **Pod to cloud storage** | save results or checkpoints before you delete a pod |
| **Pod to pod** | move your work to another pod of yours |

You can also start from a pod: **Copy files** on the pod's card on the [Pods](pods.md) page opens this page with the pod filled in.

## Start a copy

1. Choose the kind.
2. Choose the **Pod** (only running pods are listed) and the **Folder in the pod**, for example `/workspace`. The path must start with `/`, and it must be a folder, not the whole pod (`/`).
3. For cloud storage, fill in:

   | Field | Notes |
   | --- | --- |
   | **Bucket** | lower-case letters, digits, dots and dashes |
   | **Folder in the bucket** | optional |
   | **Endpoint** | leave empty for Amazon S3; otherwise an `https://` address such as `https://<account>.r2.cloudflarestorage.com` |
   | **Region** | optional, for example `us-east-1` or `auto` |
   | **Access key ID** and **Secret access key** | the keys of your storage |

   For a pod to pod copy, choose **Copy to pod** and the **Folder in that pod** instead.
4. Press **Start copy**.

Cloud storage must be **S3-compatible**: Amazon S3, Cloudflare R2, Backblaze B2, Wasabi, MinIO and others.

## Your storage keys

* Use a key that is limited to the one bucket.
* The keys are kept encrypted for this copy only and removed when it ends.
* They are never sent to the pod or to the machine.

## Limits

| Limit | Value |
| --- | --- |
| Size of one copy | 500 GB |
| Time of one copy | 24 hours |
| Copies waiting or running at once | 3 per account, and one per pod |

A copy that reaches a limit can be started again: it continues, because files already copied are skipped.

* Data moved in and out of a pod counts as that pod's traffic (see [Billing](billing.md)).
* Links inside a folder are not followed.

## Requirements

* The pod must be **running**. A pod to pod copy needs both pods running, and both must be yours.
* The pod must have SSH access. Standard pods do; see [Connect to your pod](../guides/setup-ssh-server-on-pod.md).
* While a copy runs, the address of QuickPod's transfer service shows on the pod's allowed list in the Connect dialog. It is taken off when the copy ends.

## Your copies

The list shows each copy with its source and destination, the amount and number of files copied, the speed while it runs, and a status:

| Status | Meaning |
| --- | --- |
| **Waiting** | not started yet |
| **Copying** | running, with a progress bar; **Stop** ends it |
| **Done** | finished |
| **Failed** | ended with an error; the reason is shown |
| **Stopped** | you stopped it |

A finished copy also appears in [Events & Webhooks](events-and-webhooks.md) (`transfer.completed`, `transfer.failed`, `transfer.cancelled`).
