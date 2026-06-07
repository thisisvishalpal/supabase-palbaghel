revoke execute on function public.create_public_post_for_username(text, text, text)
from anon, authenticated;

revoke execute on function public.set_post_like_for_username(uuid, text, boolean)
from anon, authenticated;

drop policy if exists "Migration branch can upload post media"
on storage.objects;

revoke execute on function public.get_public_feed(integer)
from anon;

grant execute on function public.get_public_feed(integer)
to authenticated;
