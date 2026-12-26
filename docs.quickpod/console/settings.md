# Settings

Route: `/settings` (login required).

Settings has one section per topic, with the list of sections on the left. Each section has its own address, `/settings?tab=<id>`, so you can link or bookmark it. Addresses of the earlier tabs (`account`, `security`, `billing`, `billing-usage`, `keys`) still open the matching section.

| Group | Section | Address | What it holds |
| --- | --- | --- | --- |
| **Account** | Profile | `/settings?tab=profile` | your picture, name or alias, contact details and Discord link |
| | Password | `/settings?tab=password` | change the password you sign in with |
| **Security** | Two-factor authentication | `/settings?tab=two-factor` | a code or a passkey after your password when you sign in |
| | Passkeys | `/settings?tab=passkeys` | sign in without typing your password, or confirm it is you after your password |
| | Sessions | `/settings?tab=sessions` | recent sign-ins to your account, with IP address and location |
| **Access** | API keys | `/settings?tab=api-keys` | keys for the API, the CLI and automation |
| | SSH keys | `/settings?tab=ssh-keys` | your public key for SSH access to your pods |
| **Billing** | Add credit | `/settings?tab=add-credit` | top up your balance by card, crypto or PayPal |
| | Auto top-up | `/settings?tab=auto-top-up` | charge your linked card automatically when your balance runs low |
| | Balance alerts | `/settings?tab=balance-alerts` | an e-mail when your credit falls below an amount you choose |
| | Budget | `/settings?tab=budget` | cap what the account spends per day and how many pods run at once |
| | Billing address | `/settings?tab=billing-address` | the address printed on your invoices (optional) |
| | Usage | `/settings?tab=usage` | what you are spending now, and your spend by day and product |
| | Invoices | `/settings?tab=invoices` | your payments by month and an invoice for each of them |
| | Limits | `/settings?tab=limits` | your trust level and the pod quota that comes with it |

## Account

### Profile

* **Name or alias**, e-mail, and optional job title, phone, website and location. Only the e-mail and a name or alias are needed; the e-mail address can't be changed here.
* **Profile picture:** click the avatar to upload a photo. PNG, JPG, GIF, WebP or AVIF, up to **5 MB**. If you haven't set a picture, the one from your Google or GitHub sign-in, or from your linked Discord account, is used. A picture you set yourself is never replaced.
* **Discord:** link your Discord account so QuickPod gives you the right role on the [QuickPod Discord](https://discord.gg/quickpod) (**Renter** or **GPU Host**) and syncs your server nickname. The nickname is shown as `[account id] name`, so use a name, never your e-mail address. **Disconnect** removes the link.

### Password

Change the password you sign in with.

## Security

### Two-factor authentication

An e-mail code or an authenticator app (TOTP). A verified e-mail address is needed first.

When you sign in, the six-digit code is sent by itself as soon as its sixth digit is in (typed, pasted or filled in by your phone); you don't need to press the button.

An account without a second sign-in step sees a reminder banner in the console; **Not now** hides it for 30 days.

### Passkeys

Sign in without typing your password, or confirm it is you after your password. A hardware key, your phone or your laptop can be a passkey (up to 10). You can require a passkey after your password.

### Sessions

Recent sign-ins to your account, with IP address and location.

### Sign-in providers

On the sign-in page you can continue with Google, GitHub or Microsoft (personal Microsoft accounts). A provider sign-in with the same e-mail address is linked to your existing account.

## Access

### API keys

* **Secure API keys:** named keys with scopes and an optional expiry for scripts and integrations. The secret is shown once. See [API Documentation](../api-and-cli/api-documentation.md).
* **Legacy API key:** the older single account API key (with reset).

### SSH keys

Your **SSH public key**, which is added to new pods so you can log in with your own private key. Every pod also has its own key in the Connect dialog.

## Billing

### Add credit

Card or crypto via Stripe, or PayPal, with the top-up bonus and the trial credit. Above the form, **Spending now** shows what the account spends per hour right now and the **estimated time left** at that rate. See [Billing](billing.md).

### Auto top-up

Link a card and have it charged automatically when your balance runs low. Off until you switch it on. See [Billing](billing.md).

### Balance alerts

**Low-balance e-mail:** one e-mail each time your credit falls below an amount you choose.

* It is **on for every account at $5** until you change the amount or switch it off.
* The amount can be from $1 to $100,000.
* It is not sent while **Billing** notifications are muted ([Notifications](notifications.md)).
* It is separate from Auto top-up and needs no linked card.
* The warnings before your pods are stopped for lack of credit are sent in any case.

### Budget

An optional limit for the whole account. Off by default. When on, it holds for every pod made or started on the account: from the console, with an API key or by an AI agent.

| Setting | Notes |
| --- | --- |
| Spending cap per day | $1 or more; empty for none. The day starts again at 00:00 UTC |
| Pods running at once | 1 to 500; empty for no maximum |
| When the daily cap is reached | **Do not start new pods** (running pods keep running and keep costing), or **Also stop running pods** (stopped pods keep their disk and its price; reserved pods are not stopped) |

### Billing address

Optional; printed on your invoices.

### Usage

* **Usage:** Credit Balance, Spend Rate, Estimated Time Left, 7 Day Rolling Average, GPUs Rented, CPUs Rented, Storage Volumes and Storage Reserved, then **Compute Spend** and **Storage Spend** per hour and your **Active Pods**.
* **Spend by day and product:** what you were charged per day (UTC) for **Pods**, **Volumes** and **Bandwidth**, with totals, the average per day, a chart and a table. Choose 7 days, 30 days, 90 days, 12 months or a custom range, **By day** or **By month**, and **Download CSV**.

### Invoices

Monthly payments for the last 12 months, and downloadable invoices.

### Limits

Your trust level, your pod quota, what the next level needs, and the Discord badge. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

## Audit Logs

**Audit Logs** (`/audit-logs`, under **Account**) lists changes made on your account and sign-ins. For each entry it shows the time, the method and path that was called, the response, the **IP address** it came from, who made it (**Console** for a signed-in session, or the name of the **API key** or agent key that was used) and the **arguments** of the request (click to open; long arguments are cut at 4 KB). Passwords, keys and tokens are never shown.

Filter by route, status (e.g. `404` or `4xx`), method, IP address, API key and date, search the rows shown, and **Download CSV**. Useful to check what an API key did.

## Support

The **Support** page ([/support](https://console.quickpod.io/support), in the sidebar) opens a ticket with the QuickPod team and shows the conversation. Replies also arrive by e-mail, and you don't need a Discord account. You can name the machine and pod the ticket is about. A ticket is Open, Answered or Closed; replying reopens it. Never paste passwords, private keys, API tokens or card numbers into a ticket.

## Related pages

* [Secrets & Vars](secrets.md) (`/secrets`)
* [Notifications](notifications.md) (`/notifications`)
* [Events & Webhooks](events-and-webhooks.md) (`/events`)
* [Billing](billing.md)
