-- Byte · Early Adopter badge: the first 200 people to join get a numbered badge.
-- Run after 20261125000000_private_realtime_push_connections.sql.

alter table public.badges add column if not exists number int;
alter table public.badges drop constraint if exists badges_badge_key_check;
alter table public.badges add constraint badges_badge_key_check
  check (badge_key in ('early_bird', 'night_owl', 'deep_diver', 'finisher', 'early_adopter'));

-- Everyone already here, in the order they joined (up to 200).
insert into public.badges (user_id, badge_key, number, earned_at)
select id, 'early_adopter', rn, created_at
from (
  select id, created_at, row_number() over (order by created_at, id) as rn
  from public.profiles
) p
where rn <= 200
on conflict (user_id, badge_key) do nothing;

-- New profiles: hand out the next number while there are any left.
create or replace function public.award_early_adopter()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  taken int;
begin
  -- One at a time, so two sign-ups in the same second can't get the same number.
  perform pg_advisory_xact_lock(hashtext('byte_early_adopter'));
  select count(*) into taken from public.badges where badge_key = 'early_adopter';
  if taken < 200 then
    insert into public.badges (user_id, badge_key, number)
    values (new.id, 'early_adopter', taken + 1)
    on conflict (user_id, badge_key) do nothing;
  end if;
  return new;
end;
$$;
revoke execute on function public.award_early_adopter() from public, anon, authenticated;

drop trigger if exists profiles_award_early_adopter on public.profiles;
create trigger profiles_award_early_adopter
  after insert on public.profiles
  for each row execute function public.award_early_adopter();

-- How many spots are left (shown on the landing page). Safe for anyone to read.
create or replace function public.early_adopter_spots_left()
returns int
language sql
stable
security definer
set search_path = ''
as $$
  select greatest(0, 200 - (select count(*)::int from public.badges where badge_key = 'early_adopter'));
$$;
revoke execute on function public.early_adopter_spots_left() from public;
grant execute on function public.early_adopter_spots_left() to anon, authenticated, service_role;
