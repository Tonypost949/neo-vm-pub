# FREE COMPUTE — HANDOFF CHEAT SHEET

**For any AI agent or human.** Everything here costs $0 and requires **no credit card**.
Verified live on 2026-12-03. Owner: `Tonypost949`, account `amd949609@gmail.com`.

---

## 1. THE ONE YOU WANT — 4 vCPU / 15 GB / 145 GB, unlimited

| | |
|---|---|
| Repo | `https://github.com/Tonypost949/neo-vm-pub` (**public — that is the whole trick**) |
| Why public | Public repos get **unlimited** Actions minutes. Private repos get 2,000/mo and a smaller box. |
| Fire it | `gh workflow run vm.yml -f task="apt-get install -y nmap && nmap -p- 1.2.3.4" -f hours=4` |
| Or by hand | Actions -> `vm` -> Run workflow -> type a command -> Run |
| Spec | 4 vCPU (EPYC), **15 GiB** RAM, **145 GB** disk, Ubuntu 24.04, no GPU |
| Runtime | up to **5.8 hours** per job (hard cap 6 h) |
| Parallel | **20 jobs at once** = 80 vCPU / 300 GB RAM |
| Cost | $0. Forever. No metering. |

**What it can do:** anything a root Ubuntu server does — apt, Docker, Playwright/headless
Chrome, ffmpeg, Tesseract OCR, pandas, git clone/push, nmap, postgres client.

**What it cannot do:** no inbound ports (not a web host), no GPU, disk is wiped at job end.

**Persisting results:** `output/` is uploaded as a 3-day artifact, or commit back to the repo,
or push to Google Drive with rclone (secret `RCLONE_CONF`).

**Rule:** the repo is public, so **logs and artifacts are world-readable**. Never print
names, addresses, case data, tokens, or credentials to the log. Write sensitive output
to Drive instead.

---

## 2. INTERACTIVE DESKTOP VM — Codespaces

| | |
|---|---|
| Repo | `https://github.com/Tonypost949/neo-vm` (private, devcontainer preloaded) |
| Start | repo -> Code -> **Codespaces** -> Create codespace on main |
| Specs | 2-core/8 GB/32 GB, or switch to 4-core/16 GB |
| Allowance | **120 core-hours/month** = 60 h on 2-core, 30 h on 4-core, 15 h on 8-core |
| Storage | **15 GB-month hard cap** |
| Auto-stop | 30 min idle (configurable up to 4 h) |
| Lifetime | deleted after 30 days of inactivity |

`gh codespace create` from a machine needs `gh auth refresh -s codespace` (interactive
browser consent). The web button needs nothing.

---

## 3. QUICK CLI BOX — Google Cloud Shell

`https://shell.cloud.google.com` — sign in with `amd949609@gmail.com`.
No card, no setup. 2 vCPU, 5 GB persistent `$HOME`, **50 hours/week** quota, resets weekly.
Ephemeral VM, but `$HOME` survives between sessions. Best for small scripts and API calls.

Run `scripts/cloudshell_bootstrap.sh` from this repo to install the toolchain.

---

## 4. NOTEBOOK BOXES — Colab / Kaggle

- `https://colab.research.google.com` — free, 12 GB RAM, ~78 GB disk, sometimes a T4 GPU.
  Sessions die after ~12 h or on idle. **ToS forbids non-ML use.**
- `https://kaggle.com/code` — 4 vCPU / 30 GB RAM, 30 GPU-h/week, 9 h sessions.

Use these when you want a GPU or a notebook, not as a server.

---

## 5. WHAT IS BLOCKED AND WHY

| Provider | Block |
|---|---|
| Oracle Always Free (4 ARM / 24 GB / 200 GB, permanent) | requires a credit/debit card; rejects prepaid and virtual cards |
| Azure for Students ($100, no card) | requires a `.edu` school email |
| Hugging Face Spaces | Docker/Gradio Spaces now need PRO |
| Render / Koyeb / Railway / Fly.io | 512 MB toys, or card-gated |
| DigitalOcean / Vultr / Linode referral credits | card required at signup |

---

## 6. BUDGET GUARDS ALREADY INSTALLED

- `vm.yml` clamps every run to 350 minutes — it cannot exceed the 6 h kill.
- `vm.yml` has a `guard` job that **refuses to start** a private-repo run at 85% of quota.
- `scripts/quota-watch.sh` prints live usage; run it before queueing heavy work.
- Public-repo usage is unmetered, so the guard is a no-op there by design.
- Nothing on any of these can generate a bill: there is no payment method on the account,
  so GitHub's spending limit is effectively $0 by default. Exceeding a free quota means
  jobs stop — not invoices.

---

## 7. SCALING OUT TO OTHER ACCOUNTS

Each GitHub account carries its own 120 Codespaces core-hours and its own 20-concurrent
pool. To multiply capacity, repeat section 1 under another person's GitHub account —
they sign in, fork `neo-vm-pub`, done. No card, no payment method, ever.
Full steps: `docs/SIGNUP-PLAYBOOK.md`.
