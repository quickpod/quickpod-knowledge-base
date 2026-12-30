# Account, Sign-in and Support

## Signing in

- E-mail and password, or "Continue with" Google, GitHub or Microsoft. A provider can be linked to an existing account that uses the same e-mail address.
- Passkeys: a passkey (a hardware key, a phone or a laptop) can be used to sign in without the password, or as the step after the password. Up to 10 passkeys are managed under Settings → Passkeys. Microsoft sign-in works with personal Microsoft accounts.
- Two-factor authentication: an e-mail code or an authenticator app. A verified e-mail address is needed first.
- Some forms (login, password reset, checkout, contact) show a short human check.

## What QuickPod asks for

Only an e-mail address and a name or alias. Use an alias if you like; a real name is not required. Billing details are optional.

## API keys

Secure API keys are created under Settings → API keys, with scopes and an optional expiry. The secret is shown once. The assistant never shows, reads or handles keys, passwords or tokens.

## Support

- The Support page in the console (https://console.quickpod.io/support) opens a ticket with the QuickPod team and shows the conversation. Replies also arrive by e-mail. No Discord account is needed.
- Discord: https://discord.gg/quickpod. Link your Discord account under Settings → Profile to get the Renter or GPU Host role.
- E-mail: help@quickpod.io.

The QuickPod team never asks for a password, 2FA code, API key or card details, and never sends the first direct message on Discord.

## SSH access to pods

Pod ports are private by default. SSH works from the addresses allowed for the pod; "Connection closed" right after connecting means the address is not allowed. SSH from changing addresses is not supported: use the web terminal in the Connect dialog instead.
