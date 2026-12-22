# Settings

Route: `/settings` (login required). Tabs:

## Account

* **Profile:** name or alias, e-mail, and optional job title, phone, website, location and avatar. Only the e-mail and a name or alias are needed.
* **Discord:** link your Discord account so QuickPod gives you the right role on the [QuickPod Discord](https://discord.gg/quickpod) (**Renter** or **GPU Host**) and syncs your server nickname. The nickname is shown as `[account id] name`, so use a name, never your e-mail address. **Disconnect** removes the link.
* **Change password.**

## Security

* **Two-factor authentication:** an e-mail code or an authenticator app (TOTP). A verified e-mail address is needed first.
* **Passkeys:** sign in without typing your password, or confirm it is you after your password. A hardware key, your phone or your laptop can be a passkey (up to 10). You can require a passkey after your password.
* **Sign-in providers:** Continue with Google, GitHub or Microsoft (personal Microsoft accounts). A provider sign-in with the same e-mail address is linked to your existing account.
* **Login sessions:** see where your account is signed in.

## Billing

Add credit (card or crypto via Stripe, or PayPal), the top-up bonus, the trial credit, **Auto Recharge** and an optional billing address. See [Billing](billing.md).

## Billing Usage

Credit balance, spend rate, estimated time left, 7-day rolling average, GPUs/CPUs rented, storage volumes and reserved storage, a 30-day history and a daily breakdown. The **trust level** card shows your level, your pod quota, your free storage, what the next level needs, and the Discord badge. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

## Invoices

Monthly payments for the last 12 months, and downloadable invoices.

## Keys

* **Secure API Keys:** named keys with scopes and an optional expiry for scripts and integrations. The secret is shown once. See [API Documentation](../api-and-cli/api-documentation.md).
* **Legacy API & SSH Keys:**
  * the older single account API key (with reset),
  * your **SSH public key**, which is added to new pods so you can log in with your own private key. Every pod also has its own key in the Connect dialog.

## Support

The **Support** page ([/support](https://console.quickpod.io/support), in the sidebar) opens a ticket with the QuickPod team and shows the conversation. Replies also arrive by e-mail, and you don't need a Discord account. You can name the machine and pod the ticket is about. A ticket is Open, Answered or Closed; replying reopens it. Never paste passwords, private keys, API tokens or card numbers into a ticket.

## Related pages

* [Secrets & Vars](secrets.md) (`/secrets`)
* [Notifications](notifications.md) (`/notifications`)
* **Audit Logs** (`/audit-logs`): your account's API requests, with CSV export. Useful to check what an API key did.
