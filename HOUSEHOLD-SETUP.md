# NOURISH v0.6.0 — household setup

This is an optional, manual synchronization preview. The existing local app remains usable without a cloud account. Do not use sensitive data until the live deployment and access controls have been independently tested. The cloud receives shared meal edits, grocery lists, budget and recorded prices, shopping inventory, receipts, and shopping notes (including any supplement purchase descriptions). It does not receive the private health vault, fitness records, meal completion, water logs, bottle-counter inventory, personal photos or appearance settings. Cloud data is not end-to-end encrypted. Use the ordinary backup and separate encrypted wellness backup for local preservation. Neither backup nor Extract Current contains the cloud sign-in token; ordinary backup includes local private logs and is unencrypted.

## 1. Publish the app

Upload the entire release to the existing repository root. `household.sql` and this guide contain no user data or secrets and can be public. Commit and use Maintenance → Check for Updates → Update Now after GitHub Pages deploys. Export both types of backups first if you have local data. Do not upload private backups to GitHub.

## 2. Create a dedicated Supabase project

1. Go to https://supabase.com/dashboard and create a project (a free tier may be available; verify current terms). Keep the database password private. Choose a dedicated project rather than an existing production database.
2. Open SQL Editor → New query. Open `household.sql` from the extracted release in a text editor, copy all of it into the SQL editor and Run once. It creates private tables, enables row-level security, denies direct access, and exposes six authenticated RPCs with membership checks. Do not add the `nourish_private` schema to the exposed Data API schemas. Do not run a second time over an existing setup. If it errors, stop and inspect; the transaction is atomic.
3. In Authentication → Users, create two distinct email/password accounts with the consent of each person. Set unique strong passwords, confirm the emails (dashboard auto-confirm only for identities you control/verified), and have each person keep their own credentials. Disable public signups in Auth settings if available. There is no self-signup or in-app password recovery in this build; use the project dashboard's secure account-management flow if needed.
4. In the project's Connect dialog or API settings, locate the project URL (`https://<project-ref>.supabase.co`) and the **publishable** key (`sb_publishable_…`). Never use a secret key, service-role key, database password or personal access token in NOURISH. This release intentionally rejects legacy keys. Do not send credentials in chat or commit them to GitHub.

## 3. Connect the two devices

1. Open NOURISH → Household (header or home card). Enter the same project URL and publishable key on both devices. These two public configuration values are saved locally; passwords and session tokens are memory-only, so reloads require sign-in again.
2. Sign in as the first person. Create a household using a name of your choice. This publishes the current shared fields from that device; confirm you are comfortable sharing them.
3. Generate a one-use invitation code. It expires in 30 minutes. Share it privately with your partner. A code is a bearer invitation, so anyone signed in to your project who obtains it could redeem it before your partner. Revoke it if exposed.
4. On the second device, sign in with the other email/password and select Join. Enter the code. Joining alone does not overwrite local data. Select Download shared data when ready (export local backup first if needed).
5. After editing meals, groceries, pantry or budgets, return to Household and choose Upload local changes. On the other device, choose Download shared data. Check cloud shows whether a newer revision exists without overwriting anything.
6. If both edit before syncing, a stale upload is rejected. Keep a local backup, download the newer shared revision, reapply needed changes and upload. No automatic merge. The owner can revoke partner access and pending invitations; already downloaded local copies cannot be erased remotely. Signing out does not clear local copies. Use separate personal devices; these are not isolated local household workspaces.

## 4. Required live test with sample data

- Create household A, invite B, and confirm B can download A's sample list.
- Make a grocery edit on A, upload, download on B and confirm the change.
- Edit A and B from the same revision. Upload A first, then B; B must report a conflict and retain local edits.
- Create a third temporary test account C. Verify C cannot read, overwrite or invite into A's household without a valid code. Verify an expired/used code fails. Verify direct table reads/writes fail for anon/authenticated, and anonymous RPC execution fails.
- Revoke B and verify that B cannot read or write the household again; delete the test account and test data when done.
- Verify health vault export, workouts, themes and water logs remain local and unchanged by cloud download. Verify sign-out and reopening require authentication. Repeat on physical iPhone and iPad.

Security notes: this is a prototype, not independently audited. GitHub Pages serves public JavaScript; protect your repository and accounts with MFA, and never use a secret key. The SQL validates shared top-level fields and size, and the browser validates restored records before applying them. A malicious authorized member can still write invalid nested data or arbitrary text into allowed fields; share only with trusted users. If data is rejected, do not bypass validation. Retention, account deletion, recovery, detailed audit logs, live retailer access, automatic sync and per-record merge are not implemented. No automatic health upload is planned without explicit design and consent.
