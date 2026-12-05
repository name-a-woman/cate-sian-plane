-- Run once in the Supabase SQL editor. Replace CHANGE-ME with your password
-- (don't commit the real one). Re-run only the settings insert to change it later.
create extension if not exists pgcrypto with schema extensions;

create table if not exists settings (id int primary key default 1 check (id = 1), pw_hash text not null);
create table if not exists board (
  id uuid primary key default gen_random_uuid(),
  wiki_title text not null, name text not null, thumb text, born text,
  x real not null, y real not null, created_at timestamptz default now());
-- RLS on with no policies: nobody can touch the tables directly, only through the functions below.
alter table settings enable row level security;
alter table board enable row level security;

insert into settings (pw_hash) values (extensions.crypt('CHANGE-ME', extensions.gen_salt('bf')))
on conflict (id) do update set pw_hash = excluded.pw_hash;

create or replace function _chk(pw text) returns void language plpgsql security definer
set search_path = public, extensions as $$
begin
  if not exists (select 1 from settings where pw_hash = crypt(pw, pw_hash)) then
    perform pg_sleep(0.7); raise exception 'bad_password';
  end if;
end $$;
revoke all on function _chk(text) from public, anon, authenticated;

create or replace function board_list(pw text) returns setof board language plpgsql security definer
set search_path = public, extensions as $$
begin perform _chk(pw); return query select * from board order by created_at; end $$;

create or replace function board_add(pw text, p_title text, p_name text, p_thumb text, p_born text, p_x real, p_y real)
returns board language plpgsql security definer set search_path = public, extensions as $$
declare r board;
begin perform _chk(pw);
  insert into board (wiki_title, name, thumb, born, x, y) values (p_title, p_name, p_thumb, p_born, p_x, p_y) returning * into r;
  return r; end $$;

create or replace function board_move(pw text, p_id uuid, p_x real, p_y real) returns void language plpgsql
security definer set search_path = public, extensions as $$
begin perform _chk(pw); update board set x = p_x, y = p_y where id = p_id; end $$;

create or replace function board_remove(pw text, p_id uuid) returns void language plpgsql
security definer set search_path = public, extensions as $$
begin perform _chk(pw); delete from board where id = p_id; end $$;

grant execute on function board_list(text), board_add(text,text,text,text,text,real,real),
  board_move(text,uuid,real,real), board_remove(text,uuid) to anon;
