# org.template.md: Your Department Structure

Lives in `templates/org.template.md`. Fill it in and `/scaffold` turns it into `org.json`, which drives ticket codes, Drive folder names, and agent naming.

Replace every `~~placeholder` with your answer.

---

## How this works

Eight departments, three teams each. Twenty-four boxes, no more and no fewer. The shape is fixed on purpose: it is what makes one client's board readable to someone who has only seen another client's board.

Codes are three letters, uppercase, unique across the whole file. A code is permanent once work exists under it, because renaming one orphans every ticket, folder, and agent that used it.

You are filling in the names. You are not inventing new columns.

---

## Your structure

| # | Department | Dept code | Team 1 | Code | Team 2 | Code | Team 3 | Code |
|---|---|---|---|---|---|---|---|---|
| 1 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 2 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 3 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 4 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 5 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 6 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 7 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |
| 8 | ~~department | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC | ~~team | ~~ABC |

---

## The askOS default

Most clients should copy this exactly and change nothing. It is the structure `brain/org.md` already assumes, and deviating from it means every stage 6 skill has to be told about your version.

| # | Department | Dept code | Team 1 | Code | Team 2 | Code | Team 3 | Code |
|---|---|---|---|---|---|---|---|---|
| 1 | IT | IT | Help Desk | HLP | Systems/Hosting | SYS | Application Development | APP |
| 2 | RESEARCH | RES | Market Research | MKR | Keyword Research | KWR | Competitive Research | CPR |
| 3 | OPERATIONS | OPS | Customer Support | CSP | Offers | OFR | Service Delivery | SVD |
| 4 | MARKETING | MKT | Email/Cold Outreach | ECO | Funnel/Automations | FNA | Website/Framework | WEB |
| 5 | SALES/EVENTS | SLE | Lead Generation/Appointment Setting | LGA | Sales Consultations | SCN | Events/Webinars | EVW |
| 6 | SOCIAL MEDIA | SOC | Blogs/Articles/Audio Podcasts | BAP | Social Planner | SOP | Paid Ads | PAD |
| 7 | ADMINISTRATIVE | ADM | Chief of Staff | COS | Finance/Accounting | FIN | Office Management | OFM |
| 8 | LEADERSHIP | LDR | Executive/Legal | EXL | Business Development | BDV | Special Projects | SPJ |

A worked example, filled in with real data, is in `samples/funnelista-org.json`.

---

## Before you hand this back

- Every department has exactly three teams, even the ones where you are the only person.
- Every code is three uppercase letters.
- No code appears twice anywhere in the table.
- A department you genuinely do not have still gets named. Write the department you would have, and leave the owner blank in `brain/org.md`. An empty owner is a hiring plan; a missing department is a blind spot.
