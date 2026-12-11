# ALTIER PVT LTD - Dispatch Website

## What's included
- Daily dispatch entry for vehicle/chassis, motor, battery, charger, alloy/non-alloy wheels, tyres, controller, mirrors/lights, other parts, quantity, customer, destination, invoice/challan and remarks.
- Shared cloud database, dashboard counts, search, date filters, CSV export and print.
- Public view/add/edit as requested. Delete is intentionally disabled in the website and database policy.

## Important access warning
The selected setup allows anyone who has the public website link to add and edit records. It is not suitable for confidential information or controlled company records. Anyone with edit access could change entries. For stronger control, change the database policies to authenticated users and add login before using this for official records.

## Free setup (one-time)
1. Create a free project at https://supabase.com/.
2. In the Supabase project, open **SQL Editor**, paste all of `supabase_setup.sql`, and run it.
3. Open **Project Settings > API** (or **Connect**) and copy the Project URL and anon/public key.
4. Open `index.html` in a text editor. Replace:
   - `PASTE_YOUR_SUPABASE_PROJECT_URL` with the Project URL.
   - `PASTE_YOUR_SUPABASE_ANON_KEY` with the anon/public key.
   Never use the `service_role` key in this website.
5. Create a free account at https://vercel.com/ or https://netlify.com/.
6. Deploy this folder as a static site. The entry file is `index.html`. You can also upload the folder to a GitHub repository and import it into Vercel.
7. Open the deployed URL on phones/computers. All devices will read and write the same Supabase database.

## Data retention and backup
- The website has no delete button and the SQL policies do not permit delete through the public client.
- Data is stored in Supabase, not in browser storage, so clearing browser history/cache will not erase records.
- Free-tier services have quotas and provider-specific retention/pausing policies. No cloud service can honestly guarantee permanent storage or zero downtime on a free plan.
- Export CSV regularly and keep independent backups. Before production use, review Supabase's current free-plan limits and configure stronger access controls.

## Local preview
Open `index.html` in a modern browser. Database functions will become active after the Supabase URL and anon key are configured.
