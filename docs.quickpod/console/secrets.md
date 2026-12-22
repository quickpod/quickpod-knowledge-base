# Secrets & Vars

Route: `/secrets` (login required).

Keep API tokens, passwords and keys out of templates, start scripts and screenshots. Store them here and attach them to pods.

## Secrets

* **Create** a secret with a name and value. The value is shown once, then hidden.
* **Attach** it when you create a pod (or a cluster) under **Secret bindings** ("Add Secret Binding").
* Inside the pod it is a **read-only file** under `/run/secrets/` (VMs: `/etc/quickpod/secrets/`).
* Optional **Env Var File:** for example `OPENAI_API_KEY_FILE`. The pod then gets that variable pointing to the file, which many images understand.
* **Revoke** a secret you no longer trust. Secrets can't be edited: create a new one and revoke the old. New pods that still reference a revoked secret will fail to start.

## Default Environment Variables

Set variables that are added to your pods by default, either as a plain value or linked to a secret.

## Credentials in Docker options

If a template's Docker options contain `-e NAME=value` and the name looks like a credential (e.g. contains `KEY`, `TOKEN`, `SECRET`, `PASSWORD`, `AUTH`), QuickPod takes the value out of the stored pod settings and keeps it encrypted. The pod still gets the variable, but it doesn't show up in the pod record, command line or logs. Prefer secrets anyway: a value in a template is visible to everyone who can see the template.

## Related

* [Templates](templates.md)
* [Settings](settings.md)
