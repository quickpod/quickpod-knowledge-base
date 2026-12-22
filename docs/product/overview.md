# QuickPod Overview

QuickPod is a GPU and CPU cloud marketplace. Renters rent GPU and CPU machines from hosts and pay for the exact time they use. Hosts earn by listing their own machines. The console is at https://console.quickpod.io, the docs are at https://docs.quickpod.io, and the public site is https://quickpod.io.

## What renters can do

- Rent GPU or CPU pods on demand, as cheaper interruptible (spot) pods, or reserved for 7 or 30 days at the host's discount.
- Launch from public, community or their own templates. Ports are private by default.
- Keep data on encrypted network volumes that outlive a pod.
- Run clusters of replicas behind a stable service URL.
- Automate with scoped API keys, the API and the CLI.

## What hosts can do

- List machines running Ubuntu 24.04 or 26.04, Windows 11, or the QuickOS Appliance (Secure Host badge).
- Machines connect through a QuickPod relay with outbound connections only. Hosts open no ports.
- Get paid every Monday through Stripe, PayPal or Wise, minus the platform fee (25% for new hosts, down to 17% in the Host Participation Program).

## Billing in one paragraph

QuickPod is prepaid. Prices are shown per hour, but a pod is billed for the exact time it runs, with no minimum. A stopped pod still pays for its disk. When the credit is nearly used up, running pods are stopped; when the credit reaches $0, stopped pods and paused interruptible pods are destroyed with their disks, without a further e-mail. Credits are non-refundable.

## Where to get help

- Discord: https://discord.gg/quickpod (community help and private tickets).
- E-mail: help@quickpod.io.
- The Support page in the console opens a ticket without Discord.

The QuickPod team never asks for a password, 2FA code, API key or card details, and never sends the first direct message on Discord.
