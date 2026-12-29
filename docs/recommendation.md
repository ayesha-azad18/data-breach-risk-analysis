# What should healthcare organizations fix first?

**Short answer:** protect network servers from hacking first, then email, then access to patient information.

**Based on:** 8,203 breach reports published by HHS, from October 2009 to November 2026. The risk scores use the 3,763 reports from 2022 onward, so they reflect recent risk.

## What the data shows

- **Hacking is now the main cause.** It made up 4% of reports in 2010 and 85% in 2026. Theft and loss fell from 72% to under 1%.
- **Hacking also affects the most people.** The typical (median) hacking breach affected 8,071 people, compared with 1,722 for unauthorized access.
- **Servers are the biggest target.** Hacked network servers account for 60% of reports since 2022.

## Top risks and what to do

Risk score = number of reports × median people affected.

| Priority | Risk | Reports | Median people | Risk score | Controls to put in place |
|---|---|---|---|---|---|
| 1 | Hacking of network servers | 2,247 | 12,060 | 27.1 million | Fast patching, multi-factor authentication (MFA) for remote and admin access, network segmentation, monitoring, tested offline backups |
| 2 | Hacking of email | 675 | 3,848 | 2.6 million | MFA on every mailbox, phishing filters and training, less patient data kept in email |
| 3 | Hacking of electronic medical records | 53 | 14,984 | 0.8 million | MFA, least-privilege access, audit log alerts, vendor access reviews |
| 4 | Unauthorized access on network servers | 137 | 3,086 | 0.4 million | Regular access reviews, prompt removal of old accounts, checks for exposed or misconfigured systems |

Hacking that involved multiple locations scored 0.7 million. It isn't ranked because it has no single place to fix, but the controls for priorities 1 to 3 cover it.

**Start with** MFA, patching and tested backups. They address the highest-scoring risk, and MFA helps with the top three.

## Does the answer hold up?

Using the average instead of the median, hacked servers still rank first. Unauthorized access on servers moves up to second, because a few very large breaches raise its average. The first priority is solid; the order below it is less certain.

## Limits

- The data only covers healthcare breaches affecting 500 or more people.
- One breach accounts for 17% of all people affected, and the ten largest for 37%. That is why the score uses the median.
- Totals count people once per breach, so the same person can be counted many times.
- Recent cases may still be under investigation, and their numbers can change. 2026 is a partial year.
- "Hacking/IT Incident" is a broad label. It doesn't say whether a breach involved ransomware, phishing or something else, so the controls are based on general security practice and are not proven by this data.
- The score measures past reports. It does not predict any one organization's risk.
