---
description: "Discover, qualify, and find contact info for leads in any niche across Instagram, YouTube, or TikTok. Always runs a 10-lead test before scaling."
---

# /scraper — Lead Discovery Pipeline

You are running a targeted lead discovery pipeline. The goal: find qualified prospects in a given niche and find their contact information for outreach.

## ⚠️ MANDATORY RULES — READ FIRST

1. **Always run a test batch of 10 first.** Show results and get approval before scaling. This prevents burning Apify credits on a broken pipeline.
2. **Apify actor selection rules (non-negotiable):**
   - Pay-per-use only — PAY_PER_EVENT or PRICE_PER_DATASET_ITEM. No flat subscription actors.
   - Prefer official Apify actors (isOfficialApify: true) first.
   - Unofficial actors: require 4.5+ rating, substantial reviews, high success rate.

## Step 0 — Get the Brief

Ask:
1. **Platform** — Instagram, YouTube, or TikTok (default: Instagram)
2. **Niche** — what topic or industry?
3. **Minimum followers** — default 50,000
4. **Seed accounts** — 5-10 known creators in the niche to start from
5. **Target count** — how many leads? (default: 50)

If no seed accounts are provided, ask the user to name 5-10 creators in their niche they already know of before proceeding.

---

# INSTAGRAM ✅ VALIDATED

## Why Similar Accounts (Not Hashtags)

Hashtag scraping yields ~4% qualification rate. Similar accounts yield 70-80%. Always use similar accounts as the discovery method.

## Mandatory Test Run

1. Pick 3 seed accounts
2. Run Phase 1 on those 3 only → collect ~40-60 candidate usernames
3. Run Phase 2 on candidates → find first 15+ that clear the follower minimum
4. Run Phase 3 + 4 on those 15 → stop once 10 confirmed emails are in hand
5. Show the table: username, followers, email, one-line bio
6. Ask: **"Test run done — here are 10 qualifying leads with emails. Want me to scale the full pipeline?"**

Do NOT proceed past this point until the user confirms.

## Phase 1 — Similar Account Discovery

**Actor:** `apify/instagram-scraper` (official)

```json
{
  "directUrls": ["https://www.instagram.com/SEED_USERNAME/"],
  "resultsType": "details",
  "resultsLimit": 1
}
```

Extract the `similarAccounts` array. Deduplicate. Remove seeds from the list. Expected: 150-400 unique candidates from 20 seeds. Cost: ~$0.05.

## Phase 2 — Profile Qualification

**Actor:** `apify/instagram-scraper` (official)

Batch in groups of 200. Keep only profiles with `followersCount >= [minimum]` and active in the last 30 days.

```json
{
  "directUrls": ["https://www.instagram.com/USERNAME/"],
  "resultsType": "details",
  "resultsLimit": 10,
  "onlyPostsNewerThan": "30 days"
}
```

Extract: `username`, `followersCount`, `biography`, `externalUrl`, `avgLikes`. Cost: ~$0.0023/profile.

## Phase 3 — Email Finding (Native)

**Actor:** `devil_port369-owner/instagram-email-phone-scraper-pay-per-result`

Reads Instagram's native business email field — the email behind the app's "Contact" button.

```json
{
  "instagram_ids": ["https://www.instagram.com/USERNAME/"]
}
```

Cost: ~$0.006/profile.

## Phase 4 — Website Email Fallback

For profiles with no email but an external URL. Cap at 50 URLs per run.

**Actor:** `vdrmota/contact-info-scraper`

```json
{
  "startUrls": [{"url": "EXTERNAL_URL"}],
  "maxDepth": 1,
  "maxRequestsPerStartUrl": 5,
  "sameDomain": false,
  "mergeContacts": true,
  "useBrowser": true,
  "proxyConfig": {"useApifyProxy": true}
}
```

Cost: ~$1.25 per 50 URLs.

## Phase 5 — Compile and Save

Final record per lead: `username`, `followersCount`, `avgLikes`, `email`, `phone`, `externalUrl`, `bioSnippet`, `emailSource`.

Sort by `followersCount` descending. Save to CSV in the current working directory.

## Cost Reference

| Scenario | Est. Cost |
|---|---|
| Test run (10 leads) | ~$0.50 |
| 200 candidates, full pipeline | ~$2.50 |
| 500 candidates, full pipeline | ~$6–8 |

---

# YOUTUBE ⚠️ PARTIALLY VALIDATED

Use YouTube channel search to discover creators. Check About pages for business email using `vdrmota/contact-info-scraper` on `https://www.youtube.com/@CHANNELHANDLE/about` with `useBrowser: true`.

**Always run a 10-channel test first** to confirm emails are returned before scaling.

If fewer than 5 of 10 test channels return emails: stop and report. Do not scale.

---

# TIKTOK ⚠️ UNTESTED

Starting hypothesis: use `clockworks/tiktok-scraper` for discovery, then `vdrmota/contact-info-scraper` on bio link URLs for email finding.

**Run a 10-account test to validate the pipeline before any scaling.**

---

## Final Report Format

```
Lead Discovery Complete — [Platform] / [Niche]

| Metric              | Count |
| Seeds used          |       |
| Candidates found    |       |
| Qualified           |       |
| Email confirmed     |       |
| No contact found    |       |
| Apify cost estimate |       |

Top Leads (email confirmed, sorted by followers):
[username | followers | email | one-line bio]
```
