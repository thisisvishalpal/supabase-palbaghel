-- Personalize the feed: show only the viewer's posts and accepted connections.
-- Future ads/admin posts can be added here as explicit feed sources.

create or replace function public.get_public_feed(feed_limit integer default 50)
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
language sql
stable
security definer
set search_path = public
as $$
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
    (
      select count(*)
      from public.post_likes
      where post_likes.post_id = posts.id
    ) as likes,
    (
      select count(*)
      from public.post_comments
      where post_comments.post_id = posts.id
    ) as comments,
    (
      select count(*)
      from public.post_shares
      where post_shares.post_id = posts.id
    ) as shares
  from public.posts
  inner join public.profiles on profiles.id = posts.author_id
  where posts.status = 'active'
    and auth.uid() is not null
    and (
      posts.author_id = auth.uid()
      or exists (
        select 1
        from public.connections
        where connections.status = 'accepted'
          and (
            (
              connections.requester_id = auth.uid()
              and connections.receiver_id = posts.author_id
            )
            or (
              connections.receiver_id = auth.uid()
              and connections.requester_id = posts.author_id
            )
          )
      )
    )
  order by posts.created_at desc
  limit least(greatest(feed_limit, 1), 100);
$$;

revoke all on function public.get_public_feed(integer) from public;
revoke execute on function public.get_public_feed(integer) from anon;
grant execute on function public.get_public_feed(integer) to authenticated;
