-- Local seed data placeholder.
-- Supabase Auth users should be created via the Auth API/Studio for realistic local testing.
-- Once users exist, add matching posts/comments with their profile IDs.

insert into public.notifications (user_id, type, title, body)
select id, 'system', 'Welcome to Palbaghel', 'Your community account is ready.'
from public.profiles
on conflict do nothing;
