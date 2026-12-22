# Clusters

Console: [console.quickpod.io/clusters](https://console.quickpod.io/clusters) (a product page when signed out, your cluster list when signed in).

A cluster runs several replicas of one template as one deployment, with a stable service URL, health checks, rolling redeploys and scaling rules. Use a single pod when one runtime is enough.

## Create a cluster

**Clusters → Create** asks for:

* **Cluster name**
* **Pod type**: GPU or CPU
* **Template**
* **Replica count**, and an **offer for each replica** (you pick the machines)
* **Disk size** and optional **altname prefix** (naming of the replica pods)
* optional **secret bindings** (mounted read-only in every replica, like on a pod; see [Secrets](secrets.md))

Cluster volumes aren't available in the console at the moment: replicas use their own pod disk. Keep shared data in object storage, or on a [network volume](storage-and-cloud-sync.md) attached to a single pod.

## Cluster list actions

| Action | What it does |
| --- | --- |
| Details | open the cluster (Overview, Replicas, Services, Policy) |
| Start / Stop | start or stop all replicas |
| Rolling redeploy | replace replicas in batches, waiting for readiness |
| Scale | change the replica count (new replicas need an offer each) |
| Show replicas | list replica pods with their state |
| Delete | remove the cluster and all its replicas |

Health badges: **Healthy**, **Degraded**, **Stopped**, **Provisioning**.

## Services

A service gives the cluster a stable address and routes traffic only to healthy replicas.

* Fields: name, target port, protocol, context path, health check (protocol, path, port, expected status, interval) and readiness timeout.
* Every service gets a stable URL of the form `https://<endpoint-slug>.proxy.quickpod.io`.
* The Services tab shows each replica's backend health, HTTP status and response time.

## Policy

* **Rollout:** batch size, max unavailable, readiness timeout.
* **Autoscaling:** min and max replicas, target CPU / memory %, cooldowns.
* **Scheduled scaling:** named windows with timezone, weekdays, start and end time, and desired replicas (e.g. business hours).
* **Placement:** strategy, required machine type, preferred regions. Stricter placement means fewer matching offers.

## Billing

Each replica is a normal pod and is billed like one (hourly price while running; disk while stopped). Stop or delete clusters you no longer use.

## API and CLI

Cluster routes need a signed-in session token (API keys aren't accepted there yet). CLI: `quickpod-cli clusters ...`, see [CLI](../api-and-cli/cli.md).

## Related

* [Serverless](serverless.md): publish a cluster service behind an invoke URL (API only)
* [Templates](templates.md)
