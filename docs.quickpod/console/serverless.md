# Serverless (API only)

> **The Serverless page has been removed from the console.** Existing endpoints keep working. Creating and managing endpoints is possible only through the [API](../api-and-cli/api-documentation.md) and the [CLI](../api-and-cli/cli.md), with a signed-in session token. For a stable URL to a cluster, the simpler route is a **cluster service**, which gets `https://<endpoint-slug>.proxy.quickpod.io` (see [Clusters](clusters.md)).

## What a serverless endpoint is

A serverless endpoint publishes a cluster service behind a managed invoke path:

```
https://api.quickpod.org/update/serverless/<slug>[/path]
```

## Endpoint settings

* name and slug
* hot service (the main backend) and an optional warm service
* auth mode, and an auth token when token auth is used. Callers send it as `Authorization` or `X-Serverless-Token`.
* request timeout
* pricing: base price per call, price per 100 ms
* active / inactive
* request logs

## Workflow

1. Create a [cluster](clusters.md) and a service that targets the workload port.
2. Create the endpoint with the API (`/update/auth/serverless/endpoints`) or `quickpod-cli serverless create`, pointing at that service.
3. Call the invoke URL.

Use `quickpod-cli serverless list|get|update|delete|logs` to manage it.
