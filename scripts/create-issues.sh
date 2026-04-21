#!/bin/bash
# Run this AFTER creating the GitHub repo and installing the `gh` CLI.
# Usage: ./scripts/create-issues.sh owner/repo
#
# This creates one issue per state that needs records-request (rr) data,
# plus issues for the 3 states flagged for primary-source verification.
# Contributors can claim issues and submit PRs against src/data/states.js.

REPO="${1:?Usage: $0 owner/repo}"

echo "Creating labels..."
gh label create "state-data" --repo "$REPO" --color "0E8A16" --description "State-specific legal data" --force
gh label create "records-request" --repo "$REPO" --color "1D76DB" --description "Records-request procedure needs adding/verifying" --force
gh label create "hide-yourself" --repo "$REPO" --color "D93F0B" --description "Data broker opt-out link issue" --force
gh label create "good first issue" --repo "$REPO" --color "7057FF" --description "Easy task for first-time contributors" --force
gh label create "needs-attorney" --repo "$REPO" --color "B60205" --description "Needs legal expertise to verify" --force
gh label create "letter-template" --repo "$REPO" --color "FBCA04" --description "Generated letter needs state-specific fix" --force
gh label create "needs-verification" --repo "$REPO" --color "F9D0C4" --description "Data staged but not verified against current source" --force
gh label create "high-priority" --repo "$REPO" --color "B60205" --description "Critical or time-sensitive" --force

echo ""
echo "Creating state records-request issues..."

# States that DO NOT have rr data yet (need full records-request research)
MISSING_RR=(
  "Alabama" "Alaska" "Arizona" "Arkansas" "Colorado" "Connecticut" "Delaware"
  "Georgia" "Hawaii" "Idaho" "Indiana" "Iowa" "Kansas" "Kentucky"
  "Louisiana" "Maine" "Minnesota" "Mississippi" "Missouri" "Montana"
  "Nebraska" "Nevada" "New Hampshire" "New Mexico" "North Carolina"
  "North Dakota" "Oklahoma" "Oregon" "Rhode Island" "South Carolina"
  "South Dakota" "Tennessee" "Utah" "Vermont" "Virginia"
  "Washington" "West Virginia" "Wisconsin" "Wyoming"
)

for STATE in "${MISSING_RR[@]}"; do
  echo "  Creating: $STATE (records-request)"
  gh issue create --repo "$REPO" \
    --title "[${STATE}] Add records-request procedures" \
    --label "state-data,records-request,good first issue" \
    --body "## What's needed

Add the \`rr\` (records-request) sub-object to ${STATE}'s entry in \`src/data/states.js\`.

## How to do it

1. Visit the ${STATE} child welfare agency's website
2. Find their records-request page (search for \"request records\" or \"FOIA\")
3. Fill in these fields:
   - \`authority\` — which statute governs records access?
   - \`responseDays\` / \`responseDaysType\` — how long do they have to respond?
   - \`formRequired\` / \`formUrl\` — is there a specific intake form?
   - \`idRequired\` — do they need photo ID?
   - \`thirdParty\` — can a non-subject request? (yes/no/limited/court_order)
   - \`submitMethods\` / \`submitEmail\` / \`submitPortal\` — how to submit?
4. Set \`verified: true\` and add your source URL in \`source\`
5. Submit a PR

## Schema reference

See the top of \`src/data/states.js\` for the full field documentation.

## Don't have the expertise?

Even partial info helps. If you live in ${STATE} and have requested your own records, tell us what the agency required — open a \"Records experience\" issue instead."
done

echo ""
echo "Creating priority verification issues..."

# States with known data conflicts or critical pending verification
gh issue create --repo "$REPO" \
  --title "[Mississippi] URGENT: Resolve SOL data conflict" \
  --label "state-data,needs-attorney,high-priority" \
  --body "## The problem

Our data and CHILD USA's SOL Tracker disagree on whether Mississippi has an active revival/lookback window.

- **Our prior data** claimed an active 2024-2027 revival window
- **CHILD USA (April 2026)** lists Mississippi as having NO active revival window, and notes HB 486 died in committee Feb 2025

## What's needed

Someone needs to check the actual Mississippi Code and determine which source is correct. A survivor planning around the wrong answer could miss a filing deadline.

## Current state

The site currently shows a \"DATA CONFLICT\" warning and tells users not to rely on this entry. This is marked \`cf: \"low\"\` in the data.

## How to verify

Check the Mississippi Code for any 2024 CSA revival/lookback legislation. If you're an attorney in Mississippi or have access to Westlaw, this is a 10-minute task."

gh issue create --repo "$REPO" \
  --title "[Texas] Verify SB 2798 civil SOL details" \
  --label "state-data,needs-attorney,needs-verification" \
  --body "## The problem

Our prior data incorrectly stated Texas eliminated the civil SOL for CSA. Based on CHILD USA's tracker, SB 2798 (2025) extended the civil SOL to 20 years from age 18 (until age 38) and eliminated the CRIMINAL SOL — but did not eliminate the civil SOL.

## What's needed

Primary-source confirmation against the actual text of Texas SB 2798 (enrolled version). Specifically: what exactly does it do to the civil SOL, for which offenses, for which victim ages, effective when?

## Current state

The site now says the civil SOL was extended to age 38, with a flag noting the prior version was incorrect."

gh issue create --repo "$REPO" \
  --title "[Indiana] Verify BSA revival window status (open vs closed)" \
  --label "state-data,needs-verification" \
  --body "## The problem

Our prior data said the BSA revival window closed July 2025. CHILD USA's April 2026 tracker lists it as currently open, and notes HB 1529 would extend it to July 2026.

## What's needed

Confirm the current status of Indiana's BSA/federally-chartered-org revival window. Is it open or closed as of today?

## Current state

The site currently flags this as uncertain and tells users to verify with an attorney."

echo ""
echo "Done. $(echo ${#MISSING_RR[@]}) state issues + 3 priority issues created."
echo "Add any additional issues manually as needed."
