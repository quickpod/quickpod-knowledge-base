# Contracts

Route: `/contracts` (host accounts).

Shows the pods running (or stopped) on your machines and what they earn, per machine, with a GPU/CPU switch.

## Summary

Active contracts, current bandwidth rate, running pods' hourly cost, stopped (exited) pods' storage cost, bandwidth used and bandwidth cost.

## Per pod

Created, status, GPU/CPU info, running cost, storage cost, bandwidth used, bandwidth cost and total cost.

| Status | Meaning |
| --- | --- |
| **running** | the pod is running and earns the hourly rate |
| **exited** | the pod is stopped; its disk stays on your machine and earns the storage rate until the renter starts or deletes it |
| **terminated** | the pod was deleted and its disk space is free again |

## Be told when a rental starts or ends

Add a webhook under **Account → Events & Webhooks** and choose the `contract.*` events: your endpoint is called when a rental is created, starts running, stops or ends on one of your machines. See [Events for hosts](../console/events-and-webhooks.md#events-for-hosts).

## Related

* [Earnings & Payouts](earnings-and-payouts.md)
* [Host Health Checks](health-checks.md)
* [Host Stores & Analytics](host-stores-and-analytics.md)
