-- Create notifications for follow, like, and comment activity.

create or replace function public.create_follow_notification()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  actor_name text;
begin
  if new.status <> 'accepted' then
    return new;
  end if;

  if tg_op = 'UPDATE' and old.status = 'accepted' then
    return new;
  end if;

  select coalesce(full_name, username, 'Someone')
  into actor_name
  from public.profiles
  where id = new.requester_id;

  insert into public.notifications (
    user_id,
    actor_id,
    type,
    title,
    body,
    entity_type,
    entity_id
  )
  values (
    new.receiver_id,
    new.requester_id,
    'connection',
    'New follower',
    actor_name || ' started following you.',
    'profile',
    new.requester_id
  );

  return new;
end;
$$;

create or replace function public.create_like_notification()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  post_owner_id uuid;
  actor_name text;
begin
  select author_id
  into post_owner_id
  from public.posts
  where id = new.post_id;

  if post_owner_id is null or post_owner_id = new.user_id then
    return new;
  end if;

  select coalesce(full_name, username, 'Someone')
  into actor_name
  from public.profiles
  where id = new.user_id;

  insert into public.notifications (
    user_id,
    actor_id,
    type,
    title,
    body,
    entity_type,
    entity_id
  )
  values (
    post_owner_id,
    new.user_id,
    'like',
    'New like',
    actor_name || ' liked your post.',
    'post',
    new.post_id
  );

  return new;
end;
$$;

create or replace function public.create_comment_notification()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  post_owner_id uuid;
  actor_name text;
begin
  select author_id
  into post_owner_id
  from public.posts
  where id = new.post_id;

  if post_owner_id is null or post_owner_id = new.author_id then
    return new;
  end if;

  select coalesce(full_name, username, 'Someone')
  into actor_name
  from public.profiles
  where id = new.author_id;

  insert into public.notifications (
    user_id,
    actor_id,
    type,
    title,
    body,
    entity_type,
    entity_id
  )
  values (
    post_owner_id,
    new.author_id,
    'comment',
    'New comment',
    actor_name || ' commented on your post.',
    'post',
    new.post_id
  );

  return new;
end;
$$;

drop trigger if exists connections_create_follow_notification on public.connections;
create trigger connections_create_follow_notification
after insert or update of status on public.connections
for each row execute function public.create_follow_notification();

drop trigger if exists post_likes_create_notification on public.post_likes;
create trigger post_likes_create_notification
after insert on public.post_likes
for each row execute function public.create_like_notification();

drop trigger if exists post_comments_create_notification on public.post_comments;
create trigger post_comments_create_notification
after insert on public.post_comments
for each row execute function public.create_comment_notification();

revoke execute on function public.create_follow_notification() from anon, authenticated;
revoke execute on function public.create_like_notification() from anon, authenticated;
revoke execute on function public.create_comment_notification() from anon, authenticated;
