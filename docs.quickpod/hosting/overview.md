# Hosting Overview

Earn by renting out your GPU or CPU machines to QuickPod users. Start at [Become a Host](https://console.quickpod.io/become-host).

**Already have a regular account?** Signed in, the Become a Host page lets you switch it to a host account after you accept the Hosting Agreement. Your e-mail address must be verified. The switch is **permanent**: a host account can't be switched back. A host account is also a full user account: your credit, pods and templates stay, and you can keep renting.

## How it works

1. **Install** the host software on Ubuntu 24.04/26.04 or Windows 11, or install the QuickOS Appliance. See [Machine Setup](machine-setup.md).
2. **Price and list** the machine, and choose optional earning features. See [Machine Settings & Pricing](machine-settings.md).
3. Renters create pods on your offers. You earn per hour, plus storage and bandwidth.
4. **Get paid** through Stripe, PayPal or Wise, minus the platform fee. See [Earnings & Payouts](earnings-and-payouts.md).
5. **Lower your fee** by keeping more units active: the platform fee starts at 25% and falls in steps to 17%. See [Platform Fee & Host Participation Program](platform-fee.md).

## Security model (what hosts should know)

* **Relay only:** renters reach your machine through a QuickPod relay. You don't open or forward any ports.
* **Signed updates:** the host software updates itself every hour and only installs updates signed by QuickPod.
* **Pod guard:** the host software protects renters' pods. Access into a pod from the host is refused or recorded, and a machine whose guard is missing is unlisted automatically until the guard is back.
* **Secure Host:** machines on the QuickOS Appliance are verified hourly and earn the **Secure Host** badge, which renters can filter for. See [Secure Host & QuickOS Appliance](secure-host.md).
* **Verified host:** confirm a mobile number by text message under **Settings → Profile → Host verification**, and all your machines show the **Verified host** badge. It is optional. The number is stored encrypted and never shown to renters; removing it removes the badge.

## Host pages in the console

| Page | Route | What it's for |
| --- | --- | --- |
| Hosting | `/hosting` | machines, prices, listing, advanced settings, add machine, maintenance or takedown notice |
| Contracts | `/contracts` | pods running on your machines and what they earn |
| Earnings | `/earnings` | payout methods, payout history, invoices, daily earnings |
| My Store | `/my-store` | your public storefront: banner, logo, name |
| Occupancy | [/occupancy](https://console.quickpod.io/occupancy) | marketplace-wide supply and occupancy |
| Events & Webhooks | `/events` | rentals starting and ending on your machines, machine state and health, fee and payout changes, also sent to your own endpoint ([Events & Webhooks](../console/events-and-webhooks.md)) |

Hosting, Contracts, Earnings and My Store are in the **Host Dashboard** group of the sidebar. The top bar shows your **Earn Rate**: what your machines earn per hour right now.

## Your responsibilities

* Keep machines online, cool and healthy: reliability affects your ranking, your participation level depends on the units you keep active, and reserved time a machine misses is refunded to the renter.
* Before maintenance or before you remove a machine, announce it with **Schedule maintenance or takedown** ([Machine Settings & Pricing](machine-settings.md#maintenance)), and avoid taking machines offline while pods run.
* Never try to access renters' pods or data.
* Follow the host rules of the [Acceptable Use Policy](../legal/acceptable-use.md). Your machines may also be rented by customers of resellers QuickPod has approved; you earn the same on those rentals.
* Keep host machines separate from your personal or business systems.

See the [Hosting Agreement](hosting-agreement.md) and the [Acceptable Use Policy](../legal/acceptable-use.md).

## Help

Open a ticket on the console's [Support](https://console.quickpod.io/support) page. The host channels on [Discord](https://discord.gg/quickpod) unlock after you link your Discord account in the console (Settings → Profile). You can also e-mail help@quickpod.io.
