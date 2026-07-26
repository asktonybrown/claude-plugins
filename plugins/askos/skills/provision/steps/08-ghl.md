# Step 8: GoHighLevel location

**What this step does:** Records the client's GoHighLevel sub-account id, if they have one, and sets whether GHL features are switched on for them.

**Inputs:** `company_id`, `company_name`, `user_email`.

**Output:** `companies.ghl_location_id` and `companies.ghl_enabled`, or a recorded decline. `companies.ghl_api_key` is never written.

---

## The hard rule, VERBATIM, NEVER PARAPHRASED

> "I must NEVER write `companies.ghl_api_key` from this skill. That column is plaintext, readable by anything with a row read, and backed up in the clear. I leave it null."

> "If a user offers me a GHL API key, I do not store it, do not echo it back, and do not put it in a note, a comment, or the provisioning state. I tell them the key belongs in the secret store and I name the key it should be stored under."

The location id is an identifier and is safe in a column. The API key is a credential and is not. `lib/supabase.md` covers the general rule; this step restates it because this is the one place in askOS where a key is most likely to be pasted.

---

## Step 8a: Read the current state

```sql
select ghl_location_id, ghl_enabled,
       provisioning_state -> 'ghl' as ghl_state
from companies where id = $1;
```

- Location id set: report it and skip to the handoff.
- State says `declined: true`: do not ask again.
  > "GHL was declined for **Funnelista** on 3 April. Type **ghl** if that has changed, otherwise I will move on."
- Neither: ask.

## Step 8b: Ask

> "Does **Funnelista** have a GoHighLevel sub-account? Paste the location id, or type **no**."

A GHL location id is a short alphanumeric string, roughly 20 characters, no dashes. If what comes back looks like a URL, pull the id out of `/location/<id>/` and read it back for confirmation before writing.

**If what comes back looks like an API key**, meaning it is long, or starts with `eyJ`, or the user calls it a key or a token: stop, do not write it, and say

> "That is an API key, not a location id. I am not storing it. Put it in the secret store as `GHL_API_KEY_FNL` and give me the location id instead, which is the short string in the sub-account URL."

## Step 8c: Ask whether to switch it on

Only after a location id is confirmed:

> "Turn GHL features on for **Funnelista** now? They stay off until the API key is in the secret store, so if it is not there yet, type **later**. Type **enable** or **later**."

`ghl_enabled` is a boolean with a default of false and a not null constraint. Write `true` only on **enable**.

Recording the id with `ghl_enabled = false` is a normal, useful state. It means the account is known and the integration is not live yet.

## Step 8d: Write it

```sql
update companies set
  ghl_location_id    = $2,
  ghl_enabled        = $3,
  provisioning_state = provisioning_state
                       || jsonb_build_object('ghl', jsonb_build_object(
                            'declined', false, 'set_at', now(),
                            'key_ref', $4)),
  updated_at         = now()
where id = $1
returning ghl_location_id, ghl_enabled;
```

`$4` is the **name** of the secret store entry, for example `GHL_API_KEY_FNL`, so a later skill knows which key to ask for. It is a reference, not a value. Never put the key itself here. `ghl_api_key` does not appear in this statement and must not be added to it.

## Step 8e: On no, record the decline

```sql
update companies set
  ghl_location_id    = null,
  ghl_enabled        = false,
  provisioning_state = provisioning_state
                       || jsonb_build_object('ghl', jsonb_build_object(
                            'declined', true, 'declined_at', now(), 'by', $2)),
  updated_at         = now()
where id = $1;
```

No warning is needed here. Most clients do not use GHL, and declining it costs nothing downstream.

---

## Idempotency

A set location id is reported and left alone. A recorded decline is not re-asked. `ghl_api_key` stays null on every run, forever.

## Handing back

Return `ghl_location_id`, `ghl_enabled`, and the decline flag to the router. The router loads `09-verify.md` next.
