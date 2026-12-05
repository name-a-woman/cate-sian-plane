# Cate-sian Plane

A shared 2D board: four women define the edges, everyone places others on it, and hovering shows each one's share of the four.

## Setup
1. Create a free Supabase project. In the SQL editor, run `supabase.sql` after replacing `CHANGE-ME` with your password.
2. Put the project URL and anon/publishable key in `config.js`. Change the four base women there if you like.
3. Push to GitHub, then Settings → Pages → Source: **GitHub Actions**. The included workflow deploys `index.html`, `config.js` and `logo.svg` only.
4. Local test: `python3 -m http.server` and open http://localhost:8000.

## Notes
- The password is checked inside the database (hashed, bcrypt). The tables are closed to direct access, so reading or writing the board without it fails even though the site and anon key are public.
- Anyone with the password can add, move and remove circles. There is no limit.
- Shares use inverse squared distance to each base, so the four always total about 100% (rounded).
- Search and photos come from Wikipedia, birth dates from Wikidata. Ages are computed when shown.
- Shortcuts: Ctrl/Cmd+K or `/` to search, Esc to cancel, wheel or pinch to zoom, drag to pan or to move a circle.
