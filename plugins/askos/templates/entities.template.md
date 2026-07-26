# entities.template.md: Your Entities and What Each One Sells

Lives in `templates/entities.template.md`. Fill it in and `/scaffold` turns it into `entities.json`, which becomes rows in `companies` and `brands`.

Replace every `~~placeholder` with your answer.

---

## How this works

An entity is a business, brand, or property that sells something under its own name. One entity per table below. Most people have one. Some have twelve.

Every entity gets a three-letter code, uppercase, unique. The code is the key everything else resolves through: Drive folders, ticket prefixes, Freedcamp projects, Supabase rows. Choose it once and never change it.

Product `type` must be one of the nine classes in `templates/products.template.md`. Spelling matters, because that word selects the ticket prefix and the project the work lands in.

Price can be a number, a string like `$7/m`, the word `lead` for a free lead magnet, or blank if it is not priced yet. Blank is fine. Wrong is not.

---

## Entity 1

| Field | Value |
|---|---|
| Code | ~~ABC |
| Name | ~~entity_name |
| What it is, in one line | ~~one_line |
| Website | ~~url_or_none |
| Status | ~~active_or_dormant_or_planned |

| Product class | Product name | Price |
|---|---|---|
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |

---

## Entity 2

| Field | Value |
|---|---|
| Code | ~~ABC |
| Name | ~~entity_name |
| What it is, in one line | ~~one_line |
| Website | ~~url_or_none |
| Status | ~~active_or_dormant_or_planned |

| Product class | Product name | Price |
|---|---|---|
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |

---

## Entity 3

| Field | Value |
|---|---|
| Code | ~~ABC |
| Name | ~~entity_name |
| What it is, in one line | ~~one_line |
| Website | ~~url_or_none |
| Status | ~~active_or_dormant_or_planned |

| Product class | Product name | Price |
|---|---|---|
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |
| ~~class | ~~product_name | ~~price |

Copy the block above for each additional entity. Keep the heading numbering sequential.

---

## Summary

One row per entity. Fill this in last, as a check that the blocks above agree with each other.

| Code | Entity | Products | Primary class | Active |
|---|---|---|---|---|
| ~~ABC | ~~name | ~~count | ~~class | ~~yes_or_no |
| ~~ABC | ~~name | ~~count | ~~class | ~~yes_or_no |
| ~~ABC | ~~name | ~~count | ~~class | ~~yes_or_no |

---

## Before you hand this back

- Every code is three uppercase letters and appears exactly once.
- Every product class is one of the nine in `templates/products.template.md`, spelled the same way.
- An entity with no products still gets a block. That is a real answer, and it tells `/level-up` there is a brand with nothing to sell.
- An entity you plan to launch is marked `planned`, not `active`. Provisioning a planned entity creates real folders and real projects for a business that does not exist yet.

A worked example, filled in with real data, is in `samples/funnelista-entities.json`.
