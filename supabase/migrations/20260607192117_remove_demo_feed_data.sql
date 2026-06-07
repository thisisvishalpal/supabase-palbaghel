delete from public.post_shares
where id in (
  'cccccccc-cccc-4ccc-8ccc-ccccccccccc1'
);

delete from public.post_comments
where id in (
  'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbb1',
  'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbb2'
);

delete from public.post_likes
where post_id in (
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa2',
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa3'
);

delete from public.posts
where id in (
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa2',
  'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa3'
);

delete from public.profiles
where email in (
  'demo-vishal@palbaghel.local',
  'demo-community@palbaghel.local',
  'demo-events@palbaghel.local'
);

delete from auth.users
where email in (
  'demo-vishal@palbaghel.local',
  'demo-community@palbaghel.local',
  'demo-events@palbaghel.local'
);

delete from public.posts
where content = 'Hello from the Supabase synced feed. This post belongs to vishalpal3073@gmail.com.';
