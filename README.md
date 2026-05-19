# Hermes Family Starter Kit

Clean starter kit for setting up Hermes on a family member's computer.

This repo is intentionally generic. It does not include personal data, business credentials, private second-brain notes, platform accounts, API keys, cookies, or private Zeros & Ones Studio operating state.

## What It Installs

- Hermes Agent, using the official installer
- a clean `~/.hermes/AGENTS.md`
- a clean `~/Desktop/second-brain` starter vault
- a tiny safe skill bundle:
  - `design-baseline`
  - `second-brain-lite`

## Quick Start

```bash
git clone <repo-url>
cd hermes-family-starter-kit
bash scripts/bootstrap-family.sh
```

Then run:

```bash
hermes setup
hermes doctor
```

## What They Need To Provide

- their own model/API login or key
- their own GitHub account, if they want GitHub workflows
- their own Obsidian vault content
- their own device permissions for Computer Use

## Privacy Boundary

This starter kit has no access to anyone else's:

- second brain
- email accounts
- GitHub token
- browser profile
- business accounts
- payment/tax details
- API keys
