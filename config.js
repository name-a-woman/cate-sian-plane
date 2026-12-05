// Edit these values. The anon key is meant to be public (the password is enforced in the database).
window.CFG = {
  SUPABASE_URL: 'https://YOUR-PROJECT.supabase.co',
  SUPABASE_ANON_KEY: 'YOUR-ANON-KEY',
  // The four base women: Wikipedia page title, short label for the details card, and position
  // on the plane (x right, y up; the edges are at -1 and 1). Swap a person by changing a line.
  BASES: [
    { title: 'Cate_Blanchett',       short: 'Blanchett',     pos: [-1, 0] },
    { title: 'Lucy_Dacus',           short: 'Dacus',         pos: [1, 0] },
    { title: 'Helena_Bonham_Carter', short: 'Bonham Carter', pos: [0, 1] },
    { title: 'Adèle_Haenel',         short: 'Haenel',        pos: [0, -1] }
  ]
};
