# Connect to your pod (web, SSH, SFTP)

Open **Pods → your pod → Connect**. Everything you need is in that dialog, **Connect to Pod**, in four parts:

| Part | What it holds |
| --- | --- |
| **Apps and terminal** (or **Terminal**) | one-click buttons: **Open <app>** for the apps of the image, **Connect to Jupyter Lab**, **Connect to Web Terminal** |
| **Exposed ports** | every published port, with **Open**, the **Public** switch and the `host:port` to copy |
| **Direct access (SSH, SFTP, raw ports)** | the addresses allowed to connect directly |
| **SSH and SFTP** | the two commands and the pod's private **Key** |

## Web ports, Jupyter and the web terminal

* **Exposed ports:** press **Open** next to a port. It opens over HTTPS with a one-time signed link that only you can use.
* **Connect to Jupyter Lab** (JupyterLab templates) opens Jupyter with its token filled in.
* **Connect to Web Terminal** gives a shell in the browser (not for KVM/VM images).

### Making a port public

Ports are **private by default**. Tick **Public** next to a port to give it a link anyone can open without signing in, then use **Copy public link**. Only do this for services that have their own login or API key: a public Jupyter, terminal or admin panel lets anyone control your pod. Untick **Public** to make the port private again.

## SSH and SFTP

Standard pods already run an SSH server. You don't need to install or configure one, and **password logins are not accepted**: SSH works with keys only.

1. **Allow your address.** Direct connections (SSH, SFTP, raw TCP ports) are refused until you allow your IP address. Under **Direct access**, the dialog says whether your address is allowed and until when. Choose how long (1 hour, 24 hours, 7 days or 30 days) and press **Allow my address**; **Extend** renews it. You can also allow other single IPv4/IPv6 addresses (up to 20 per pod) and remove them again.
2. **Get the key.** Under **SSH and SFTP → Key**, download the pod's key as `private_key.pem` and protect it:

   ```bash
   chmod 600 private_key.pem
   ```

   If you added your own SSH public key under **Settings → SSH keys**, it is also placed in new pods, and you can use your own private key instead.
3. **Connect** with the command shown in the dialog:

   ```bash
   ssh -i private_key.pem -p <port> <user>@<address>
   sftp -i private_key.pem -P <port> <user>@<address>
   ```

   The user is shown in the dialog. It is the pod name for standard pods, and `root` for VMs.

Apps such as Termius, PuTTY (convert the key with PuTTYgen), FileZilla or WinSCP work the same way: import the key and use the address, port and user from the dialog.

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| `kex_exchange_identification: Connection closed by remote host` | Your address isn't allowed, or it changed (mobile, VPN). Press **Allow my address** again. See [Address not allowed](#address-not-allowed) below. |
| `Permission denied (publickey)` | Use the pod's key (`-i private_key.pem`), check `chmod 600`, and use the exact user from the dialog. |
| `UNPROTECTED PRIVATE KEY FILE` | Run `chmod 600 private_key.pem`. |
| Web port shows an error | The app inside the pod may still be starting. Check the pod's **Logs**. |

### Address not allowed

When your address isn't allowed, the connection is accepted and then closed at once, so `ssh` shows:

```
kex_exchange_identification: Connection closed by remote host
```

(`sftp` and other clients show a similar "connection closed" error.) Common causes:

* **IPv6 vs IPv4.** SSH connects over IPv4. When your browser reaches QuickPod over IPv6, the Connect dialog also allows your IPv4 address. If that didn't work, type the address `ssh` uses into **Allow address**, or allow it from the command line as shown below.
* **VPN or a different network.** A VPN, proxy or a second connection (for example a phone hotspot) gives `ssh` a different address than your browser.

The **web terminal** works from any address and needs no allowlist entry.

Good to know:

* An allowed address reaches every TCP port of that pod.
* The Connect dialog has an **SSH open to every address** switch: SSH is then open to every address, and login still needs your SSH key.
* UDP ports aren't reachable from outside yet: the QuickPod relay carries TCP only for now.

From a script, allow the current address before connecting with a secure API key that has the `pods:write` scope:

```bash
curl -4 -X POST https://api.quickpod.org/update/api/pod_ports/allow \
  -H "X-API-Key: $QUICKPOD_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"pod_uuid": "<pod uuid>", "address": "my", "hours": 24}'
```

`address` set to `"my"` (or left out) allows the address the request comes from, as QuickPod sees it. Send the request over the same IP family that `ssh` uses: `curl -4` for IPv4 (as above), `curl -6` for IPv6. You can also pass a single IPv4 or IPv6 address instead of `"my"`. `hours` is optional.

## Copying files

Use the SFTP command for single files. To copy a whole folder to or from cloud storage or another pod without your own computer in between, use [File Transfers](../console/file-transfers.md). While such a copy runs, the address of QuickPod's transfer service shows in the pod's allowed list.

## Other raw TCP ports

Ports your template publishes (Docker options, e.g. `-p 5432:5432`) are mapped to a port on the host. Inside the pod, `$QUICKPOD_PORT_<internal port>` tells you the external number (see [Environment Variables](../console/environment-variables.md)). They follow the same rule as SSH: only allowed addresses can connect.
