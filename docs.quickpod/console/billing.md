# Billing

QuickPod is **prepaid**: you add credit, and pods, volumes and bandwidth draw from it.

## Adding credit

**Settings → Billing**:

* **Card payment** with Stripe.
* **Crypto payment** with Stripe. A 1.5% fee is added at checkout.
* **PayPal payment.** PayPal's fee is deducted: you are credited the amount you pay minus PayPal's fee. New PayPal payers start with a lower limit per top-up.
* **Trial credit:** link a card with Stripe (nothing is charged) to get **$1 of free credit** for your first pod, once per card. Your card is held by Stripe; QuickPod never stores it. Prepaid cards don't qualify, your e-mail address must be verified, and the trial isn't offered in every country.
* **Auto Recharge:** a separate On/Off switch. Set "when credits are below $…" and "top up with $…" (at least $10). When it's off, your card is never charged automatically. Linking a card doesn't switch it on.

You can also top up from inside the Create Pod dialog. A new pod needs enough credit for at least its first 30 minutes.

Credits are non-refundable.

## Bonuses and offers

* **Top-up bonus:** add $50 or more in **one** top-up and extra credit is added on top: **2%** from $50, **3%** from $100, **5%** from $250, **7%** from $500, on the whole amount. It works with every payment method and with Auto Recharge. Bonus credit can't be paid out, and a refunded top-up takes its bonus back.
* **First top-up offer:** accounts that have never paid may be shown an offer when leaving the console: **10% extra credit** on a first top-up of $10 or more, up to $25 of bonus, for 72 hours. It is saved to your account and applied at checkout by itself. If the regular top-up bonus is higher for your amount, you get that one instead.
* **Credit claim links:** when QuickPod e-mails you a personal credit link (`console.quickpod.io/claim…`), open it and sign in with the account the e-mail was sent to. No payment or card is needed. A link works once, for that account only, until its expiry date.
* **Free storage and more pods** come with your trust level. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

## What you pay for

**Prices are shown per hour, but you pay for the exact time you use.** There is no minimum time and nothing is rounded up to a full hour: 10 minutes on a $0.60/hour pod cost $0.10. Charges are taken from your credit every 15 minutes, and when you stop or destroy a pod.

| Item | Price | When |
| --- | --- | --- |
| Running pod | the offer's hourly price (GPU/CPU plus disk) | exact time while it runs |
| Interruptible pod | the host's spot price | only while it runs, not while paused |
| Reservation | 7 or 30 days at the host's discount | up front, at creation |
| Stopped pod | its disk, at the host's storage price | exact time while the pod exists |
| Network volume | $0.05 per GB per month, after the free storage of your trust level | daily, also while not attached |
| Bandwidth | **50 GB free per pod per month**, then **$10 per TB** | on actual use (month in UTC) |

The Create Pod dialog shows the current prices and bandwidth terms before you rent. Each pod card shows its bandwidth use and charge.

## When your balance runs out

1. **Before:** we e-mail you when your credit lasts about 24 hours at your current spend, and again at about 4 hours. With Auto Recharge on you get only the second one. Pods that use up your credit faster than that may give you less notice.
2. **Credit nearly used up:** running pods are **stopped** automatically, and you get an e-mail. Stopped pods keep billing their disk from what credit is left.
3. **Credit at $0:** your stopped pods are **destroyed**, and their disks with them, at the next billing run (every 15 minutes). There is **no further e-mail and no grace period**, and this can't be undone. The same goes for a **paused interruptible pod**: with no credit it is destroyed instead of waiting to resume. A pod inside a prepaid reservation stays until the reservation ends.

The low-credit warnings also appear in your [notifications](notifications.md).

Add credit (or turn on Auto Recharge) if you want to keep a pod, and keep data you can't lose on a [network volume](storage-and-cloud-sync.md).

## Seeing your spend

* **Settings → Billing Usage:** credit balance, spend rate, estimated time left, 7-day average, GPUs/CPUs rented, storage volumes, 30-day history and a daily breakdown.
* **Settings → Invoices:** monthly payments for the last 12 months, and invoices.
* **Pod History** (`/pods-history`): past pods, with CSV download.

## Refer & Earn

Invite friends from [Refer & Earn](https://console.quickpod.io/refer). When a friend's first payment is $20 or more, you each get $5 in credit, and you earn 2.5% of what they spend for 6 months. It's paid out through Stripe, Wise or PayPal. A referral link is remembered for 30 days.

## Questions

Billing problems go to a ticket on the console's [Support](https://console.quickpod.io/support) page, a private ticket on [Discord](https://discord.gg/quickpod) or help@quickpod.io. Never post card details publicly.
