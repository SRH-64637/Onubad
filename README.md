# Onubad

A team workspace for reviewing English to Bengali translations. Claude or ChatGPT translates in its own chat window; Onubad handles batches, editing, feedback, counts and export. It never calls a model itself.

## Signing in
- Your admin must first add your email to **Approved emails**.
- **Sign up:** choose Sign up, enter your name, email and a password (8 characters or more), then confirm through the email you receive.
- **Log in:** email and password, or **Sign in with Google**.
- **Forgot password:** enter your email and click the link. Also use this to add a password to a Google account.

## Reviewing a batch
1. On the dashboard, click **Claim** on a free batch.
2. Turn off model training in your Claude or ChatGPT privacy settings.
3. Click **Copy Prompt**, paste it into a new chat and send it.
4. Copy the whole reply, return to Onubad, click **Paste reply**, then **Check and import**.
5. Read each row against the English and edit the Bengali where needed. Edits save automatically.
6. If you changed something, choose a reason and add a note.
7. Click **Approve and next** (Ctrl+Enter, or Cmd+Enter on Mac).

Also on this screen:
- **Previous / Next:** move without approving.
- **Revert to machine draft:** undo your edits to the row.
- **Release batch:** hand it back so someone else can claim it.
- **Use as guidance:** once approved, this edited row is added to later prompts in the same style (latest 10 are used).
- **Style** (চলিত, সাধু, কথ্য) and **Address** (আপনি, তুমি, তুই) are shared by the whole project. Agree on them as a team before translating.

If a reply is rejected, rows are missing, repeated or not in Bengali. Ask the model to resend the complete batch.

## Batch buttons
| Button | Meaning |
|---|---|
| Claim | Free. It becomes yours. |
| Continue | Your batch. |
| View | Finished, or someone is editing it now. Read only. |
| Take over | Claimed but inactive. Click twice to confirm, and tell the person first. |

## Feedback log
**Open feedback log** lists batches with edits or notes. **View edits** shows the row, reason, note, reviewer, machine draft and current text.

## Downloading
- **Download CSV:** your original columns plus `bengali`, `machine_draft`, `status` (approved, unreviewed, untranslated), `style`, `edits`, `reviewer`, `reasons` and `note`. The `model` column is not filled in, so record which model you used yourselves.
- **Backup:** a full copy that the admin can restore.

Use only approved rows as final translations.

## Shared glossary
Under **More options**, enter terms like `booking = বুকিং; refund = রিফান্ড` before copying prompts.

## Admin tasks
- **Import CSV:** UTF-8 file with a header row. Choose the English, ID, dialogue and speaker columns, then **Import rows**. Dialogues stay together where possible. IDs must be unique.
- **Approve or remove emails** under More options.
- **Sample data, Restore backup, Delete all data** are also there.

Importing, restoring and deleting replace or erase the whole team's work. Download a backup first.

## Data retention
The app warns after about 23 days without edits. All rows are deleted after 30 days unless someone edits or clicks **Keep for 30 more days**.

On Supabase's free plan, a project pauses after about a week of inactivity and has no automatic backups. Restore it in the Supabase dashboard, and download a backup after work sessions.

## One-time setup
1. **Supabase:** create a project. In SQL Editor run `schema.sql`, then `cleanup.sql`, each once. Add yourself as admin:
   `insert into members values ('you@example.com', true);`
2. **config.js:** add the Project URL (`https://...supabase.co`) and publishable key. Never use the secret key or the database connection string.
3. **Hosting:** upload `index.html` and `config.js` to a GitHub repository and import it in Vercel (framework: Other).
4. **Supabase Authentication:**
   - Set Site URL and Redirect URLs to your site address.
   - Enable Email and keep **Confirm email on**. Turning it off lets someone register with another person's approved address.
   - Add custom SMTP (for Gmail: `smtp.gmail.com`, port 465, an App Password). The built-in mailer only reaches your Supabase team.
   - Optional: enable the Google provider with a Google OAuth client, using Supabase's callback URL.

## Troubleshooting
| Problem | Try |
|---|---|
| "This email is not approved" | Ask the admin to add that exact address. |
| No confirmation email | Check spam and the SMTP settings. |
| "Batch is no longer yours" | Someone took it over. Return to the dashboard. |
| Page asks for URL and key | Fix `config.js` and upload it again. |
| Old version still showing | Hard refresh with Ctrl+Shift+R. |