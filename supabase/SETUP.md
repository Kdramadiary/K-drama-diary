# K-Drama Diary: cloud sync and sign-in setup

This repository is hosted as a static GitHub Pages site. The browser must only receive the Supabase project URL and the Supabase **publishable/anon** key. Never put a Supabase service-role key, Google client secret, or Apple private key in this repository or browser code.

## Current preservation rules

The existing diary continues to use browser storage until cloud sync is configured and explicitly enabled. The authentication work must not clear or overwrite these existing keys:

- `kdrama-diary-v1` — diary entries and ratings
- `kdrama-actors-v1` — custom actors
- `kdrama-activity-v1` — activity history
- `kdrama-watch-days-v1` — watch-day history
- `kdrama-watch-events-v2` — episode events and rewatch history
- `kdd-faves-v1` — favourites
- `kdrama-site-language-v1` — language preference
- `kdrama-wrapped-opened-*` — yearly recap display flags

Do not upload `kdrama-tmdb-key-v1` to cloud storage. It is a browser-side TMDB credential and is intentionally excluded from diary sync.

## 1. Create a Supabase project

1. Create a project in Supabase.
2. In SQL Editor, run `supabase/schema.sql`.
3. In Project Settings → API, copy the Project URL and the publishable/anon key.
4. These two public client values will be used by the static website. Do not copy the service-role key.

## 2. Google sign-in

1. In Supabase → Authentication → Providers, enable Google.
2. Create a Google OAuth client in Google Cloud Console.
3. Add the Supabase callback URL shown in the Google provider setup as an authorized redirect URI.
4. Add the Google client ID and client secret to the Supabase provider settings (not to this repository).

## 3. Apple sign-in

Apple sign-in requires an Apple Developer team and a Services ID / Sign in with Apple configuration. Set it up in the Apple Developer account and enter the provider credentials only in Supabase → Authentication → Providers → Apple. Do not send or commit the Apple private key. If the Apple Developer account is managed by a parent/guardian, that account holder should perform this setup.

## 4. Redirect URLs

In Supabase → Authentication → URL Configuration, add:

- Site URL: `https://khaenkoalisa-code.github.io/K-drama-diary/`
- Redirect URL: `https://khaenkoalisa-code.github.io/K-drama-diary/`
- Local development (optional): `http://localhost:8000/`

The OAuth provider callback URI is the Supabase callback URL displayed in the provider settings, not the GitHub Pages URL.

## 5. Safe migration plan

The first signed-in session must show a preview of local diary data before uploading. Upload only after the user confirms. If cloud data already exists, show a merge/replace choice; never silently overwrite either side. Keep a downloadable JSON export and an import/restore path. Do not delete local data after upload. Do not sync TMDB API credentials.

## 6. Mobile web app

The PWA shell is provided by `manifest.webmanifest`, `sw.js`, and `icons/app-icon.svg`. It uses network-first navigation caching and does not cache third-party API requests. Mobile navigation is designed as a bottom bar with safe-area padding.

## Status

The PWA and mobile layout work is being developed on branch `feature/auth-apple-pwa`. The main GitHub Pages site is not changed until this branch is reviewed and merged. OAuth is not active until a Supabase project and provider credentials are configured.
