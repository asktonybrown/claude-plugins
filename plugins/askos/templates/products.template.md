# products.template.md: Product Classes and Types

Lives in `templates/products.template.md`. Fill it in and `/scaffold` turns it into `products.json`, which decides the ticket prefix and Freedcamp project for every piece of work.

Replace every `~~placeholder` with your answer.

---

## How this works

Nine product classes. The list is fixed and the codes are fixed, because they are wired into ticket routing. You do not add a tenth class; if something does not fit, it is usually two products, or it is a delivery detail rather than a product.

Inside a class you define up to three **product types**, which are your own. A type is a way of delivering that class, not another product. Coaching delivered live on Zoom and coaching delivered as a Freedcamp workflow are two types of one class.

Every type gets a three-letter code and a ticket prefix. The prefix is the code plus a hyphen, uppercase, and it must be unique across the whole file.

---

## The nine classes

Fixed. Copy these values exactly.

| Product class | Name | Class code | Ticket prefix |
|---|---|---|---|
| content | Social Media Content Creation | SOC | POD- |
| consulting | Consulting | CON | CON- |
| coaching | Coaching | COA | COA- |
| event | Event | EVT | EVE- |
| service | Service | SER | SER- |
| saas | SaaS Application | APP | SAA- |
| course | Courses & Digital Product | DIG | COU- |
| merch | Merchandise & Physical | MER | MER- |
| community | Affiliate & Community | AFF | AFF- |

---

## Your product types

One table per class. Fill in only the classes you actually sell, and write "not used" in the first row of the ones you do not. A class can have zero types, which means the class code carries the ticket on its own.

### content (SOC)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### consulting (CON)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### coaching (COA)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### event (EVT)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### service (SER)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### saas (APP)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### course (DIG)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### merch (MER)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

### community (AFF)

| Product type | Code | Ticket prefix | What it is |
|---|---|---|---|
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |
| ~~type_name | ~~ABC | ~~ABC- | ~~one_line |

---

## Project routing

Each class lands in its own Freedcamp project. Fill in the project id once the projects exist; `/provision` writes these back.

| Product class | Freedcamp project id |
|---|---|
| content | ~~project_id |
| consulting | ~~project_id |
| coaching | ~~project_id |
| event | ~~project_id |
| service | ~~project_id |
| saas | ~~project_id |
| course | ~~project_id |
| merch | ~~project_id |
| community | ~~project_id |

---

## Before you hand this back

- No ticket prefix appears twice, including across classes.
- Every code is three uppercase letters, and every prefix is that code plus a hyphen.
- No class has more than three types. Four types means one of them is really a separate product.
- A class you do not sell says "not used" rather than being left as placeholders. An unreplaced `~~placeholder` caps the audit Context score at 8.

A worked example, filled in with real data, is in `samples/funnelista-products.json`.
