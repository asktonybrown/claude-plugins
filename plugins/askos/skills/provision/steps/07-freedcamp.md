# Step 7: Freedcamp project

**What this step does:** Asks, here and now, whether this client gets a Freedcamp project, and either creates one or records the refusal so nobody is asked again.

**Inputs:** `company_id`, `entity`, `company_name`.

**Output:** `companies.freedcamp_project_id` set to a project id, or left null with a decline recorded in `provisioning_state`.

---

## Why the question is asked here

The old `add-company` skill finished by suggesting the user run `/add-project` later. Almost nobody did. The project is the board that issues, tickets, and autopilot runs attach to, so a client without one has work that lives nowhere and a ticket prefix pointing at nothing.

A deferred suggestion is not a decision. This step forces one, and either answer is fine. What is not fine is leaving it open.

---

## Step 7a: Read the decline first

```sql
select freedcamp_project_id,
       provisioning_state -> 'freedcamp' as freedcamp_state
from companies where id = $1;
```

- `freedcamp_project_id` is set: report it and skip to the handoff. Do not create a second project.
- The state says `declined: true`: do not ask again. Report it once and offer an opt in:
  > "Freedcamp was declined for **Funnelista** on 3 April. Type **freedcamp** if you want a project now, otherwise I will move on."
  On anything other than **freedcamp**, skip to the handoff.
- Neither: ask.

## Step 7b: Ask

> "Do you want a Freedcamp project for **Funnelista**? This is where their tickets and issues live. Type **yes** or **no**."

Wait for one of the two words.

## Step 7c: On yes, look before creating

```
freedcamp_list_projects
```

Match on the project name `FNL Funnelista`, case insensitive, and on any project whose name contains the company name.

- One match: reuse it. "A Freedcamp project called *FNL Funnelista* already exists. I am linking to it rather than creating a second board."
- More than one: show the names and ids and ask which. Never guess.
- None: create.

```
freedcamp_create_project
  name:        "FNL Funnelista"
  description: "askOS client project. Entity FNL. Company id <uuid>."
```

Take the project id from the response. It is stored in a text column, so keep it as the string the API returned and do not cast it.

If the create call fails, do not write anything and do not record a decline. Report the error and offer **retry** or **later**. A failed create is not a refusal, and recording it as one would suppress the question forever.

## Step 7d: Write the id

```sql
update companies set
  freedcamp_project_id = $2,
  provisioning_state   = provisioning_state
                         || jsonb_build_object('freedcamp', jsonb_build_object(
                              'declined', false, 'set_at', now(), 'reused', $3::boolean)),
  updated_at           = now()
where id = $1
returning freedcamp_project_id;
```

## Step 7e: On no, write null and record it

Both halves matter. The null is the state; the recorded decline is what stops repair mode asking every single time it runs.

```sql
update companies set
  freedcamp_project_id = null,
  provisioning_state   = provisioning_state
                         || jsonb_build_object('freedcamp', jsonb_build_object(
                              'declined', true, 'declined_at', now(), 'by', $2)),
  updated_at           = now()
where id = $1
returning provisioning_state -> 'freedcamp';
```

`$2` is the email of whoever answered, so the decline can be traced later.

Then say what it means, once:

> "No Freedcamp project. Tickets with the **FNL** prefix have no board to land on, so client work will need somewhere else to live. Re-run `/provision` any time and type **freedcamp** to add one."

Do not repeat this warning on later runs. It was said once, the answer was recorded, and repeating it is nagging.

---

## Idempotency

Three cases, all stable. A set id is reported and left alone. A recorded decline is reported and not re-asked. A missing answer is asked once and then becomes one of the first two.

## Handing back

Return `freedcamp_project_id` and the decline flag to the router. The router loads `08-ghl.md` next.
