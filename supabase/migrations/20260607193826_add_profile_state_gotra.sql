alter table public.profiles
  add column if not exists state text,
  add column if not exists gotra text;

update public.profiles
set state = coalesce(state, 'madhya-pradesh')
where state is null;
