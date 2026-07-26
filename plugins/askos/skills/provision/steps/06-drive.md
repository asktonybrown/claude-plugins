# Step 6: Google Drive folder

**What this step does:** Points the company at a Google Drive folder, either by recording one that already exists or by creating a new one in the right place. Writes `drive_id`, `drive_folder_id`, and `drive_folder_url`.

**Inputs:** `company_id`, `entity`, `company_name`. Two optional values that can arrive from the task context or be typed here: `shared_drive_id` and `parent_folder_id`.

**Output:** `drive_id`, `drive_folder_id`, `drive_folder_url` written to `companies`, or a recorded decline.

---

## The two failure modes this step exists to prevent

**No shared drive.** A folder created without a shared drive lands in the My Drive of whoever owns the credentials. When that person leaves the company, their account is suspended and every folder they own goes with it. Client deliverables spanning years disappear, and the only fix is a Google Workspace admin transfer nobody thinks to run. Say this to the user in one line if they answer **none** to the shared drive question.

**No parent, on purpose.** The old `add-company` skill carried an explicit instruction not to set a `parentId`. That put every client folder loose at the root of the credential holder's My Drive, unsorted and invisible to anyone else. There is no case where creating a client folder with no parent is correct. If no parent folder is given, the parent is the shared drive id itself, which is that drive's root. Only when there is also no shared drive does the folder go to the account root, and then only after the user has been told what that means.

## The flag that costs an hour

> "I must pass `supportsAllDrives: true` on EVERY Drive call in this step, including get, create, list, and permissions. Without it, a shared drive returns 404 or 403, which reads as a permissions problem and is not one."

For searches, also pass `includeItemsFromAllDrives=true`, `corpora=drive`, and `driveId=<shared drive id>`.

---

## Step 6a: Ask whether a folder already exists

> "Does **Funnelista** already have a Google Drive folder? Paste the folder id or the folder URL, or type **create** to make one, or **skip** to do this later."

A pasted URL of the form `https://drive.google.com/drive/folders/<id>` yields the id after the last slash. Strip any `?usp=` query string.

On **skip**, go to step 6f.

## Step 6b: Setting an existing folder

Verify before writing. A pasted id that does not resolve is worse than no id, because the destination cascade in `lib/output-contract.md` will match it and then fail on upload.

```
GET https://www.googleapis.com/drive/v3/files/<folderId>
    ?fields=id,name,mimeType,driveId,webViewLink,parents
    &supportsAllDrives=true
```

Check three things:

- The call succeeds. A 404 means the credentials cannot see it; say so and ask for a different id or for the folder to be shared with the service account.
- `mimeType` is `application/vnd.google-apps.folder`. A file id is not a folder id.
- `driveId` is present. If it is, that value is `companies.drive_id` and the folder is on a shared drive. If it is absent, the folder is in someone's My Drive; warn per the failure mode above and ask **continue** or **create** instead.

Take `webViewLink` as `drive_folder_url`. Go to step 6e.

## Step 6c: Choosing where a new folder goes

Two questions, one at a time.

> "Which shared drive should it live in? Paste the shared drive id, or type **none** to use My Drive."

If they do not know the id, list what the credentials can see:

```
GET https://www.googleapis.com/drive/v3/drives?pageSize=50
```

On **none**, state the failure mode in one sentence and confirm:

> "Then the folder sits in the My Drive of the account I am using, and it disappears if that account is ever closed. Type **ok** to accept that, or paste a shared drive id."

Then:

> "Is there a parent folder inside that drive, for example a Clients folder? Paste the parent folder id, or type **root** to create it at the top of the drive."

On **root** with a shared drive, the parent is the shared drive id. On **root** with no shared drive, omit `parents` and note it in the summary.

## Step 6d: Create the folder

Search first. This is what makes the step re-runnable.

```
GET https://www.googleapis.com/drive/v3/files
    ?q=name='FNL Funnelista' and mimeType='application/vnd.google-apps.folder'
       and trashed=false and '<parentId>' in parents
    &fields=files(id,name,driveId,webViewLink)
    &supportsAllDrives=true&includeItemsFromAllDrives=true
    &corpora=drive&driveId=<sharedDriveId>
```

- One hit: reuse it, say "A folder with that name already exists here, so I am using it rather than making a second one."
- More than one hit: show them and ask which. Never guess.
- No hits: create.

```
POST https://www.googleapis.com/drive/v3/files?supportsAllDrives=true
     &fields=id,name,driveId,webViewLink
{
  "name": "FNL Funnelista",
  "mimeType": "application/vnd.google-apps.folder",
  "parents": ["<parentId or sharedDriveId>"]
}
```

The name is `<ENTITY> <Company Name>`, matching the local entity tree so the two can be reconciled by eye.

### Sharing

The old skill set "anyone with the link can edit" as a best effort side effect, with no one asked. That is a data exposure decision and it gets asked:

> "Who should reach this folder? Type **team** for nobody outside the shared drive, **link-view** for anyone with the link can view, or **link-edit** for anyone with the link can edit."

Default to **team**. On a shared drive, **team** means doing nothing, because shared drive membership already grants access. For the other two:

```
POST https://www.googleapis.com/drive/v3/files/<folderId>/permissions?supportsAllDrives=true
{ "role": "reader" | "writer", "type": "anyone" }
```

If this call fails, the folder still exists and is still valid. Log the failure, say the sharing did not apply, and continue. Do not roll back the folder.

## Step 6e: Write the columns

```sql
update companies set
  drive_id           = $2,
  drive_folder_id    = $3,
  drive_folder_url   = $4,
  provisioning_state = provisioning_state
                       || jsonb_build_object('drive', jsonb_build_object('declined', false, 'set_at', now())),
  updated_at         = now()
where id = $1
returning drive_id, drive_folder_id, drive_folder_url;
```

`drive_id` is null when the folder is in My Drive. That is allowed, and it is the signal downstream skills use to decide whether `supportsAllDrives` matters. Write the real value or null, never a placeholder.

If `drive_folder_url` came back empty from the API, build it as `https://drive.google.com/drive/folders/<folderId>`.

## Step 6f: Recording a skip

```sql
update companies set
  provisioning_state = provisioning_state
                       || jsonb_build_object('drive', jsonb_build_object(
                            'declined', true, 'declined_at', now(), 'by', $2)),
  updated_at         = now()
where id = $1;
```

Say what that costs, once, without arguing about it:

> "No Drive folder recorded. Any headless task that produces a file for this client will take the orphan path in `lib/output-contract.md`, attach the file to the issue, and flag it. Re-run `/provision` when you have a folder."

---

## Idempotency

The search before create means a second run reuses the existing folder. The update writes the same three values. A declined drive is recorded in `provisioning_state`, so step 1 reports it as declined rather than missing.

## Handing back

Return `drive_id`, `drive_folder_id`, `drive_folder_url`, and the decline flag to the router. The router loads `07-freedcamp.md` next.
