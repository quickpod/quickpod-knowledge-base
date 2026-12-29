# Events & Webhooks

Route: `/events` (login required), under **Account → Events & Webhooks**.

The page shows what happened to your pods and machines, and lets you have each event sent to your own HTTPS endpoint.

## Events

The **Events** list shows each event with the pod or machine it concerns and the time. **Show** filters by kind, and **Show older** loads more.

| Event | Kind |
| --- | --- |
| Pod created | `pod.created` |
| Pod running | `pod.running` |
| Pod stop requested | `pod.stop_requested` |
| Pod stopped | `pod.stopped` |
| Pod stopped without being asked to | `pod.stopped_unexpectedly` |
| Pod start requested | `pod.start_requested` |
| Pod deleted | `pod.terminated` |
| Machine of a running pod went offline | `pod.machine_offline` |
| Machine of a pod is back online | `pod.machine_online` |
| Your machine went offline (hosts) | `machine.offline` |
| Your machine is back online (hosts) | `machine.online` |
| File transfer done | `transfer.completed` |
| File transfer failed | `transfer.failed` |
| File transfer stopped | `transfer.cancelled` |

## Events for hosts

A host account also gets events about its machines, the rentals on them and the account itself. A rental on your machine is called a **contract**, as on the [Contracts](../hosting/contracts.md) page.

**Host events never say who rents or what runs.** They carry your own machine, offer and GPUs, the contract number, the resources allocated and the prices. They do not carry the renter, the pod's name or id, the image, command, environment, ports, logs or error texts.

### Rentals

| Event | Kind |
| --- | --- |
| Rental created on your machine | `contract.created` |
| Rental running | `contract.running` |
| Rental stopped (billed at the storage rate from then) | `contract.stopped` |
| Rental ended | `contract.terminated` |
| A rental could not be created, started or stopped on your machine | `contract.failed` |

`data` of `contract.created`, `contract.running`, `contract.stopped` and `contract.terminated`:

```json
{
  "id": 5678,
  "type": "contract.created",
  "created_at": "2026-12-27T10:15:00Z",
  "machine_id": 15625,
  "data": {
    "contract_id": 3507725,
    "offer_id": 74959744,
    "hostname": "my-rig",
    "type": "GPU",
    "state": "created",
    "gpu_uuids": ["GPU-74d09c8a-7c84-4f27-c60f-e197047f3440"],
    "threads": 15,
    "memory_gb": 25,
    "disk_gb": 40,
    "hourly_price": 0.21,
    "storage_price": 0.004
  }
}
```

| Field | Meaning |
| --- | --- |
| `contract_id` | the number of the rental on the Contracts page |
| `offer_id` | your offer that was rented |
| `hostname` | the machine's name |
| `type` | `GPU` or `CPU` |
| `state` | `created`, `running`, `stopped` or `terminated` |
| `gpu_uuids` | the UUIDs of your GPUs given to the rental, as `nvidia-smi` shows them; empty for a CPU rental |
| `threads` | CPU threads allocated |
| `memory_gb` | memory allocated, in GB |
| `disk_gb` | disk size allocated, in GB |
| `hourly_price`, `storage_price` | the rates the Contracts page shows |

`contract.running` is sent once for each start. `contract.failed` carries `contract_id`, `offer_id`, `hostname`, `type` and `stage` (`create`, `start`, `stop`, `restart`, `reset`, `destroy` or `other`): check Docker and the GPU driver on the machine.

### Machines

| Event | Kind | `data` besides `hostname` |
| --- | --- | --- |
| Not heard from for 5 minutes (off the marketplace from then) | `machine.heartbeat_missed` | `last_heartbeat_at` |
| Went offline / back online | `machine.offline`, `machine.online` | |
| Listed / unlisted | `machine.listed`, `machine.unlisted` | |
| Marked **Tested** / lost the Tested mark | `machine.verified`, `machine.unverified` | |
| Number of GPUs changed | `machine.gpus_changed` | `gpus_before`, `gpus_now` |
| Reliability fell below the alert level (80) / is back above it | `machine.reliability_low`, `machine.reliability_recovered` | `reliability`, `threshold` |
| Pod guard not in force / in force again | `machine.pod_guard_missing`, `machine.pod_guard_restored` | |
| Maintenance or takedown announced, started, completed, withdrawn | `machine.takedown_scheduled`, `machine.takedown_in_effect`, `machine.takedown_completed`, `machine.takedown_cancelled` | `takedown_id`, `kind` (`maintenance` or `permanent`), `takedown_at` |
| Got / lost the Secured badge | `machine.secured`, `machine.secured_lost` | |
| A GPU is in use outside QuickPod / free again | `machine.gpu_held_externally`, `machine.gpu_released` | `gpu_uuid` |
| Interruptible rentals paused / taken again | `machine.paused`, `machine.resumed` | `source`, `mode` |
| Disk space running low | `machine.disk_low` | `free_gb`, `threshold_gb` |
| Network speed looks degraded | `machine.network_degraded` | `download_mbps`, `upload_mbps` |
| Listed machine has too few ports | `machine.ports_insufficient` | `ports` |
| Idle GPUs still have memory in use | `machine.gpu_vram_held` | `idle_gpus` |

A machine that stops reporting gives `machine.heartbeat_missed` after 5 minutes and `machine.offline` after about 15. The four health events at the end are sent at most once a day for a machine while the condition lasts.

### Account

| Event | Kind | `data` |
| --- | --- | --- |
| Platform fee changed | `host.fee_changed` | `fee_percent_before`, `fee_percent_now` |
| Platform fee about to change | `host.fee_at_risk` | `fee_percent_now` |
| Payout method changed | `host.payout_method_changed` | `method` |
| Earnings of the day before (UTC) | `host.earnings_daily` | `date`, `earnings` |

If you did not change your payout method yourself, contact support at once.

## Webhooks

A webhook is an address of yours that gets each event as an HTTPS `POST` with a JSON body.

### Add a webhook

1. Under **Add a webhook**, enter the **Endpoint address**. It must start with `https://`, be a public host name on the standard HTTPS port (443), and be at most 500 characters long.
2. Under **Events to send**, keep **All events, also kinds added later**, or untick it and choose the kinds.
3. Press **Add webhook**. The **signing secret** (`whsec_...`) is shown **once**: copy it.

An account can have up to **5 webhooks**. Events from before a webhook was added are not sent to it.

### What your endpoint receives

```json
{
  "id": 1234,
  "type": "pod.stopped",
  "created_at": "2026-12-26T10:15:00Z",
  "pod_uuid": "<pod uuid>",
  "data": {}
}
```

`pod_uuid` is present for pod events and `machine_id` for machine events and for a host's contract events (which never carry a `pod_uuid`). `data` holds details of the event.

Each request carries these headers:

| Header | Value |
| --- | --- |
| `X-QuickPod-Event` | the kind, e.g. `pod.stopped` |
| `X-QuickPod-Delivery` | the number of this delivery |
| `X-QuickPod-Signature` | `t=<time>,v1=<hex>` |

### Check the signature

Check `X-QuickPod-Signature` before you trust a request. `t` is the time in Unix seconds, and `v1` is the HMAC-SHA256, in hex, of `<t>.<body>` with the webhook's signing secret, where `<body>` is the request body exactly as received.

```python
import hashlib, hmac

def is_from_quickpod(secret: str, header: str, body: bytes) -> bool:
    parts = dict(item.split("=", 1) for item in header.split(","))
    signed = parts["t"].encode() + b"." + body
    expected = hmac.new(secret.encode(), signed, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, parts["v1"])
```

### Answers and retries

* Answer with a **2xx status within 10 seconds**. Redirects are not followed.
* Anything else is tried again after 1 minute, 5 minutes, 30 minutes, 2 hours, 6 hours and 12 hours (about a day in all), then given up.
* **The same event can arrive twice.** Use its `id` to drop repeats.
* A webhook with **three days without one successful delivery** is switched off. The page shows since when it is failing and the last error. Fix the endpoint and press **Switch on**.

### Buttons on a webhook

| Button | What it does |
| --- | --- |
| **Send test** | queues one `webhook.test` delivery, also to a webhook that was switched off by failures |
| **Deliveries** | the delivery log: Waiting, Delivered or Failed, the number of attempts, the HTTP status and the time of the next try. Kept for 30 days |
| **Events** | change which kinds are sent |
| **Switch off** / **Switch on** | pause or resume sending |
| **Delete** | removes the webhook and its delivery log |

## Related

* [Notifications](notifications.md): the same kind of news as a feed in the console
* [File Transfers](file-transfers.md)
