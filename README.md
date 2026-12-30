# QuickPod Knowledge Base

This repository stores the public knowledge base used by QuickPod Assistant.

## Purpose

- Product and feature documentation for retrieval-augmented answers.
- FAQ, onboarding, billing, and workflow guidance.
- Curated training pairs for optional supervised fine-tuning.

## Repository Layout

- `docs/product/`: product overviews, recent changes, rewards, credit and offers.
- `docs/guides/`: step-by-step user workflows.
- `docs/faq/`: common user questions and short answers.
- `docs/answers/`: one short page per question, titled in the words users type. Search is by keyword and pages are cut into pieces of about 1,400 characters, so keep each page under that and on one topic.
- `docs/policies/`: what may and may not be stored here.
- `docs.quickpod/`: snapshot of the published docs (docs.quickpod.io), written by `sync-docs.sh`. Do not edit it by hand.
- `qa/`: curated JSONL training pairs for optional LoRA/SFT.

## Assistant Integration

Point the QuickPod assistant service at this repository during deployment:

```bash
KNOWLEDGE_BASE_BOOTSTRAP_MODE=git
KNOWLEDGE_BASE_GIT_URL=https://github.com/quickpod/quickpod-knowledge-base.git
KNOWLEDGE_BASE_GIT_REF=main
KNOWLEDGE_BASE_GIT_SUBDIR=
KB_BOOTSTRAP_ON_START=true
KB_BOOTSTRAP_REQUIRED=true
```

The assistant container will sync this repository into `/workspace/knowledge-base` on startup and index it for retrieval. `POST /kb/reload` on the assistant pulls it again without a restart.

## Keeping it current

1. After a docs change is published, run `./sync-docs.sh <path to the docs checkout>` and commit the result.
2. Add or correct pages under `docs/` for anything the docs do not cover, and add a line to `docs/product/whats-new.md`.
3. Push to `main`, then reload the assistant's knowledge base.

## Publish To GitHub

This local repository includes `publish-github.sh` for creating a public GitHub repository and pushing this content once a token is available.

Example:

```bash
cd /home/ubuntu/quickpod-knowledge-base
GITHUB_TOKEN=... ./publish-github.sh dosvak quickpod-knowledge-base
```

## Content Rules

- Store only public or user-safe content here.
- Do not include admin-only procedures, secrets, tokens, internal dashboards, or private user data.
- Keep docs factual, concise, and versioned.
- Prefer Markdown for human-authored content.

## Optional Fine-Tuning Data

Use `qa/training-pairs.example.jsonl` as the schema reference for supervised fine-tuning pairs.

Each line should look like:

```json
{"question":"How do I deploy a pod cluster?","answer":"Open Clusters, choose a template, select an offer, and create the cluster.","contexts":["Clusters let you run one or more replicas from a selected template."]}
```