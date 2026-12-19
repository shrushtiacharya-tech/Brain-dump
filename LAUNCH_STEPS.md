# brain dump. — launch steps (all free)

## What you need (only you can create these accounts)
1. **Supabase** (free) — the shared database where everyone's posts live.
2. **Vercel or Netlify** (free) — hosts the website with a public link.

## Steps
1. Go to supabase.com → sign up → **New project** (name: `brain-dump`, region: Mumbai if offered).
2. In the project, open **SQL Editor**, paste everything from `supabase.sql`, click **Run**.
3. Open **Project Settings → API**. Copy the **Project URL** and the **anon public** key.
   (The anon key is safe to share publicly — it only allows what the rules in the SQL allow.
   Never share the `service_role` key.)
4. Send Billu the Project URL + anon key. Billu pastes them into `index.html` and tests posting/comments.
5. Go to vercel.com (or netlify.com) → sign up → **Add New Project / Deploy manually** →
   upload the `brain-dump-launch` folder (or drag `index.html` into Netlify Drop).
6. You get a public link like `brain-dump.vercel.app`. That's the real launch link —
   everyone who opens it sees the same live feed, posts vanish after 12 hours.

## How the rules work
- No login anywhere. Random alias per session.
- Posts older than 12 hours are hidden by the database rule itself, even if someone
  hacks the page. Optional hourly purge SQL is at the bottom of `supabase.sql`.
- Moderation blocks abuse words (English + Hindi), links, phone numbers, handles.
- Support line shown on the page: Tele-MANAS 14416, emergency 112.

## Later, if it grows
- Custom domain (e.g. braindump.in) — connect in Vercel settings, ~₹500–800/year.
- Rate limiting / captcha if spam shows up.
- Admin view to delete posts manually.
