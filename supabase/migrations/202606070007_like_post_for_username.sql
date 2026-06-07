-- Temporary like/unlike path for the migration branch.
-- Mutates post_likes by profile username until Supabase Auth is wired in.

create or replace function public.set_post_like_for_username(
  p_post_id uuid,
  p_username text,
  p_is_liked boolean
)
returns table (
  liked_post_id uuid,
  total_likes bigint,
  is_liked boolean
)
language plpgsql
security definer
set search_path = public
as $$
declare
  profile_id uuid;
begin
  select profiles.id
  into profile_id
  from public.profiles
  where profiles.username = p_username;

  if profile_id is null then
    raise exception 'Profile with username % was not found', p_username
      using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.posts
    where posts.id = p_post_id
      and posts.status = 'active'
  ) then
    raise exception 'Post % was not found', p_post_id
      using errcode = 'P0002';
  end if;

  if p_is_liked then
    insert into public.post_likes (post_id, user_id)
    values (p_post_id, profile_id)
    on conflict (post_id, user_id) do nothing;
  else
    delete from public.post_likes
    where post_likes.post_id = p_post_id
      and post_likes.user_id = profile_id;
  end if;

  return query
  select
    p_post_id as liked_post_id,
    (
      select count(*)
      from public.post_likes
      where post_likes.post_id = p_post_id
    ) as total_likes,
    exists (
      select 1
      from public.post_likes
      where post_likes.post_id = p_post_id
        and post_likes.user_id = profile_id
    ) as is_liked;
end;
$$;

revoke all on function public.set_post_like_for_username(uuid, text, boolean) from public;
grant execute on function public.set_post_like_for_username(uuid, text, boolean) to anon, authenticated;
