# How to contribute to getmyrecords.org

This site is maintained by a small team plus anyone on the internet who wants to help. If you're here, thank you.

## I'm not technical — how do I help?

The single most valuable thing you can do: **tell us what happened when you requested your records.** Which state, what the agency required, whether our generated letter worked or got rejected, and what you had to change.

Go to [getmyrecords.org/contribute](https://getmyrecords.org) and fill out the form. No GitHub account needed.

You can also:
- Report a broken data-broker opt-out link on the Hide Yourself page
- Correct a statute of limitations or agency address
- Flag a letter template that doesn't work in your state

## I'm an attorney or advocate

We especially need:
- **State-by-state verification** of civil SOL data, lookback windows, and records-request procedures
- **Review of letter templates** — do they meet your state's requirements?
- **Pro bono review** of the legal data in `src/data/states.js`

Open an issue or email via the site's feedback form. We'll credit you however you prefer (name, anonymous, org name).

## I'm a developer

### The codebase

- **React (CRA)** single-page app, all in `src/App.jsx`
- **State legal data** lives in `src/data/states.js` — this is the most-edited file
- **No backend** — everything runs client-side
- **Formspree** for form submissions
- **Anthropic API** (user's own key) for the AI analyzer

### What needs doing

Check the [Issues](../../issues) tab. Issues are labeled:

| Label | Meaning |
|---|---|
| `state-data` | State-specific legal data needs adding or correcting |
| `records-request` | A state's records-request procedures need verification |
| `hide-yourself` | Data broker opt-out URL needs fixing or a new broker needs adding |
| `good first issue` | Easy task, good for first-time contributors |
| `needs-attorney` | Needs someone with legal expertise to verify |
| `letter-template` | The generated letter needs state-specific improvements |
| `bug` | Something is broken |
| `enhancement` | New feature or improvement |

### How to submit a change

1. Fork the repo
2. Edit the relevant file (usually `src/data/states.js`)
3. Test locally: `npm install && npm start`
4. Submit a Pull Request with:
   - What you changed
   - Your source (state statute URL, agency website, personal experience)
   - Whether you verified it against current agency guidance

### The state data schema

Each state in `src/data/states.js` has two main sections:

**SOL data** (statute of limitations / legal deadlines):
- `sc` — civil SOL
- `sk` — criminal SOL
- `lk` — lookback/revival window status
- `cf` — confidence flag (`high` / `medium` / `low`)

**Records-request data** (`rr` sub-object):
- `authority` — the statute governing records access (NOT the SOL statute)
- `responseDays` / `responseDaysType` — how long the agency has to respond
- `formRequired` / `formUrl` — required intake form
- `idRequired` — whether photo ID is needed
- `thirdParty` — whether non-subjects can request (`yes` / `no` / `limited` / `court_order`)
- `submitMethods` / `submitEmail` / `submitPortal` — how to submit
- `verified` — has someone confirmed this against current agency guidance?

The full schema is documented at the top of `src/data/states.js`.

### What NOT to do

- Don't guess at legal data. If you're not sure, open an issue instead of submitting a wrong PR.
- Don't copy text from Privacy Guides, MuckRock, or CHILD USA verbatim. Paraphrase and cite.
- Don't add tracking, analytics, or third-party scripts. The site's privacy promise is absolute.

## Licensing

Code is licensed under MIT. Legal data content in `src/data/` is licensed under CC BY-SA 4.0. By contributing, you agree that your contribution is released under these licenses.
