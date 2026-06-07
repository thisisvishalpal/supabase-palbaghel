-- Row Level Security policies

alter table public.profiles enable row level security;
alter table public.posts enable row level security;
alter table public.post_likes enable row level security;
alter table public.post_comments enable row level security;
alter table public.post_shares enable row level security;
alter table public.connections enable row level security;
alter table public.notifications enable row level security;

create policy "Profiles are readable by authenticated users"
on public.profiles for select
to authenticated
using (true);

create policy "Users can update own profile"
on public.profiles for update
to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);

create policy "Active public posts are readable"
on public.posts for select
to authenticated
using (
  status = 'active'
  and (
    visibility = 'public'
    or author_id = auth.uid()
    or exists (
      select 1
      from public.connections c
      where c.status = 'accepted'
        and (
          (c.requester_id = auth.uid() and c.receiver_id = posts.author_id)
          or (c.receiver_id = auth.uid() and c.requester_id = posts.author_id)
        )
    )
  )
);

create policy "Users can create own posts"
on public.posts for insert
to authenticated
with check (auth.uid() = author_id);

create policy "Users can update own posts"
on public.posts for update
to authenticated
using (auth.uid() = author_id)
with check (auth.uid() = author_id);

create policy "Users can soft delete own posts"
on public.posts for delete
to authenticated
using (auth.uid() = author_id);

create policy "Likes are readable"
on public.post_likes for select
to authenticated
using (true);

create policy "Users can like as self"
on public.post_likes for insert
to authenticated
with check (auth.uid() = user_id);

create policy "Users can remove own likes"
on public.post_likes for delete
to authenticated
using (auth.uid() = user_id);

create policy "Comments are readable"
on public.post_comments for select
to authenticated
using (true);

create policy "Users can create own comments"
on public.post_comments for insert
to authenticated
with check (auth.uid() = author_id);

create policy "Users can update own comments"
on public.post_comments for update
to authenticated
using (auth.uid() = author_id)
with check (auth.uid() = author_id);

create policy "Users can delete own comments"
on public.post_comments for delete
to authenticated
using (auth.uid() = author_id);

create policy "Shares are readable"
on public.post_shares for select
to authenticated
using (true);

create policy "Users can share as self"
on public.post_shares for insert
to authenticated
with check (auth.uid() = user_id);

create policy "Users can read their connections"
on public.connections for select
to authenticated
using (auth.uid() in (requester_id, receiver_id));

create policy "Users can request connections"
on public.connections for insert
to authenticated
with check (auth.uid() = requester_id);

create policy "Users can update received connections"
on public.connections for update
to authenticated
using (auth.uid() in (requester_id, receiver_id))
with check (auth.uid() in (requester_id, receiver_id));

create policy "Users can delete own connections"
on public.connections for delete
to authenticated
using (auth.uid() in (requester_id, receiver_id));

create policy "Users can read own notifications"
on public.notifications for select
to authenticated
using (auth.uid() = user_id);

create policy "Users can update own notifications"
on public.notifications for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
