# Console Operations FAQ

Short answers to "which operation should I use?". Each answer links to the page with the details.

## Search and launch

**GPU or CPU search?** GPU Search when you need CUDA or VRAM, CPU Search for CPU-only work. Each list keeps its own filters and its own selected template. → [Search & Launch](search-and-launch.md)

**What is Best Value?** The default sort: a score per dollar that counts speed, memory, hardware generation, disk, network and reliability against the hourly price. → [Best Value](search-and-launch.md#best-value)

**Why are some offers dimmed?** They are below the minimum requirements of your selected template. You can still create on them, or tick **Only offers that fit**. → [Template matching](search-and-launch.md#template-matching)

**What do I set when creating a pod?** Name, template, disk size, billing (pay as you go or a 7/30-day reservation), on demand or interruptible, a key or token when the template asks for one, optionally a network volume and secrets.

**On demand, interruptible or reserved?** On demand for anything that must stay up. Interruptible (about half price) for work that can pause and resume. Reserved (7 or 30 days, discounted, paid up front) when you'll use the same GPU for a long time. → [Interruptible Pods & Reservations](interruptible-and-reservations.md)

**Pick a template first?** Yes. It decides the image, ports and start-up. → [Templates](templates.md)

**"That one was just taken"?** Pick one of the up to 5 matching offers shown.

## Pods

**Stop or destroy?** Stop to continue later: the disk is still billed, and the machine can be taken while stopped. Destroy when finished: the pod and its disk are removed. → [Pods](pods.md)

**Restart or reset?** Restart recycles the running container. Reset recreates the pod on the same machine (a new template or disk size is possible; disk content is replaced).

**Why am I billed for a stopped pod?** Its disk still exists on the host.

**My pod stopped by itself.** One of: your balance hit zero; the pod reached its **stop limit** (shown on the pod card as "Stops by itself"); or it's an interruptible pod that was paused because the hardware was rented on demand or its host is using the machine (not billed while paused, resumes by itself).

**"Your account has reached its pod quota."** Your trust level sets how many pods you can run at the same time and up to which total price per hour. Stop or destroy a running pod, or see [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

## Connecting

**How do I open a web app?** Connect → **Open** next to the port. The signed HTTPS link works only for you. → [Connect to your pod](../guides/setup-ssh-server-on-pod.md)

**How do I share a web app?** Tick **Public** on that port, only if the app has its own login.

**SSH says `Connection closed by remote host`.** Your address isn't allowed (`kex_exchange_identification: Connection closed by remote host`). Press **Allow my address** in Connect; your address may have changed. When you reach the console over IPv6, the dialog also allows your IPv4 address, which is the one `ssh` needs. If it still fails, a VPN or a second connection gives `ssh` a different address: allow the address `ssh` uses, or use the web terminal, which works from any address. Scripts can allow the current address first with an API key (`pods:write` scope). → [Address not allowed](../guides/setup-ssh-server-on-pod.md#address-not-allowed)

**SSH says permission denied.** Use the pod's private key (`chmod 600`) and the user shown in the dialog. Passwords aren't accepted.

## Storage

**Pod disk or network volume?** Pod disk for temporary data. Network volume for data that must outlive the pod. → [Storage](storage-and-cloud-sync.md)

**How do I copy data between a pod and S3, R2 or another pod?** **Copy files** on the pod, or **Resources → File Transfers**. Nothing is installed in the pod. → [File Transfers](file-transfers.md)

**I forgot my volume passphrase.** The data can't be recovered.

**Can two pods use one volume?** No, one pod at a time.

## Templates and secrets

**Clone or create?** Clone when an existing template is close, create for your own image.

**Where do API tokens go?** Never in template text. Leave the variable empty in the template and type the key in the Create Pod dialog, or keep it in [Secrets](secrets.md) and attach it at launch.

**Can I make a template from a running pod?** Yes: **Save as template** on the pod. → [Templates](templates.md#save-as-template)

## Clusters

**Cluster or single pod?** A cluster when you need several replicas behind one stable URL, rolling redeploys or autoscaling. → [Clusters](clusters.md)

## Account and billing

**How do I pay?** Card or crypto via Stripe, or PayPal, under Settings → Add credit. One top-up of $50 or more gets a bonus. → [Billing](billing.md)

**Am I billed for full hours?** No. Prices are per hour, but you pay for the exact time, with no minimum. → [Billing](billing.md)

**What happens at zero balance?** We e-mail you before your credit runs out. At zero, running pods stop. Stopped pods and paused interruptible pods are **destroyed, with their disks, when your credit reaches $0**. You get a last e-mail about an hour before; add credit within that hour to keep them. → [Billing](billing.md)

**API access for scripts?** Create a scoped key under Settings → API keys, and revoke it when it's no longer needed. → [API Documentation](../api-and-cli/api-documentation.md)

**Can my own system be told when a pod stops?** Yes: add a webhook under **Account → Events & Webhooks**. → [Events & Webhooks](events-and-webhooks.md)

**How do I get help?** Open a ticket on the [Support](https://console.quickpod.io/support) page; replies also arrive by e-mail.

**How do I protect my account?** Turn on 2FA or add a passkey (Settings → Two-factor authentication, Settings → Passkeys), use secrets for credentials, keep ports private, and never share keys. The QuickPod team never asks for passwords, codes or keys.
