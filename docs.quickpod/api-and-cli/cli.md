# CLI

QuickPod has a Go-based command line tool for searching offers and managing pods, templates, storage, clusters and host machines.

Repository: [github.com/quickpod/quickpod-cli](https://github.com/quickpod/quickpod-cli)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/quickpod/quickpod-cli/main/install.sh | sh
```

The installer puts a binary named **`quickpod-cli`** on your PATH. Release builds exist for Linux and macOS (amd64, arm64) and Windows (amd64).

Installer options (environment variables): `VERSION` (a specific release), `INSTALL_DIR` (target folder), `DRY_RUN=1` (show what would happen), `GITHUB_TOKEN` (avoid GitHub rate limits).

Build from source instead:

```bash
git clone https://github.com/quickpod/quickpod-cli.git
cd quickpod-cli
go build -o quickpod-cli
```

The examples below use `quickpod-cli`. The installer also links the shorter name `quickpod` next to it.

## Authentication

The CLI signs in with a **secure API key** (create it under Settings → API keys, see [API Documentation](api-documentation.md)). Accounts are created in the console.

```bash
export QUICKPOD_API_KEY="qpk_..."          # for scripts and CI
quickpod-cli pods list --kind gpu

quickpod-cli auth login                    # asks for the key, checks it and stores it
quickpod-cli auth me
quickpod-cli auth logout
```

Other auth commands: `auth token`, `auth set-token --value <token or key>`.

API keys work for search, pods, storage, account and machine commands. **Cluster and serverless commands need a signed-in session token**, because those API routes don't accept API keys yet.

## Global options

| Flag | Environment variable | Meaning |
| --- | --- | --- |
| `--api-key` | `QUICKPOD_API_KEY` | secure API key (wins if a token is also set) |
| `--token` | `QUICKPOD_TOKEN` | session token |
| `--base-url` | `QUICKPOD_BASE_URL` | API base URL (default `https://api.quickpod.org`) |
| `-o table\|json` | `QUICKPOD_OUTPUT` | output format |
| `--config` | | config file (default `~/.config/quickpod-cli/config.json`) |

## Search offers

```bash
quickpod-cli search gpu --type A100 --max-hourly 2.5
quickpod-cli search cpu --max-hourly 0.25 --min-count 8 --location US
```

More filters: `--min-reliability`, `--occupied`, `--min-hourly`, `--max-count`, `--verified-only` (machines marked Tested), `--limit` (default 25), `--sort`, `--desc`.

## Pods

```bash
quickpod-cli pods list --kind gpu [--wide]
quickpod-cli pods get --kind gpu --pod POD_UUID
quickpod-cli pods create --kind gpu --template TEMPLATE_UUID --offer OFFER_ID --disk 50 --name trainer \
  [--docker-options "..."] [--job]
quickpod-cli pods create --kind gpu --image ghcr.io/owner/image:tag --offer OFFER_ID --disk 100 \
  --port 8675/http -e HF_TOKEN=hf_xxx -e MODE=fast [--env-file ./pod.env] [--job]
quickpod-cli pods stop|start|restart|destroy --kind gpu --pod POD_UUID
quickpod-cli pods rename --pod-id POD_ID --name new-name
quickpod-cli pods history
```

**Create from an image (CLI v0.3.0 and later).** `--image` takes the place of `--template`: the pod runs a public container image with the image's own entrypoint, and no template is needed. Private registries still need a template.

| Flag | Meaning |
| --- | --- |
| `--image` | public image, as for `docker pull`. Use `--image` or `--template`, not both. |
| `--port`, `-p` | repeatable: `8080`, `8080/http`, `8080/udp` or `8080:8080`. Each gets a public port from the pod's range; inside the pod `QUICKPOD_PORT_<port>` holds it. |
| `--env`, `-e` | repeatable `NAME=value`. Sent exactly as given: spaces, quotes, `$` and backslashes are fine; no line breaks. |
| `--env-file` | file of `NAME=value` lines (`#` starts a comment). A variable given with `-e` wins over the file. |

`--port`, `--env` and `--env-file` also work together with `--template`. All of this works for `--kind gpu` and `--kind cpu`, pods and `--job`. See [Create a pod from an image](api-documentation.md#create-a-pod-from-an-image-no-template) for the API behind it.

### Pod access and SSH (CLI v0.4.0 and later)

A pod's ports are private by default. From the CLI:

```bash
quickpod-cli pods access show --pod POD_UUID                  # ports, allowed addresses, the SSH command
quickpod-cli pods access allow --pod POD_UUID                 # allow the address you are calling from (24 h)
quickpod-cli pods access allow --pod POD_UUID --address 203.0.113.7 --hours 8 --note office
quickpod-cli pods access revoke --pod POD_UUID --address all
quickpod-cli pods access public --pod POD_UUID --port 46557   # the pod's public port number; --off makes it private again
quickpod-cli pods access link --pod POD_UUID --port 8080      # the port inside the pod; an HTTPS link valid for a minute

quickpod-cli pods ssh-key --kind gpu --pod POD_UUID --out ~/.ssh/pod.pem
ssh -i ~/.ssh/pod.pem -p PORT USER@HOST                       # the exact line is in `pods access show`
```

`pods ssh-key` saves the pod's own private key to a file only you can read. The console's **Connect** dialog offers the same key and an **Allow my address** button. See [Connect to your pod](../guides/setup-ssh-server-on-pod.md).

## Templates

```bash
quickpod-cli templates list --scope public|community|my --kind gpu
quickpod-cli templates save ...
quickpod-cli templates delete ...
```

## Clusters (session token)

```bash
quickpod-cli clusters list
quickpod-cli clusters get|create|scale|update-config|start|stop|redeploy|delete ...
quickpod-cli clusters services list|create|update|delete ...
```

## Hosts: machine mode and pause (Windows machines)

```bash
quickpod-cli machines rent-mode --machine-id MACHINE_ID [--set interruptible|on_demand]
quickpod-cli machines pause --machine-id MACHINE_ID [--mode until_idle|until_time --minutes 90|indefinite] [--resume]
quickpod-cli machines pause-settings --machine-id MACHINE_ID [--resume-idle-minutes 10] [--pause-on-apps false] ...
```

Without a setting flag each command shows the current state. `interruptible` means interruptible pods only, and you can pause the machine whenever you use it; `on_demand` means rentals and interruptible pods. A pause stops interruptible pods; rentals are never touched. The key needs the `machines:read` / `machines:write` scopes.

## Storage

```bash
quickpod-cli storage regions
quickpod-cli storage volumes create --name datasets --size-gb 100 [--region us|eu]
quickpod-cli storage volumes list [--wide]
quickpod-cli storage volumes get --id VOLUME_ID
quickpod-cli storage volumes delete --id VOLUME_ID

# attach when creating a pod, and at every later start of that pod
quickpod-cli pods create --kind gpu --image owner/image:tag --offer OFFER_ID --disk 50 --volume-id VOLUME_ID [--volume-mount-path /workspace/volume]
quickpod-cli pods start --kind gpu --pod POD_UUID --volume-id VOLUME_ID
```

Network volumes are encrypted (CLI v0.4.0 and later can create and attach them):

* The volume's key is made on your computer. QuickPod stores only the key wrapped with your passphrase and **cannot recover it**: if you lose the passphrase, the data is lost.
* The passphrase is asked for with a hidden prompt, or read from `--passphrase-file` (`--volume-passphrase-file` on the pod commands) or the `QUICKPOD_VOLUME_PASSPHRASE` environment variable. It is used exactly as typed and needs at least 12 characters for a new volume.
* The CLI and the console use the same scheme: a volume created in one can be attached from the other with the same passphrase.
* Attaching needs an API key with both the `storage:read` and `pods:write` scopes.
* A pod created with a volume needs `--volume-id` at every start.

## Other commands

`machines` (list, contracts, listing updates), `store` (host storefront), `catalog`, `account`, `security` (2FA status, TOTP or e-mail 2FA), `version --verbose`, `completion` (shell completion), and `serverless` (API-only endpoints, see [Serverless](../console/serverless.md)).

Run `quickpod-cli <command> --help` for every flag.

## Newer commands (CLI v0.5 and later)

Run `quickpod-cli version` to see your version and `quickpod-cli <command> --help` for every flag.

* `up`: find an offer and create a pod in one step (`--gpu`, `--max-hourly`, `--min-vram`, `--gpus`, `--offer`, `--image` or `--template`, `--disk`, `--ttl` (default `1h`), `--max-spend`, `--no-limit`, `--dry-run`, `--no-wait`).
* `pods create … --ttl <time> --max-spend <usd> --wait`: create with a stop limit and wait until it runs.
* `pods limit --pod <id> --ttl <time> | --max-spend <usd> | --clear`: set, change or clear a pod's stop limit.
* `pods wait --pod <id> --for running|exited|gone --timeout <time>`.
* `pods logs --pod <id> [--wait 20s] [--raw]`, `pods reset`.
* `profiles list|use|remove`, with `--profile` or `QUICKPOD_PROFILE` to keep several accounts apart.
* `auth set-api-key`.

## Not in the CLI yet

VM creation and resetting a pod that has a network volume: use the console or the [API](api-documentation.md).
