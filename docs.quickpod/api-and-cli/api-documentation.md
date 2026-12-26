# API Documentation

QuickPod has two HTTP APIs, both at `https://api.quickpod.org`:

| API | Prefix | Used for | Swagger |
| --- | --- | --- | --- |
| Read API | none (e.g. `/rentable`, `/rentable_cpu`, `/public_templates`) | public offers, templates, GPU catalog, host stores | [api.quickpod.org/swagger](https://api.quickpod.org/swagger/index.html) |
| Update API | `/update/...` | creating and managing pods, storage, account, machines, clusters | [api.quickpod.org/update/swagger](https://api.quickpod.org/update/swagger/index.html) |

The public read routes back the console's public pages ([GPU Search](https://console.quickpod.io/), [CPU Search](https://console.quickpod.io/cpu-pod-search), [Templates](https://console.quickpod.io/templates), [GPU Types](https://console.quickpod.io/gpu-types), [Host Stores](https://console.quickpod.io/host-stores)) and need no login.

## Authentication

There are two ways to authenticate update calls:

* **Secure API key** (recommended for scripts, CI and integrations): send it as `X-API-Key: <key>` or `Authorization: ApiKey <key>`. Keys look like `qpk_<prefix>.<secret>`.
* **Session token** (what the console uses after you sign in): `Authorization: Bearer <token>`.

### Secure API keys

Create keys in the console under **Settings → API keys → Secure API keys** (`/settings?tab=api-keys`). Each key has a name, a set of scopes and an optional expiry date.

* The secret is shown **once**. Copy it straight into your password manager or secret store.
* The list shows active, expired and revoked keys and when each was last used.
* Revoke a key as soon as it is no longer needed or may have leaked, then create a new one.

Available scopes:

| Scope | Allows |
| --- | --- |
| `*` | everything the key's account can do through key-enabled routes |
| `profile:read` | read profile |
| `pods:read`, `pods:write` | list pods and logs; create, start, stop, restart, destroy, rename pods; pod port access |
| `storage:read`, `storage:write` | network volumes |
| `account:read` | balance and account data |
| `templates:read` | your templates |
| `contracts:read` | host contracts |
| `machines:read`, `machines:write` | host machines and listings |
| `host-store:write` | host storefront |

Give each key only the scopes it needs.

**Which routes accept API keys:** pods, storage, account, machines, host store and reservations (`/update/api/...` and the pod routes such as `/update/createpod`). Clusters, cluster services, notifications and secrets currently need a session token.

The **Legacy API key** card under Settings → API keys still shows the older single account API key (with reset). Prefer secure API keys for anything new.

## Main pod operations

| Operation | Route (Update API) |
| --- | --- |
| Create a GPU pod / job / VM | `/update/createpod`, `/update/createjob`, `/update/createvm` (CPU variants end in `_cpu`); pods and jobs can be created [from an image](#create-a-pod-from-an-image-no-template) |
| Start, stop, restart, destroy | `/update/startpod`, `/update/stoppod`, `/update/restartpod`, `/update/destroypod` |
| Logs, rename | `/update/podlogs`, `/update/renamepod` |
| Port access | `/update/pod_ports`, `/update/pod_ports/allow`, `/update/pod_ports/revoke`, `/update/pod_ports/public`, `/update/pod_ports/link` |

See the Swagger pages for parameters and responses.

**Stop limit:** the create routes take `stop_after_minutes` (10 minutes to 30 days) or `max_spend_usd`, and `/update/pod_stop_limit` (`pods:write`) sets, changes or clears the limit of a running pod. The pod is stopped by itself when the limit is reached (checked every five minutes). The limit covers the running price of one run, not storage or bandwidth, and can't be combined with `reserve_days`.

## Create a pod from an image (no template)

Scripts, tools and AI agents can start a pod in one call, the way other GPU clouds' create calls work: send the image, the ports and the environment in the request. No template has to exist first.

```bash
curl -X POST https://api.quickpod.org/update/api/createpod \
  -H "X-API-Key: $QUICKPOD_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "offers_id": 123,
    "disk_size": "100",
    "image": "ghcr.io/owner/image:tag",
    "ports": ["8675/http"],
    "env": { "HF_TOKEN": "hf_...", "MODE": "fast" }
  }'
```

The key needs the `pods:write` scope. `offers_id` is the `id` of an offer from `/rentable` (GPU) or `/rentable_cpu` (CPU); `disk_size` is in GB.

| Field | Meaning |
| --- | --- |
| `image` | A public container image, written as for `docker pull` (`owner/image:tag`, `ghcr.io/owner/image:tag`, or with an `@sha256:` digest). The pod runs it with the image's own entrypoint. Send `image` **or** `template_uuid`, not both. |
| `ports` | A list of container ports to publish: `8675`, `"8675/http"`, `"8675/tcp"`, `"8675/udp"` or `"8080:8080"`. (UDP ports aren't reachable from outside yet.) Each gets a public port from the pod's port range; inside the pod, `QUICKPOD_PORT_<port>` holds that public port. Ports are private by default, see **Port access** below. |
| `env` | Environment variables as a JSON object of name: value. Values may be text, numbers or booleans and arrive in the pod exactly as sent, including spaces, quotes, `$`, backslashes and URLs. A value cannot contain a line break. Values are not written to request logs. |

The response contains `pod_uuid`, `public_ipaddress`, the pod's port range (`open_port_start`, `open_port_end`) and `template_uuid`.

Where it works:

* `createpod`, `createpod_cpu`, `createjob` and `createjob_cpu` (under `/update/api/...` with an API key, or `/update/...` with a session token).
* Public images only. For an image in a private registry, create a template with the registry login and send its `template_uuid`.
* Containers only. VM routes take a VM template and refuse `image`, `ports` and `env`. Clusters take a template.

`ports` and `env` also work together with `template_uuid`: they are added to the template's options, and a variable set in both `docker_options` and `env` takes the `env` value.

Requests with `template_uuid` and `docker_options` keep working exactly as before. In `docker_options`, write ports as `-p 8080:8080` and variables as `-e NAME=value`; values there cannot contain quotes, `$`, backticks or backslashes, so use `env` for those.

A request that cannot be accepted answers HTTP 400 with an `error` text that says which field is wrong (for example an image that is not a valid reference, a port that is not a number, or both `image` and `template_uuid`).

**Port access** works as in the console: ports are private by default.

| Route | What it does |
| --- | --- |
| `GET /update/pod_ports?pod_uuid=` | the pod's ports (public port number and the container port behind it), the allowed addresses, and an `ssh` object with the command to connect |
| `POST /update/pod_ports/allow` | `{pod_uuid, address?, hours?, note?}`: lets one public address reach the pod's direct ports (SSH, SFTP, raw TCP). No address: the one the request comes from. 24 hours by default |
| `POST /update/pod_ports/revoke` | `{pod_uuid, address}`: removes one address, or `"all"` |
| `POST /update/pod_ports/public` | `{pod_uuid, port, public}`: opens a port to everyone or closes it again. `port` is the pod's **public** port number |
| `POST /update/pod_ports/link` | `{pod_uuid, port}`: a signed HTTPS link, valid for one minute. `port` is the port **inside the pod** |

The same routes exist under `/update/api/...` for API keys (`pods:read` for the status, `pods:write` for the rest). See [Connect to your pod](../guides/setup-ssh-server-on-pod.md).

**Pods with a network volume.** Creating a pod with a volume takes `volume_id`, `volume_key` and `volume_mount_path` in the create body; starting such a pod again takes `POST /update/startpod` (or `startpod_cpu`) with `{pod_uuid, volume_key}`, never the key in a URL. `volume_key` is the volume's key opened with your passphrase; the [CLI](cli.md) does this for you.

## Events and webhooks

Pod, machine and file-transfer events can be sent to your own HTTPS endpoint as signed `POST` requests (header `X-QuickPod-Signature`). Webhooks are managed in the console under **Account → Events & Webhooks**. See [Events & Webhooks](../console/events-and-webhooks.md).

## Audit log

**Audit Logs** in the console lists the changes made with each API key: time, method and path, response, IP address, the key's name and the arguments. See [Settings](../console/settings.md#audit-logs).

## Rate limits

Sign-in, sign-up, password reset and contact routes are rate limited per IP address and per e-mail address. Back off and retry later if you receive HTTP 429.

## Serverless invoke paths

Serverless endpoints are invoked at `https://api.quickpod.org/update/serverless/<slug>[/path]`. They are managed through the API and CLI only. See [Serverless](../console/serverless.md).

## Good practice

* Never put API keys in templates, start scripts, screenshots, Discord or public repositories. Use [Secrets](../console/secrets.md) for values a pod needs.
* Use one key per integration, so you can revoke one without breaking the others.
* Use the public read API for discovery, and the update API with a scoped key for actions.
