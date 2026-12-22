# Common Questions

## How am I billed?

Prices are per hour, but you pay for the exact time a pod runs. There is no minimum. Charges are taken from the credit every 15 minutes and when a pod is stopped or destroyed.

## Does a stopped pod cost money?

Yes. A stopped pod keeps its disk on the host and pays the host's storage price. Destroy pods you no longer need.

## What happens when my credit runs out?

Running pods are stopped when the credit is nearly used up. When the credit reaches $0, stopped pods and paused interruptible pods are destroyed with their disks. There is no grace period and no further e-mail. A pod inside a prepaid reservation stays until the reservation ends.

## Why can't I create another pod?

Either the credit does not cover the first 30 minutes of the pod, or the account is at its pod quota. The quota comes from the trust level (New: 3 pods and $1 per hour in total) and rises by itself as you pay and use the platform.

## The GPU I want is not available. What can I do?

Press "Tell me when a GPU is available" on GPU Search. You get one e-mail when a matching offer can be rented. The GPU is not held for you.

## What is an interruptible pod?

A cheaper pod, typically half the on-demand price. It is paused when someone rents the hardware on demand and resumes by itself. You pay only while it runs. It cannot use network volumes or reservations.

## How do I keep my data?

Use an encrypted network volume from the Storage page and attach it when the pod is created or reset. Only you know the passphrase; if it is lost, the data is lost.

## My pod does not start or the app does not answer. Where do I look?

Open Logs on the pod card first. Then check that the template publishes the port: a port is reachable only when the template's Docker options contain a publish flag such as `-p 8000:8000`.

## SSH says "Connection closed". Why?

The address you connect from is not allowed for that pod. Use the Connect dialog to allow your current address, or use the web terminal.

## Can I get privileged containers?

No. Privileged access is not available on any machine.

## How do I become a host?

Open Become a Host in the console. A regular account can be switched to a host account there; the switch is permanent and the account stays a full user account.

## When are hosts paid, and what is the fee?

Every Monday, for earnings above $20, through Stripe, PayPal or Wise. The platform fee is 25% for new hosts and falls in steps to 17% in the Host Participation Program.

## Can the assistant see my account?

No. The assistant does not read balances, invoices, pods or personal data, and never handles passwords, API keys or tokens. It explains where to find things in the console.
