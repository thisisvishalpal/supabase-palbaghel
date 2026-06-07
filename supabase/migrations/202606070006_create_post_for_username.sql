-- Temporary create-post path for the migration branch.
-- Creates public posts under a profile username until Supabase Auth is wired in.

create or replace function public.create_public_post_for_username(
  p_author_username text,
  p_post_content text,
  p_post_image_path text default null
)
returns table (
  id uuid,
  author_id uuid,
  author_username text,
  author_full_name text,
  author_avatar_path text,
  author_bio text,
  content text,
  image_path text,
  created_at timestamptz,
  likes bigint,
  comments bigint,
  shares bigint
)
language plpgsql
security definer
set search_path = public
as $$
declare
  profile_id uuid;
  created_post_id uuid;
begin
  select profiles.id
  into profile_id
  from public.profiles
  where profiles.username = p_author_username;

  if profile_id is null then
    raise exception 'Profile with username % was not found', p_author_username
      using errcode = 'P0002';
  end if;

  if length(trim(coalesce(p_post_content, ''))) = 0 and p_post_image_path is null then
    raise exception 'Post content or image is required'
      using errcode = '23514';
  end if;

  insert into public.posts (
    author_id,
    content,
    image_path,
    visibility,
    status
  )
  values (
    profile_id,
    coalesce(p_post_content, ''),
    p_post_image_path,
    'public',
    'active'
  )
  returning posts.id into created_post_id;

  return query
  select
    posts.id,
    posts.author_id,
    profiles.username as author_username,
    profiles.full_name as author_full_name,
    profiles.avatar_path as author_avatar_path,
    profiles.bio as author_bio,
    posts.content,
    posts.image_path,
    posts.created_at,
    0::bigint as likes,
    0::bigint as comments,
    0::bigint as shares
  from public.posts
  inner join public.profiles on profiles.id = posts.author_id
  where posts.id = created_post_id;
end;
$$;

revoke all on function public.create_public_post_for_username(text, text, text) from public;
grant execute on function public.create_public_post_for_username(text, text, text) to anon, authenticated;

create policy "Migration branch can upload post media"
on storage.objects for insert
to anon
with check (
  bucket_id = 'post-media'
  and name like 'migration/%'
);
