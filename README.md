# supabase-palbaghel

Supabase/Postgres setup for the Palbaghel community app.

## What Is Included

- Supabase project config in `supabase/config.toml`
- Initial Postgres schema migration for profiles, posts, comments, likes, shares, connections, and notifications
- Row Level Security policies for authenticated app usage, including first-time profile completion
- Storage bucket setup for post images and profile avatars
- Seed data for local development
- Type generation script placeholder

## Requirements

Install the Supabase CLI before running local database commands:

```sh
brew install supabase/tap/supabase
```

Or use the install method you prefer from Supabase docs.

## Local Setup

```sh
cd "/Users/vishal/code/begining setup/supabase-palbaghel"
supabase start
supabase db reset
```

After `supabase start`, copy the local API URL and keys into your frontend/backend env files.

## Useful Commands

```sh
npm run db:start
npm run db:reset
npm run db:push
npm run types
```

## Suggested App Mapping

- `profiles` replaces user profile fields currently handled by the legacy API.
- `posts` stores feed posts and optional image path.
- `post_likes`, `post_comments`, and `post_shares` power post interactions.
- `connections` supports follow/friend request style flows.
- `notifications` stores app notifications.
- `storage.objects` stores `post-media` and `profile-media` files.

## Next Integration Steps

1. Create a Supabase project.
2. Link this repo with `supabase link --project-ref <project-ref>`.
3. Run `supabase db push` to apply migrations remotely.
4. Generate types with `npm run types`.
5. Add Supabase URL and anon key to the frontend environment.
6. Use Supabase Auth as the app auth source of truth.
