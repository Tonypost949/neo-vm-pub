# SIGNUP PLAYBOOK — replicating the free VMs under another account

Everything below is $0 and needs **no credit card**. Total time: about 4 minutes per account.

---

## A. Second GitHub account = a whole second pool of free machines

An account gets its own unlimited public-repo Actions pool, 20 concurrent jobs, and
120 Codespaces core-hours. Nothing is shared between accounts.

1. Sign up at `https://github.com/signup` — email, password, username. No card, ever.
   Verify the email.
2. Open `https://github.com/Tonypost949/neo-vm-pub` and press **Fork** (top right).
   Fork into the new account.
3. In the fork: **Actions** tab -> enable workflows if prompted -> pick `vm` ->
   **Run workflow** -> put a command in `task` -> Run.
4. That's it. 4 vCPU / 15 GB / 145 GB, unlimited runs, on that account.

To drive it from the command line instead of the web:

```bash
gh auth login                    # choose the new account
gh workflow run vm.yml -R <newuser>/neo-vm-pub -f task="nproc; free -h" -f hours=1
gh run watch -R <newuser>/neo-vm-pub
```

For the interactive desktop VM on that account, fork `neo-vm` too (or copy the
`.devcontainer/` folder into any repo) and press **Code -> Codespaces -> Create**.

### Rules that keep accounts alive
- Do not run 20 parallel jobs around the clock. That is what "disproportionate burden"
  in GitHub's terms means. A few jobs a day doing real work is invisible.
- Make the repo look like a project: commit the outputs, keep a README, let the work
  land in the repo. That is literally what the ToS requires it to be.
- Never put secrets in a public repo. Use Settings -> Secrets -> Actions.

---

## B. Google Cloud Shell — already available, nothing to sign up for

Any Google account gets it. `https://shell.cloud.google.com`.
50 hours/week, 5 GB persistent home, no card, no project required for basic shell use.

---

## C. Azure for Students — the only path to a real 24/7 VM with no card

- `https://azure.microsoft.com/en-us/free/students/`
- **No credit card required.** Requires a school email address (`.edu` or equivalent)
  and student verification.
- Gives $100 credit plus 12 months of free services, including 750 h/month each of
  B1s / B2pts v2 / B2ats v2. A B2ats v2 is 2 vCPU / 8 GB — the closest thing to a
  permanent Neo box for $0.
- If any friend or family member has a current school email, this is the single best
  free compute available and it runs 24/7 without expiring every 6 hours.

---

## D. Oracle Always Free — the permanent 4-core box, blocked only by a card

- `https://www.oracle.com/cloud/free/`
- 4 Ampere ARM cores, 24 GB RAM, 200 GB block volume, 10 TB egress, forever, $0.
- **Requires a credit or debit card at signup.** Their FAQ rejects prepaid, single-use
  and virtual cards. A normal bank debit card works.
- This is the endgame if a debit card ever exists. Nothing else free matches it.
