revoke execute on function public.create_public_post_for_username(text, text, text)
from public, anon, authenticated;

revoke execute on function public.set_post_like_for_username(uuid, text, boolean)
from public, anon, authenticated;
