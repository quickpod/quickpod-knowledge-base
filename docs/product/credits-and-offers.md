# Adding Credit, Trial Credit and Offers

QuickPod is prepaid. Credit is added under Settings → Add credit, or inside the Create Pod dialog when the credit is too low.

## Ways to add credit

- Card payment with Stripe.
- Crypto payment with Stripe. A 1.5% fee is added at checkout.
- PayPal. PayPal's fee is deducted from the credit, so the credit added is the amount paid minus PayPal's fee. New PayPal payers start with a lower limit per top-up.
- Auto top-up (formerly Auto Recharge): a separate On/Off switch, off by default. It tops up with a set amount (at least $10) when the credit falls below a set value. Linking a card does not switch it on.

Credits are non-refundable.

## $1 trial credit

Link a card with Stripe to get $1 of free credit for a first pod. Nothing is charged, the card is held by Stripe, and the trial credit is given once per card. Prepaid cards do not qualify, and the e-mail address must be verified first. The console offers it right after sign-up and when a pod is created without credit. Some new accounts also get an e-mail with a personal claim link that needs no card. The trial credit is not offered in every country; the console says so when it is not offered for an account.

## First top-up offer

Accounts that have never paid can be shown an offer of 10% extra credit on the first top-up: for a top-up of $10 or more, at most $25 of extra credit, valid for 72 hours after it is shown. It is not added to the top-up bonus: the larger of the two applies.

## Top-up bonus

One top-up of $50 or more gets extra credit: 2% from $50, 3% from $100, 5% from $250, 7% from $500.

## Personal credit claim links

QuickPod sometimes sends a personal link (the address starts with `https://console.quickpod.io/claim`). Open it while signed in to the account the e-mail was sent to. A link works once, for that account only, and expires on the date given in the e-mail.

## Refer and Earn

When a referred friend's first payment is $20 or more, both get $5 in credit, and the referrer earns 2.5% of what the friend spends in the 6 months after sign-up. The commission is paid in cash; the referrer's account fee (25% for new accounts) is taken off at payout, so about 1.9% is received with a 25% fee and 2% with a 20% fee. A referral link is remembered for 30 days.

## Running low

E-mails are sent at about 24 hours and about 4 hours of credit left. Running pods are stopped when the credit is nearly used up. At $0, stopped pods and paused interruptible pods are destroyed with their disks, without a further e-mail. Keep data that must not be lost on a network volume.
