# Step 5: Membership and role

**What this step does:** Writes the `company_members` row that links the user from step 3 to the company from step 4, with a role the user chose out loud.

**Inputs:** `company_id`, `user_id`, `user_email`, and the contact's name.

**Output:** A confirmed `company_members` row, and the `role` that was set.

---

## Why this step is not optional

The old `add-company` skill never wrote this row at all. That is the single largest cause of the "it worked yesterday" tickets.

**Row-level security has nothing to authorize against without it.** The policies on the client tables all resolve through `company_members`. No row means every policy evaluates to false, so the client signs in successfully, sees an empty app, and reports that their data is gone. Nothing is gone. There is simply no row saying they are allowed to look at it. Every downstream skill that resolves a company then fails its membership check per `lib/supabase.md` and stops, which reads like a dozen separate broken skills rather than one missing row.

## Why the role must be asked, not defaulted

`company_members.role` has a default of `viewer` and a check constraint allowing exactly `owner`, `editor`, or `viewer`.

Taking the default is worse than asking. A client owner who lands on `viewer` can sign in, can see their data, and cannot change any of it. Every write fails with a permission error. Those errors do not say "your role is viewer"; they surface as save failures, silent no-ops, and blank confirmation screens. The client files a bug report, someone spends an afternoon reading application logs, and the answer is one word in one column.

So ask. Every time. Even when the answer is obvious.

---

## Step 5a: Check what is already there

```sql
select user_id, role, created_at from company_members where company_id = $1;
```

If a row already exists for this `user_id`, report it and ask before changing anything:

> "<email> is already a member of **Funnelista** as **editor**, since 4 February.
> Type **keep** to leave it, or type **owner**, **editor**, or **viewer** to change it."

## Step 5b: Ask for the role

> "What role should <name> have on **Funnelista**?
> **owner** can change everything, including billing and other people's access.
> **editor** can create and change work, but not manage access.
> **viewer** can look and nothing else.
> For the person whose business this is, the answer is almost always **owner**.
> Type **owner**, **editor**, or **viewer**."

Wait for one of the three literal words. Do not accept a shrug, do not accept "whatever you think", and do not fill it in yourself. If the user says they are not sure, explain the viewer failure mode above in one sentence and ask again.

## Step 5c: Write it

```sql
insert into company_members (company_id, user_id, role)
values ($1, $2, $3)
on conflict (company_id, user_id) do update
  set role = excluded.role
returning company_id, user_id, role, created_at;
```

The primary key is `(company_id, user_id)`, so the conflict clause makes this an upsert. A second run with the same role changes nothing; a second run with a different role updates it, which is the behavior repair mode needs.

## Step 5d: Verify by reading back

Do not trust the returning clause alone. Read it again:

```sql
select role from company_members where company_id = $1 and user_id = $2;
```

Zero rows here means the insert was rolled back or the user id does not exist in `auth.users`, since `user_id` is a foreign key onto it. Stop and say which.

## Step 5e: Anyone else

Ask once, then move on:

> "Anyone else need access to **Funnelista** right now? Give me a name and email, or type **none**."

For each extra person, run step 3's lookup logic to resolve their `auth.users` id by exact email, then repeat 5b through 5d. The rule from step 3 applies unchanged: resolve by email, never by recency.

Do not turn this into an open loop. Ask once. More people can be added later by re-running provision in repair mode.

---

## Idempotency

The upsert converges. Running this step twice with the same answers leaves exactly one row per person, with the role from the most recent run.

## Handing back

Return the `role` and the member count to the router. The router loads `06-drive.md` next.
