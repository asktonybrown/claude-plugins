# org.md: Who Owns What

Lives in `brain/org.md`. Stage 6 Staff reads it before writing a single job description, and every escalation decision routes through it.

This is a filled example for a fictional client, Bright Harbor Studio: a three-person firm. Most rows say "Marin," and nineteen teams have no agent. That is what a real early-stage org file looks like, and the gaps are the roadmap.

Anything in `{{double braces}}` is illustrative and needs your real value.

---

## How to use this file

askOS ships a fixed department structure: 8 departments, 3 teams each. Do not rename or renumber them. The codes are used in ticket prefixes, Drive paths, and agent names, so changing one breaks routing.

---

## People

<!-- projected from company_members where company_id={{COMPANY_UUID - e.g. 7f3c1a20-9d84-4c17-b0e6-2a5db8c41e93}} at {{ISO_TIMESTAMP - e.g. 2026-07-14T09:12:04Z}}. Edit in Supabase, not here. -->

| Name | Email | Role | Added |
|---|---|---|---|
| Marin Vale | {{EMAIL - e.g. marin@brightharborstudio.com}} | owner | 2026-02-03 |
| Devon Okafor | {{EMAIL - e.g. devon@brightharborstudio.com}} | admin | 2026-02-09 |
| Priya Raman | {{EMAIL - e.g. priya@brightharborstudio.com}} | member | 2026-04-22 |

<!-- end projected block -->

A person missing here who works in the business means they were never added to `company_members`. Fix it with `/provision` in repair mode, not by typing a row in above.

---

## Departments and teams

### IT (IT)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Help Desk | HLP | Marin | none | gap |
| Systems/Hosting | SYS | {{CONTRACTOR - e.g. outsourced to a managed host}} | none | staffed |
| Application Development | APP | Marin | none | gap |

### RESEARCH (RES)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Market Research | MKR | Marin | Harbor Scout | staffed |
| Keyword Research | KWR | Marin | none | gap |
| Competitive Research | CPR | Marin | Harbor Scout | staffed |

### OPERATIONS (OPS)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Customer Support | CSP | Devon | none | gap |
| Offers | OFR | Marin | none | staffed |
| Service Delivery | SVD | Marin | Recap Writer | staffed |

### MARKETING (MKT)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Email/Cold Outreach | ECO | Marin | none | gap |
| Funnel/Automations | FNA | Devon | none | gap |
| Website/Framework | WEB | Priya | none | staffed |

### SALES/EVENTS (SLE)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Lead Generation/Appointment Setting | LGA | Marin | none | gap |
| Sales Consultations | SCN | Marin | Proposal Drafter | staffed |
| Events/Webinars | EVW | Devon | none | staffed |

### SOCIAL MEDIA (SOC)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Blogs/Articles/Audio Podcasts | BAP | Marin | none | gap |
| Social Planner | SOP | Priya | none | gap |
| Paid Ads | PAD | nobody | none | gap |

### ADMINISTRATIVE (ADM)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Chief of Staff | COS | Devon | Morning Brief | staffed |
| Finance/Accounting | FIN | {{BOOKKEEPER - e.g. an external bookkeeper, monthly}} | none | staffed |
| Office Management | OFM | Devon | none | staffed |

### LEADERSHIP (LDR)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Executive/Legal | EXL | Marin | none | staffed |
| Business Development | BDV | Marin | none | gap |
| Special Projects | SPJ | Marin | none | gap |

---

## AI agent roster

One row per agent that actually exists and has run at least once.

| Agent name | Department.Team | What it owns | Built by | Runs | Last validated |
|---|---|---|---|---|---|
| Morning Brief | ADM.COS | The 6:15 a.m. brief is on my screen before I open email | plugin skill | weekdays 6:15 a.m. | 2026-07-10 |
| Recap Writer | OPS.SVD | Every client session has a recap in their folder within 2 hours | wf-agent-build | on demand after a session | 2026-07-08 |
| Proposal Drafter | SLE.SCN | A first-draft proposal exists within one day of a discovery call | wf-agent-build | on demand | 2026-06-27 |
| Harbor Scout | RES.MKR | A monthly note on what our niche is complaining about publicly | wf-agent-build | first Monday, monthly | 2026-07-06 |

**Agent backlog, not built yet:** CSP for repeat support questions, ECO for follow-up sequences, BAP for turning recaps into posts.

---

## Escalation routing

| Trigger | Goes to | How fast |
|---|---|---|
| Customer complaint or refund request | Marin | same day |
| Money out over $500 | Marin | before it happens |
| Anything legal, contractual, or press | Marin | before it happens |
| Site down, data loss, security event | Marin, then the managed host | immediately |
| Agent hit a rule it may not break | Devon, escalating to Marin if unresolved by end of day | next working session |
| Nobody obviously owns it | Devon | weekly review, Friday |

- **Default owner when the table does not cover it:** Marin
- **Who covers when that person is away:** Devon, with a $250 spend ceiling and no authority to sign anything

The authority ladder that tells an agent what it may decide alone lives in `brain/ops.md`. This file says who, that file says how far.
