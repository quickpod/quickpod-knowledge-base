# Clusters

Console: [console.quickpod.io/clusters](https://console.quickpod.io/clusters) (a product page when signed out, your cluster list when signed in).

A cluster runs several replicas of one template as one deployment, with a stable service URL, health checks, rolling redeploys and scaling rules. Use a single pod when one runtime is enough.

## Create a cluster

**Clusters → Create** has three steps: what to run, machines and price, and (optional) policy and secrets. It asks for:

* **Cluster name**
* **Pod type**: GPU or CPU
* **Template**: a public template, a community template or one of your own
* **Replica count**
* **Machines**, in one of two ways:
  * **By requirements** (the default): tick the **GPU models** your workload can run on and, if you want, a **price limit per replica**. Replicas go to the cheapest free machines that fit, and may land on different GPU models. The form shows how many machines fit right now and what the cluster costs per hour before you create it.
  * **Pick machines yourself**: one offer per replica. If one of the offers cannot take a pod right now, the cluster is not created and the answer names the busy offers (API: `409` with `busy_offer_ids`); the same holds for a scale-up with `offer_ids`.
* **Disk size** and optional **altname prefix** (naming of the replica pods)
* optional **secret bindings** (mounted read-only in every replica, like on a pod; see [Secrets](secrets.md))

Options on the same form:

* **Different machines**: no two replicas on one machine (on by default).
* **Replace replicas automatically**: when a machine stops answering, its replica is started again on another machine that fits. Data on the replica's own disk is not carried over.
* **Interruptible replicas**: replicas are rented at the lower interruptible price, on machines whose host offers it. A replica is paused when its host needs the machine and resumes by itself; the service address sends requests to the other replicas meanwhile. See [Interruptible and reservations](interruptible-and-reservations.md).

Cluster volumes aren't available in the console at the moment: replicas use their own pod disk. Keep shared data in object storage, or on a [network volume](storage-and-cloud-sync.md) attached to a single pod.

## Cluster list actions

| Action | What it does |
| --- | --- |
| Details | open the cluster (Overview, Replicas, Services, Jobs, Events, Policy) |
| Start / Stop | start or stop all replicas |
| Rolling redeploy | replace replicas in batches, waiting for readiness |
| Scale | change the replica count |
| Show replicas | list replica pods with their state |
| Delete | remove the cluster and all its replicas |

Health badges: **Healthy**, **Degraded**, **Stopped**, **Provisioning**.

## Replicas

Each replica is a pod. The **Replicas** tab shows for each one the machine and its GPU model (a cluster can hold different models), health, CPU and memory load. You can act on one replica without touching the others:

| Action | What it does | Disk |
| --- | --- | --- |
| Restart | restarts the container on the same machine | kept |
| Recreate | destroys the pod and creates it again from the template, on the same machine | lost |
| Reallocate | moves the replica to another machine that fits the cluster's placement | lost |
| Delete | removes the replica | lost |

**Logs** opens the container output and the start log of one replica. **Connect** gives the SSH command for it.

A replica that could not be started (the machine was taken in the same moment, or refused the pod) is shown as **failed** and is started again by itself on another machine that fits the cluster's placement: up to three times, a few minutes apart, within half an hour of the failure. If it still has not started, recreate it or delete it. It is not retried while you have the cluster stopped.

A replica whose pod has ended outside the cluster (for example the pod was destroyed on the Pods page) is shown as **lost** after about two minutes: recreate it or delete it.

**Keep** (the "On scale-down" column) marks replicas that should go last when the cluster is scaled down, for example one that is in the middle of long work.

## Services

A service gives the cluster a stable address and routes traffic only to healthy replicas.

* Fields: name, target port, protocol, context path, health check (protocol, path, port, expected status, interval) and readiness timeout.
* Every service gets a stable URL of the form `https://<endpoint-slug>.proxy.quickpod.io`.
* The Services tab shows each replica's backend health, HTTP status and response time.
* A replica counts as healthy when its port answers the health check over HTTP or HTTPS (its own certificate is accepted).

### Access token

By default a service address answers anyone who knows it. Tick **Require an access token** on the service to change that: requests must then carry the service's token, otherwise they get `401` and never reach a replica.

```bash
curl -H "QuickPod-Access-Token: qpc_..." https://<endpoint-slug>.proxy.quickpod.io/
# or
curl -H "Authorization: Bearer qpc_..." https://<endpoint-slug>.proxy.quickpod.io/
```

The token is shown once, when it is created or replaced (**New token**; the old one stops working at once). QuickPod stores only a hash of it and its last four characters. The token header is removed before the request reaches your application. A token protects the address; your application should still check its own users where that matters.

### Load balancing

* **Send each request to**: the next replica in turn (round robin), or the replica with the fewest open requests.
* **Requests at a time per replica**: set `1` for work that must not share a GPU. When every replica is busy the caller gets `503` with `Retry-After` and can try again.
* **Time limit** for the first answer.
* A request that cannot be delivered (the replica does not accept the connection) is sent to another replica.

Open requests are counted per QuickPod proxy location, so with traffic from several regions the limit is approximate.

### Health checks

The check itself (path, port, expected status) is part of the service; **Edit** changes it. Under **Health checks** on the service you decide what its results do:

| Setting | Default | Meaning |
| --- | --- | --- |
| Take a replica out after failed checks in a row | 1 | a single slow answer does not remove a replica when this is 2 or 3 |
| Put a replica in after passed checks in a row | 1 | a replica must answer this many times before it gets requests again |
| Restart a replica after failed checks in a row | never | restarts the container on its machine, the disk is kept; at least 2, at most once in five minutes per replica |
| Time to start before restarts apply | 0 s | give an application that loads a model enough time, or it is restarted while loading |

Checks run about every 30 seconds. Restarts are staggered: one replica of a cluster at a time, the next after a minute or after the time to start, whichever is longer (at most five minutes). A check that fails on every replica (a wrong path, for example) still restarts each of them in turn, so set the check first, see it pass, and then turn restarts on.

With the API: `PUT /update/api/pod_clusters/{id}/services/{service_id}/access` with `failure_threshold` (1-10), `success_threshold` (1-10), `startup_grace_seconds` (0-3600) and `restart_after_failures` (0 = never, or 2-100).

With the CLI (v0.5.6 or later): `quickpod clusters services access --cluster-id 12 --service-id 3 --failure-threshold 3 --restart-after-failures 6 --startup-grace 300` (also `--success-threshold`).

## Jobs

A job is one request to a service that does not need an immediate answer. It waits until a ready replica is free, goes to that replica alone (one job per replica at a time), and its answer is kept for seven days. A failed attempt is tried again on a free replica (three attempts by default; a `4xx` answer other than 408 or 429 is not retried).

* **Jobs** tab: queue a job (service, method, path, request body, headers), watch waiting / running / finished jobs, open a job to read its answer, cancel a job that has not started.
* From a script: `POST /update/api/pod_clusters/<id>/jobs` with `{"path": "/run", "payload": "{...}"}`, then `GET /update/api/pod_clusters/<id>/jobs/<job id>` until `status` is `succeeded` or `failed`.

### Headers for your application

If your application asks for its own key (for example `Authorization: Bearer ...`), give the headers with the job: in the form one `Name: value` per line, in the API as `"headers": {"Authorization": "Bearer <your key>"}`, in the CLI with `--header 'Authorization: Bearer <your key>'` (repeatable, CLI v0.5.5 or later). The method can be `POST` (default), `PUT` or `GET`; a `GET` job carries no body.

* Up to 20 headers, each value up to 4 KB.
* The values are stored encrypted, used only to send the job, and removed when the job ends or is cancelled. Afterwards the job shows the header names only (`header_names`); the values are never returned.
* Not accepted: `Host`, `Content-Type` (use the job's content type), `Content-Length`, connection and forwarding headers, and names starting with `X-QuickPod-` or `QuickPod-`.

Jobs are sent with the headers `X-QuickPod-Job-Id` and `X-QuickPod-Job-Attempt`. A job can be delivered more than once (for example after a replica was interrupted), so make the work safe to repeat.

## Events

The **Events** tab lists what happened to the cluster and its replicas for the last 30 days: created, scaled, replicas added, removed, restarted, recreated or moved, access changes, autoscaling steps.

## Policy

* **Rollout:** batch size, max unavailable, readiness timeout.
* **Autoscaling:** min and max replicas, target CPU / memory %, cooldowns.
* **Scale on the job queue:** instead of CPU and memory, the replica count follows the jobs waiting and running (one replica per N open jobs). With **Min Replicas 0** the cluster runs no replica while the queue is empty, so you pay for no machine; the first job then waits a few minutes for a replica to start.
* **Scheduled scaling:** named windows with timezone, weekdays, start and end time, and desired replicas (e.g. business hours).
* **Placement:** GPU models allowed, price limit per replica, interruptible replicas, automatic replacement, strategy, required machine type, preferred regions. Stricter placement means fewer matching offers.

## Billing

Each replica is a normal pod and is billed like one (hourly price while running; disk while stopped). Interruptible replicas are billed at the interruptible price. Stop or delete clusters you no longer use.

## API and CLI

Every cluster action is available with an [API key](../api-and-cli/api-documentation.md) under `/update/api/pod_clusters` (scope `pods:read` for reading and the estimate, `pods:write` for changes). `POST /update/api/pod_clusters/estimate` answers how many machines fit and what they cost without creating anything. CLI: `quickpod-cli clusters ...`, see [CLI](../api-and-cli/cli.md).

## Related

* [Serverless](serverless.md): publish a cluster service behind an invoke URL (API only)
* [Templates](templates.md)
