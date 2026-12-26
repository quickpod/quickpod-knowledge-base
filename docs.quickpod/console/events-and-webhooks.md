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

`pod_uuid` is present for pod events and `machine_id` for machine events. `data` holds details of the event.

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
