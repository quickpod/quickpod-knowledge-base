# What's New on QuickPod (November 2026 to January 2027)

A summary of recent changes. Each topic has more detail in the docs snapshot under `docs.quickpod/` or in the other pages of this knowledge base.

## Console update of 25 and 26 December 2026

Details are in the docs snapshot: `docs.quickpod/console/search-and-launch.md`, `pods.md`, `templates.md`, `settings.md`, `billing.md`, `file-transfers.md`, `events-and-webhooks.md` and `docs.quickpod/hosting/machine-settings.md`.

- Search: GPU and CPU offers open sorted by Best Value, a score per dollar. Offers are compact bands that open on click, with "Expand all". Identical CPU offers of one machine are one tile with a count.
- The GPU list and the CPU list keep their own filters and their own selected template.
- Template matching: offers below the selected template's minimums are dimmed; "Only offers that fit" hides them.
- File Transfers (Resources > File Transfers, or "Copy files" on a pod): copy a folder between a running pod and S3-compatible cloud storage, or from one pod to another. Nothing is installed in the pod.
- Events & Webhooks (Account > Events & Webhooks): a history of pod and machine events, and signed webhooks to your own HTTPS endpoint.
- Events for hosts (since 26 December 2026): a host account gets events when a rental on its machine is created, starts running, stops or ends (`contract.*`, with the contract number, the GPUs, threads, memory and disk allocated and the prices), about its machines (not heard from for 5 minutes, offline, listed or unlisted, verified, disk space, network, pod guard, maintenance) and about its account (platform fee, payout method, daily earnings). They can be sent to a webhook. Host events never say who rents or what runs. Details: `docs.quickpod/console/events-and-webhooks.md`.
- Low-balance e-mail, on by default; change it under Settings > Balance alerts.
- Settings has one section per topic, each at `/settings?tab=<id>`. "Auto Recharge" is now "Auto top-up"; "GPU Catalog" is now "GPU Types".
- Pods page: spend per hour at the top, all actions on one line, Save as template.
- Global search with Ctrl+K finds pods, templates, offers, pages and docs.
- Community template creators earn 1% credit on what other accounts spend with their template.
- Hosts: machine cards show the machine's own IP address (only the host sees it), a notice when a machine goes offline, and "Schedule maintenance or takedown" to warn renters before a machine goes offline or leaves.

## Renting and pods

- An account that has not paid yet (trial credit only) runs 1 pod at a time, up to $1 per hour. The first payment of any size raises this to 10 pods and $5 per hour.
- Billing is by exact time. Prices are per hour, but there is no minimum and nothing is rounded up to a full hour.
- Interruptible (spot) pods: typically half the on-demand price, paused when someone rents the hardware on demand, billed only while they run.
- Prepaid reservations for 7 or 30 days at the host's discount.
- "Tell me when a GPU is available" on GPU Search sends one e-mail when a matching GPU can be rented.
- Renters can hide a machine for 30 days. It only changes their own view of the search.
- Search labels occupied offers as on-demand or interruptible.
- When an offer was just taken, the Create Pod dialog proposes free offers with the same hardware. Credit can be added inside the Create Pod dialog.
- The disk slider in Create Pod is capped at the free disk of the machine.
- A pod can have a stop limit: a time at which it is stopped by itself. The Pods page shows it as "Stops by itself".
- Stopped pods and paused interruptible pods are destroyed when the credit reaches $0. A last e-mail goes out about an hour before.
- Since 31 December 2026: when a machine has been offline for more than 7 days, the stopped pods on it are deleted, with their disks. The renter gets a console notification per pod. Pods in a prepaid reservation and pods on a machine in announced maintenance are left alone.
- Bandwidth: 50 GB free per pod per month, then $10 per TB.
- Privileged access is no longer available on any machine.

## Templates

- Many new public app templates were added in December 2026, and the existing QuickPod images were rebuilt on Python 3.12 with CUDA PyTorch.
- Jupyter in QuickPod images always asks for a token. The Connect dialog passes it for you.
- The Templates page has a sort control. The default is "Most used".

## Storage

- Encrypted network volumes are available on the Storage page: $0.05 per GB per month, 1 to 500 GB each, up to 5 volumes and 500 GB per account.
- The passphrase never leaves the browser. A lost passphrase means lost data.
- Cloud Sync (S3, Backblaze B2, Dropbox, Google Drive) has been retired. To copy files to or from S3-compatible storage, use File Transfers.

## Credit, rewards and offers

- Top-up bonus: extra credit on one top-up of $50 or more (2%, 3%, 5% or 7%).
- Trust levels (New, Starter, Active, Established, Trusted, Partner) set the pod quota and include free network storage from level Active.
- A Discord badge for the trust level can be claimed from level Active.
- $1 trial credit for linking a card with Stripe, once per card.
- A first top-up offer of 10% extra credit can appear for accounts that have never paid.
- PayPal top-ups are available on the Add Credits card.
- Auto top-up (formerly Auto Recharge) has its own On/Off switch and is off by default.
- Balance warnings by e-mail at about 24 hours and about 4 hours of credit left.

## Account and sign-in

- Sign in with Google, GitHub or Microsoft, and with passkeys.
- A Support page in the console opens tickets without Discord.
- Only an e-mail address and a name or alias are needed. Billing details are optional.

## Hosting

- Host Participation Program: the platform fee starts at 25% and falls in steps to 17% with the units a host keeps active. It started on 7 December 2026.
- Since 1 January 2027: a machine's reliability goes from 80% to 99% after about one week of uptime, and outages in the first 2 days after the machine is registered cost no points. Later outages cost points as before. Scores were raised on that day to match. Details: `docs.quickpod/hosting/machine-settings.md`, Reliability and ranking.
- A regular account can be switched to a host account on the Become a Host page. The switch is permanent, and a host account stays a full user account.
- Windows 11 hosts choose a machine mode: Interruptible or Dedicated (On demand).
- Hosts open no ports: all access goes through the QuickPod relay. Ubuntu 22.04 is no longer supported.
- QuickOS Appliance machines earn the Secure Host badge and show hardware health and a console in the Hosting page.
- Dual machines: a GPU machine can also offer its CPU for CPU pods.
- Per-GPU "Available for rent" switch, availability hours, and a lower price while a machine is unrented.
- A GPU that another (non-QuickPod) container holds is taken off the market by itself until it is free again.
- A machine that stops reporting leaves the search after about 5 minutes and is marked offline after about 15 minutes.
- Payouts are made every Monday for earnings above $20. One payout method is active at a time (Stripe, PayPal or Wise).
