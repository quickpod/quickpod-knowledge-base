# Introduction

The QuickPod console at [console.quickpod.io](https://console.quickpod.io) is where you rent compute, manage pods, storage and clusters, and run your host machines.

## Public pages (no login)

[GPU Search](https://console.quickpod.io/), [CPU Search](https://console.quickpod.io/cpu-pod-search), [Templates](https://console.quickpod.io/templates), [Guided Wizard](https://console.quickpod.io/guided-wizard), [GPU Types](https://console.quickpod.io/gpu-types), [Host Stores](https://console.quickpod.io/host-stores), [Occupancy](https://console.quickpod.io/occupancy), [System Status](https://console.quickpod.io/system-status), [Refer & Earn](https://console.quickpod.io/refer), [Become a Host](https://console.quickpod.io/become-host). [Clusters](https://console.quickpod.io/clusters) and [Storage](https://console.quickpod.io/storage) show a product page when you're signed out. See [Public Pages](../public/public-pages.md).

## Sidebar

The sidebar on the left holds every page. **Search**, **Search Console**, **Guided Wizard** and **Templates** are at the top; the rest is in groups that you can close and open. The sidebar itself can be collapsed to icons.

| Group | Items |
| --- | --- |
| (top) | Search, Search Console, Guided Wizard, Templates |
| **Marketplace** | GPU Types, Host Stores, Occupancy, Become Host (not shown to host accounts) |
| **Resources** | Pods, Pod History, Clusters, AI Agents, Storage, File Transfers |
| **Host Dashboard** (host accounts) | Hosting, Contracts, Earnings, My Store |
| **Account** | Settings, Secrets & Vars, Notifications, Events & Webhooks, Audit Logs, Refer & Earn (and Earnings, for accounts with earnings that aren't host accounts) |

At the bottom: **Help & Resources** (API, Documentation, System Status, Quick AI Hub, CLI), **Support**, **Send Feedback** and **Join Discord Community**.

## Top bar

From left to right: the name of the page you are on, the search field, then for signed-in accounts:

* **Earn Rate** (host accounts): what your machines earn per hour right now.
* **Trust level** badge: opens **Settings → Limits**. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).
* **Balance** with a **+**: your credit; a click opens **Settings → Add credit**.
* the light/dark switch, the notification bell and the **account menu**.

The account menu has Settings, Billing, Keys, Refer & Earn, Notifications, Audit Logs, Earnings (accounts with earnings), Support, Docs, the theme and **Logout**.

## Global search (Ctrl+K)

Press **Ctrl+K** (**Cmd+K** on a Mac) or click **Search** to search pods, templates, offers, pages and docs from anywhere. It finds:

* console pages and actions, including each section of Settings
* your pods, clusters, volumes, file transfers, webhooks, agent and API keys, and (hosts) machines and contracts
* templates and template categories, and GPU and CPU offers
* the names of your secrets and variables, never their values
* pages of this documentation

Use the arrow keys to move, **Enter** to open and **Esc** to close.

## Two-factor reminder

An account without a second sign-in step (two-factor authentication or a passkey) sees a banner: "Your account has no second sign-in step." **Switch it on** opens **Settings → Two-factor authentication**; **Not now** hides the banner for 30 days. See [Settings](settings.md).

## Main areas

| Area | What it's for | Docs |
| --- | --- | --- |
| Search Console | find GPU/CPU offers and create pods | [Search & Launch](search-and-launch.md) |
| Guided Wizard | a recommended machine from a few answers | [Search & Launch](search-and-launch.md#guided-wizard) |
| Templates | images, ports and start-up recipes | [Templates](templates.md) |
| Pods | connect, logs, stop/start, reset, copy files, destroy | [Pods](pods.md) |
| Clusters | replicas behind a stable service URL | [Clusters](clusters.md) |
| AI Agents | keys that let an AI agent rent pods within a budget you set | |
| Storage | encrypted network volumes | [Storage](storage-and-cloud-sync.md) |
| File Transfers | copy a folder between a pod and cloud storage or another pod | [File Transfers](file-transfers.md) |
| Secrets & Vars | credentials and default variables for pods | [Secrets](secrets.md) |
| Settings | profile, password, 2FA and passkeys, API and SSH keys, credit, alerts, budget, usage, invoices, limits | [Settings](settings.md), [Billing](billing.md), [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md) |
| Notifications | account events | [Notifications](notifications.md) |
| Events & Webhooks | event history, and events sent to your own endpoint | [Events & Webhooks](events-and-webhooks.md) |
| Audit Logs | changes made on your account and sign-ins | [Settings](settings.md#audit-logs) |
| Support | open a ticket and follow the conversation with the QuickPod team | [Settings](settings.md#support) |
| Hosting | machines, pricing, earnings, contracts, store | [Hosting Overview](../hosting/overview.md) |

For "which operation should I use?", see the [Console Operations FAQ](operations-faq.md).
