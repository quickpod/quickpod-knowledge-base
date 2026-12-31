# Billing

QuickPod is **prepaid**: you add credit, and pods, volumes and bandwidth draw from it.

## Adding credit

**Settings → Add credit** (`/settings?tab=add-credit`; the balance in the top bar opens it):

* **Card payment** with Stripe.
* **Crypto payment** with Stripe. A 1.5% fee is added at checkout.
* **PayPal payment.** PayPal's fee is deducted: you are credited the amount you pay minus PayPal's fee. New PayPal payers start with a lower limit per top-up.
* **Trial credit:** link a card with Stripe (nothing is charged) to get **$1 of free credit** for your first pod, once per card. Your card is held by Stripe; QuickPod never stores it. Prepaid cards don't qualify, your e-mail address must be verified, and the trial isn't offered in every country.
* **Auto top-up** (**Settings → Auto top-up**): a separate On/Off switch. Set "when credits are below $…" and "top up with $…" (at least $10). When it's off, your card is never charged automatically. Linking a card doesn't switch it on.

You can also top up from inside the Create Pod dialog. A new pod needs enough credit for at least its first 30 minutes.

Credits are non-refundable.

## Bonuses and offers

* **Top-up bonus:** add $50 or more in **one** top-up and extra credit is added on top: **2%** from $50, **3%** from $100, **5%** from $250, **7%** from $500, on the whole amount. It works with every payment method and with Auto top-up. Bonus credit can't be paid out, and a refunded top-up takes its bonus back.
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

1. **Before:** we e-mail you when your credit lasts about 24 hours at your current spend, and again at about 4 hours. With Auto top-up on you get only the second one. Pods that use up your credit faster than that may give you less notice.
2. **Credit nearly used up:** running pods are **stopped** automatically, and you get an e-mail. Stopped pods keep billing their disk from what credit is left.
3. **Credit at $0:** your stopped pods are **destroyed**, and their disks with them, at the next billing run (every 15 minutes). You get **one last e-mail about an hour before**; without new credit by then, the pods are gone and this can't be undone. The same goes for a **paused interruptible pod**: with no credit it is destroyed instead of waiting to resume. A pod inside a prepaid reservation stays until the reservation ends.

The low-credit warnings also appear in your [notifications](notifications.md). You can also get a **low-balance e-mail** at an amount of your own, see [Low-balance e-mail](#low-balance-e-mail) below.

Add credit (or turn on Auto top-up) if you want to keep a pod, and keep data you can't lose on a [network volume](storage-and-cloud-sync.md).

## Low-balance e-mail

**Settings → Balance alerts** (`/settings?tab=balance-alerts`): one e-mail each time your credit falls below an amount you choose.

* On for every account at **$5** until you change the amount (from $1 to $100,000) or switch it off.
* One e-mail for each fall below the amount; the next one comes only after your credit was back at or above it.
* Not sent while **Billing** notifications are muted ([Notifications](notifications.md)).
* It has nothing to do with Auto top-up and needs no linked card. The warnings before your pods are stopped for lack of credit (above) are sent in any case.

## Budget

**Settings → Budget** (`/settings?tab=budget`) can cap what the account spends per day ($1 or more) and how many pods run at once (1 to 500). At the daily cap you choose between not starting new pods and also stopping running pods. It is off by default and holds for the console, API keys and AI agents alike. See [Settings](settings.md#budget).

## Seeing your spend

* **Pods page:** **Running** and **Storage** at the top show what your pods cost per hour right now ([Pods](pods.md)).
* **Settings → Add credit:** **Spending now** shows the hourly rate of your running pods, the disks of stopped pods and your network volumes, and the **estimated time left** at that rate. Bandwidth charges are not counted.
* **Settings → Usage** (`/settings?tab=usage`): credit balance, spend rate, estimated time left, 7-day average, GPUs/CPUs rented and storage volumes. Below it, **Spend by day and product** shows what you were charged per day (UTC) for pods, volumes and bandwidth, for 7, 30 or 90 days, 12 months or a custom range, by day or by month, with a chart, a table and **Download CSV**.
* **Settings → Invoices:** monthly payments for the last 12 months, and invoices.
* **Pod History** (`/pods-history`): past pods, with CSV download.

## Refer & Earn

Invite friends from [Refer & Earn](https://console.quickpod.io/refer):

* When a friend's first payment is $20 or more, you each get **$5 in credit**.
* On top of that you earn **2.5%** of everything the friend spends in the **6 months after they sign up** (the 6 months count from the sign-up day, not from the first payment).
* Referral earnings are paid out as cash through Stripe, Wise or PayPal, every Monday when your balance is above $20. Your account fee (25% for new accounts) is taken off at payout, also from referral earnings: with a 25% fee you receive about 1.9% of what the friend spends, with a 20% fee 2%. The page shows pending and paid amounts and your recent referrals.
* A referral link is remembered for 30 days.

**Community templates:** share a template of yours with the community and you earn **1% of what other accounts spend** on pods launched from it, paid as credit once a day, for as long as it stays a community template. Your own pods do not count. See [Templates](templates.md#earn-from-community-templates).

## Questions

Billing problems go to a ticket on the console's [Support](https://console.quickpod.io/support) page, a private ticket on [Discord](https://discord.gg/quickpod) or help@quickpod.io. Never post card details publicly.
