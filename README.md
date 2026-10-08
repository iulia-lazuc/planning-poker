# Planning Poker by Veradis

A no-login planning poker table for estimating story points with Fibonacci cards.

Live: https://planning-poker-veradis.vercel.app

## How to play
1. Open the site. It creates a room and puts its id in the link (`?room=...`).
2. Click **Copy invite link** and share it with the team.
3. Everyone picks a card, then someone clicks **Reveal cards** to see the average, vote bars and agreement.
4. **New round** clears the votes.

For a permanent team room, use your own name, e.g. `?room=veradis-team`.

## Stack
- `index.html` — the whole app (no build step)
- `api/config.js` — Vercel function that hands the page the public Supabase settings
- `schema.sql` — database tables, access rules and live updates (run once in the Supabase SQL Editor)

## Setup
1. Create a Supabase project and run `schema.sql` in the SQL Editor.
2. In Vercel, add environment variables:
   - `SUPABASE_URL` — Supabase Project URL
   - `SUPABASE_ANON_KEY` — Supabase publishable (or legacy anon) key, never the secret key
3. Deploy. Every push to `main` redeploys once the repo is linked in Vercel.
