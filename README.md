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
- The four base women are the poles of an unbounded plane: they stay docked to the screen edges at any zoom, standing for infinity, and slide along the edge to follow the axes when you pan. Place circles anywhere, then zoom out to see how far apart they are.
- Tap or click a base woman to see her name and age; she is 100% herself and 0% the others.
- Drop or place a circle within a thumb-width of a screen edge to pin it to infinity on that axis. It then stays on the edge at any zoom, and in a corner it is pinned on both axes.
- Shares: the left/right pair and the up/down pair split the whole, so the centre is 25% each, a pole is 100%, and a corner is 50/50 between its two poles.
- Search and photos come from Wikipedia, birth dates from Wikidata. Ages are computed when shown.
- Shortcuts: Ctrl/Cmd+K or `/` to search, Esc to cancel, wheel or pinch to zoom, drag to pan or to move a circle.
