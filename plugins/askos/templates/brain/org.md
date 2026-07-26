# org.md: Who Owns What

Lives in `brain/org.md`. Stage 6 Staff reads it before writing a single job description, and every escalation decision routes through it.

Replace every `~~placeholder` with your answer.

---

## How to use this file

askOS ships a fixed department structure: 8 departments, 3 teams each. Do not rename or renumber them. The codes are used in ticket prefixes, Drive paths, and agent names, so changing one breaks routing.

A solo operator still fills in all 24 rows. Most will say "me" or "not staffed yet." That is the point: the empty rows are the hiring plan and the automation backlog.

---

## People

<!-- projected from company_members where company_id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Name | Email | Role | Added |
|---|---|---|---|
| ~~projected_name | ~~projected_email | ~~projected_role | ~~projected_created_at |
| ~~projected_name | ~~projected_email | ~~projected_role | ~~projected_created_at |

<!-- end projected block -->

A person missing here who works in the business means they were never added to `company_members`. Fix it with `/provision` in repair mode, not by typing a row in above.

---

## Departments and teams

### IT (IT)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Help Desk | HLP | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Systems/Hosting | SYS | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Application Development | APP | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### RESEARCH (RES)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Market Research | MKR | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Keyword Research | KWR | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Competitive Research | CPR | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### OPERATIONS (OPS)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Customer Support | CSP | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Offers | OFR | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Service Delivery | SVD | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### MARKETING (MKT)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Email/Cold Outreach | ECO | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Funnel/Automations | FNA | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Website/Framework | WEB | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### SALES/EVENTS (SLE)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Lead Generation/Appointment Setting | LGA | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Sales Consultations | SCN | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Events/Webinars | EVW | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### SOCIAL MEDIA (SOC)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Blogs/Articles/Audio Podcasts | BAP | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Social Planner | SOP | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Paid Ads | PAD | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### ADMINISTRATIVE (ADM)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Chief of Staff | COS | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Finance/Accounting | FIN | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Office Management | OFM | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

### LEADERSHIP (LDR)

| Team | Code | Human owner | AI agent | Status |
|---|---|---|---|---|
| Executive/Legal | EXL | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Business Development | BDV | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |
| Special Projects | SPJ | ~~name_or_me | ~~agent_name_or_none | ~~staffed_or_gap |

---

## AI agent roster

One row per agent that actually exists and has run at least once. An agent you intend to build belongs in the backlog below, not here.

| Agent name | Department.Team | What it owns | Built by | Runs | Last validated |
|---|---|---|---|---|---|
| ~~agent_name | ~~DEPT.TEAM | ~~one_outcome_it_is_accountable_for | ~~wf_agent_build_or_manual | ~~schedule_or_on_demand | ~~date |
| ~~agent_name | ~~DEPT.TEAM | ~~one_outcome_it_is_accountable_for | ~~wf_agent_build_or_manual | ~~schedule_or_on_demand | ~~date |

**Agent backlog, not built yet:** ~~team_code, ~~team_code, ~~team_code

---

## Escalation routing

Where a thing goes when the owner cannot resolve it, or when an agent hits a rule it may not break.

| Trigger | Goes to | How fast |
|---|---|---|
| Customer complaint or refund request | ~~name | ~~same_day |
| Money out over ~~amount | ~~name | ~~before_it_happens |
| Anything legal, contractual, or press | ~~name | ~~before_it_happens |
| Site down, data loss, security event | ~~name | ~~immediately |
| Agent hit a rule it may not break | ~~name | ~~next_working_session |
| Nobody obviously owns it | ~~name | ~~weekly_review |

- **Default owner when the table does not cover it:** ~~name
- **Who covers when that person is away:** ~~name

The authority ladder that tells an agent what it may decide alone lives in `brain/ops.md`. This file says who, that file says how far.
