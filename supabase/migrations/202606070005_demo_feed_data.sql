-- Demo feed data for the Supabase migration branch.
-- These records make the feed usable before legacy data is migrated.

insert into auth.users (
  id,
  aud,
  role,
  email,
  email_confirmed_at,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at,
  is_sso_user,
  is_anonymous
)
values
  (
    '11111111-1111-4111-8111-111111111111',
    'authenticated',
    'authenticated',
    'demo-vishal@palbaghel.local',
    now(),
    '{"provider":"email","providers":["email"]}'::jsonb,
    '{"username":"vishal","full_name":"Vishal Pal"}'::jsonb,
    now(),
    now(),
    false,
    false
  ),
  (
    '22222222-2222-4222-8222-222222222222',
    'authenticated',
    'authenticated',
    'demo-community@palbaghel.local',
    now(),
    '{"provider":"email","providers":["email"]}'::jsonb,
    '{"username":"community","full_name":"Palbaghel Community"}'::jsonb,
    now(),
    now(),
    false,
    false
  ),
  (
    '33333333-3333-4333-8333-333333333333',
    'authenticated',
    'authenticated',
    'demo-events@palbaghel.local',
    now(),
    '{"provider":"email","providers":["email"]}'::jsonb,
    '{"username":"events","full_name":"Events Team"}'::jsonb,
    now(),
    now(),
    false,
    false
  )
on conflict (id) do update set
  email = excluded.email,
  raw_user_meta_data = excluded.raw_user_meta_data,
  updated_at = now();

insert into public.profiles (
  id,
  username,
  full_name,
  email,
  city,
  occupation,
  bio,
  account_type,
  language
)
values
  (
    '11111111-1111-4111-8111-111111111111',
    'vishal',
    'Vishal Pal',
    'demo-vishal@palbaghel.local',
    'Gwalior',
    'Community Builder',
    'Building Palbaghel for stronger local community conversations.',
    'public',
    'en'
  ),
  (
    '22222222-2222-4222-8222-222222222222',
    'community',
    'Palbaghel Community',
    'demo-community@palbaghel.local',
    'Gwalior',
    'Community',
    'Official community updates and highlights.',
    'public',
    'en'
  ),
  (
    '33333333-3333-4333-8333-333333333333',
    'events',
    'Events Team',
    'demo-events@palbaghel.local',
    'Gwalior',
    'Events',
    'Sharing upcoming events, drives, and local gatherings.',
    'public',
    'en'
  )
on conflict (id) do update set
  username = excluded.username,
  full_name = excluded.full_name,
  email = excluded.email,
  city = excluded.city,
  occupation = excluded.occupation,
  bio = excluded.bio,
  account_type = excluded.account_type,
  language = excluded.language,
  updated_at = now();

insert into public.posts (
  id,
  author_id,
  content,
  image_path,
  visibility,
  status,
  created_at,
  updated_at
)
values
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
    '11111111-1111-4111-8111-111111111111',
    'Welcome to the Supabase-powered Palbaghel feed. This post is coming directly from Postgres now.',
    'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=1200&auto=format&fit=crop',
    'public',
    'active',
    now() - interval '1 hour',
    now() - interval '1 hour'
  ),
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa2',
    '22222222-2222-4222-8222-222222222222',
    'Community migration update: feed reads are now connected to Supabase with demo data while we move features step by step.',
    null,
    'public',
    'active',
    now() - interval '3 hours',
    now() - interval '3 hours'
  ),
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa3',
    '33333333-3333-4333-8333-333333333333',
    'Planning a local meetup this weekend. We will use the new Postgres-backed feed to share updates and collect responses.',
    'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=1200&auto=format&fit=crop',
    'public',
    'active',
    now() - interval '6 hours',
    now() - interval '6 hours'
  )
on conflict (id) do update set
  author_id = excluded.author_id,
  content = excluded.content,
  image_path = excluded.image_path,
  visibility = excluded.visibility,
  status = excluded.status,
  updated_at = now();

insert into public.post_likes (post_id, user_id, created_at)
values
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
    '22222222-2222-4222-8222-222222222222',
    now() - interval '50 minutes'
  ),
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
    '33333333-3333-4333-8333-333333333333',
    now() - interval '45 minutes'
  ),
  (
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa2',
    '11111111-1111-4111-8111-111111111111',
    now() - interval '2 hours'
  )
on conflict (post_id, user_id) do nothing;

insert into public.post_comments (id, post_id, author_id, content, created_at, updated_at)
values
  (
    'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbb1',
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
    '22222222-2222-4222-8222-222222222222',
    'Great, this confirms the Supabase feed path is live.',
    now() - interval '40 minutes',
    now() - interval '40 minutes'
  ),
  (
    'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbb2',
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa3',
    '11111111-1111-4111-8111-111111111111',
    'Let us use this as the first migrated community workflow.',
    now() - interval '5 hours',
    now() - interval '5 hours'
  )
on conflict (id) do update set
  content = excluded.content,
  updated_at = now();

insert into public.post_shares (id, post_id, user_id, message, created_at)
values
  (
    'cccccccc-cccc-4ccc-8ccc-ccccccccccc1',
    'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
    '33333333-3333-4333-8333-333333333333',
    'Sharing the Supabase migration update.',
    now() - interval '30 minutes'
  )
on conflict (id) do update set
  message = excluded.message;
