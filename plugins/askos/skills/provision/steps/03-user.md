# Step 3: The Supabase user

**What this step does:** Finds or creates the `auth.users` record for the person who owns this company, so the company row has a real owner and step 5 has a real user to grant a role to.

**Inputs:** `company_name`, `entity`, `mode`, and `company_id` when in repair mode.

**Output:** `user_id` (uuid), `user_email`, and `user_created` (true if this run made the user, false if it reused an existing one).

---

## The hard rule, VERBATIM, NEVER PARAPHRASED

> "I must NEVER resolve a user by recency. I never read, select, or fall back to 'the newest row in auth.users'. Not as a convenience, not as a fallback, not when the lookup fails."

> "I resolve a user by exact email address only. If no user exists for that exact email, I create one or invite one. If I cannot do either, I stop and say so."

The old `add-company` skill read the newest `auth.users` row and attached the company to it. That silently attributed every new client to whoever happened to sign up last, and the damage is invisible until someone opens a client account and sees another client's data. This rule is why `lib/supabase.md` exists.

---

## Step 3a: Ask who owns this company

Two questions, one at a time.

> "Who is the main person at **Funnelista**? First and last name."

Wait, then:

> "What is their email address? This becomes their login, so it has to be the address they actually use."

Wait. Do not accept a placeholder, a shared alias like `info@`, or an address the user is guessing at. If they are not sure, stop and say the run can resume once they know it. A wrong email here creates a user nobody can sign in as.

## Step 3b: Look the email up

```sql
select id, email, created_at, last_sign_in_at
from auth.users
where lower(email) = lower($1)
limit 2;
```

Three outcomes.

**One row.** Reuse it, and say so out loud. Do not do this quietly:

> "That email already has a Supabase user, created 4 February 2026. I am reusing user id `8f2c...` rather than creating a second one. The same person can own more than one company."

Set `user_created = false` and go to step 3d.

**Two rows.** Two users share an email, which should be impossible. Stop, show both ids and creation dates, and ask which one to use. Do not pick.

**Zero rows.** Go to step 3c.

## Step 3c: Create or invite

Ask one question:

> "No account yet for that address. Type **invite** to send them a Supabase invite email so they set their own password, or **create** to make the account now without sending anything."

**invite** calls the auth admin invite endpoint:

```
POST https://qaeszeiaixsrmxnisexy.supabase.co/auth/v1/invite
Authorization: Bearer <service role key>
apikey: <service role key>
{ "email": "<email>", "data": { "full_name": "<name>", "entity": "<ENTITY>" } }
```

**create** calls the admin users endpoint:

```
POST https://qaeszeiaixsrmxnisexy.supabase.co/auth/v1/admin/users
Authorization: Bearer <service role key>
apikey: <service role key>
{ "email": "<email>", "email_confirm": true,
  "user_metadata": { "full_name": "<name>", "entity": "<ENTITY>" } }
```

Both return the created user. Take `id` from the response body, not from a follow up query ordered by time.

Set `user_created = true`.

## The service role key

This call needs the Supabase service role key. Per `lib/supabase.md`, read it from the secret store by name. Never ask the user to paste a key into the chat, and never write it anywhere.

If the key is not available, stop and name it exactly:

> "I need the Supabase service role key to create a user, and it is not in the secret store. Add it as `SUPABASE_SERVICE_ROLE_KEY`, then type **retry**."

Everything before this point is read only, so stopping here costs nothing.

## Step 3d: Handle the race

If **create** returns an error saying the email is already registered, that means the lookup in 3b raced with another process. Re-run the 3b query and reuse the id it returns. Do not retry the create, and do not append a suffix to the email to force it through.

---

## Idempotency

Running this step twice with the same email returns the same `user_id` both times, because the lookup in 3b comes first and always wins. The second run reports `user_created = false`. No second user is ever made for an address that already has one.

## Handing back

Return `user_id`, `user_email`, and `user_created` to the router. The router loads `04-company.md` next.
