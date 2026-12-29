# Platform Fee & Host Participation Program

QuickPod keeps a platform fee from host earnings. The fee is deducted at payout. Your own rate is always shown on the [Earnings](https://console.quickpod.io/earnings) page.

## In short

* Every new host starts at a **25%** platform fee.
* The more qualifying units you keep active, the lower your fee, in steps down to **17%**.
* Your level is reviewed **every Monday, right after payouts**. Moving up takes effect at once. Moving down only happens after one warning week.
* You are told about every change in the console and by e-mail.
* Hosts who had an active machine when the program started on 7 December 2026 keep the fee they had, as long as they keep at least one machine active.

## Levels

| Level | Units you keep active | Platform fee |
| --- | --- | --- |
| Starter | 0 to 1 | **25%** |
| Contributor | 2 | **23%** |
| Builder | 5 | **21%** |
| Provider | 10 | **20%** |
| Investor | 25 | **19%** |
| Major Investor | 50 | **18%** |
| Strategic Partner | 100 | **17%** |

Rates under 20% are for hosts who invest in large fleets.

## What counts as a unit

* **One GPU with 16 GB of memory or more** counts as one unit. A server with eight such GPUs counts as eight units.
* **A CPU-only machine** counts one unit for **every 16 threads**: 16 threads are one unit, 32 threads two, 64 threads four. A CPU-only machine with fewer than 16 threads does not count as a unit.
* GPUs with less than 16 GB and smaller CPU machines can be rented out and earn as usual, but they do not count as units.
* On a GPU machine only the GPUs count, not its CPU threads.

A unit counts while its machine is **online, listed for rent and marked Tested by QuickPod**, and the GPU itself is online. A rented machine counts: being rented is the point.

## How your week is measured

1. QuickPod looks at your machines **every hour**.
2. A machine counts for a **day** when it was active in at least 20 of that day's 24 hourly checks. A reboot or a short outage costs you nothing.
3. Your **weekly figure** is the lowest daily unit count of the week (Monday to Sunday, UTC), after your **single worst day is left out**. One bad day a week is forgiven.

Example: you keep 5 units all week, and on Wednesday one machine is down all day (4 units). Your weekly figure is still 5.

If QuickPod itself could not measure on a day, that day is not counted against anyone.

## How the fee moves

The review runs every Monday after that week's payouts have been made (payouts run at 12:55 UTC, the review from 14:00 UTC).

| Your weekly figure | What happens |
| --- | --- |
| Reaches a higher level | You move up. The lower fee applies **from that moment**. |
| Holds your level | Nothing changes. |
| Below your level, first week | **Warning week.** Your fee stays the same. You are told how many units are missing and the date of the next review. |
| Below your level, second week in a row | You move down to the level your figure holds, with that level's fee. |

A warning ends as soon as you have one full week back at your level.

To move back up after a step down, keep the units active for one full week, Monday to Sunday. The next review moves you up.

### Example

A new host lists 3 machines with two 24 GB GPUs each: 6 units.

* Week 1: 6 units all week. On Monday the host moves from Starter (25%) to **Builder (21%)**.
* Week 5: one machine is offline from Tuesday. Weekly figure: 4. Monday brings a **warning**: the fee stays 21% for now.
* Week 6: the machine is back by the review and stays up all week. Figure: 6. The warning is closed, the fee stays 21%.
* Had the machine stayed offline in week 6, the host would have moved to **Contributor (23%)** on Monday.

## Which earnings a new rate applies to

The fee is taken at payout, at the rate your account has at that moment. Because rates only change right after the Monday payout, each payout week has one rate, and you know it in advance.

One case to know: earnings under the $20 payout minimum are carried over to a later payout and are paid at the rate you have then.

## Notifications

You get a notification in the console (bell, category Hosting) and an e-mail when:

* you move up: "Your platform fee is now X% (was Y%)"
* a warning week starts: how many units are missing and the date the fee would change
* you move down: the old and the new rate, and how to get back
* a warning is closed (console only)

The Earnings page shows your level, your units right now, each day of the current week, a running warning and what the next level needs.

## Hosts from before the program

The program started on 7 December 2026.

* **You had at least one active machine at that moment** (online and listed for rent): you keep the platform fee you had (20%, or your early adopter rate), as long as you keep at least one machine active. It does not move up or down with your machine count.
* **You had no active machine at that moment:** your account is part of the program like a new host's. Your platform fee is 25%, and it falls with the units you keep active, as described above. You were told in the console when your account moved.

Your rate is shown on the Earnings page.

### Keeping your previous fee

To keep the fee from before the program, keep **at least one machine active**. Active means online and listed for rent. Any machine counts here, whatever its size: it does not have to be a qualifying unit.

This is checked every Monday for the week before, the same way units are measured: a day counts when the machine was active for at least 20 of its 24 hours, and one bad day a week is forgiven.

* **You had a machine active all week:** nothing changes.
* **You had none:** you get a notice in the console and by e-mail. Your fee stays the same. You have the whole following week, Monday to Sunday, to bring a machine back. This is your grace period.
* **You had a machine active again in that week:** the notice is closed and nothing changes.
* **You had none in that week either:** at the next Monday review your account joins the program like a new host's. Your platform fee is 25%, and it falls with the units you keep active. You are told in the console and by e-mail.

Earnings you made before such a change and have not been paid yet are not affected: they pay out exactly as they would have at your previous fee.

A host who joins the program this way does not return to the previous fee later. From then on the fee follows the levels above.

## Questions

* **Does a rented or reserved machine count?** Yes.
* **Does an unlisted machine count?** No. Unlist for maintenance when you need to: one day a week is forgiven, and a first week under your level is only a warning.
* **I added machines today. When does my fee drop?** After the first full Monday-to-Sunday week in which they were active, at the Monday review.
* **Can I see why my fee changed?** Every change is in your console notifications with the units counted.
* **Something looks wrong.** Write to help@quickpod.io with the machine IDs.
