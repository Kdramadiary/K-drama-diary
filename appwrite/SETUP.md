# K-Drama Diary — Appwrite sign-in and cloud sync preparation

This project is a static GitHub Pages website. Appwrite's Web SDK can handle browser-based OAuth sign-in and private user-owned documents.

## Important preservation rules

- The browser diary remains the source of truth until the user explicitly enables cloud sync.
- Never clear or overwrite local diary data during sign-in.
- Before the first upload, create and verify a downloadable backup.
- If a cloud diary already exists, compare it with local data and ask the user before choosing or merging either copy. Never silently replace one with the other.
- Sync only the allowlisted diary keys listed below.
- Never upload `kdrama-tmdb-key-v1`, OAuth secrets, or any other credentials.

Allowlisted keys:
- `kdrama-diary-v1`
- `kdrama-actors-v1`
- `kdrama-activity-v1`
- `kdrama-watch-days-v1`
- `kdrama-watch-events-v2`
- `kdd-faves-v1`
- `kdrama-site-language-v1`
- `kdrama-wrapped-opened-*` (yearly flags)

## 1. Create and configure an Appwrite project

1. Create an Appwrite Cloud project.
2. In Project > Platforms, add a Web platform for the exact GitHub Pages hostname: `khaenkoalisa-code.github.io`.
3. Use these public client configuration values for this project:
   - Endpoint: `https://nyc.cloud.appwrite.io/v1`
   - Project ID: `6b19d7f8001dde40a3c6`
   These are public client configuration values, not secrets.
4. Under Auth > Settings / Social providers, enable Google and Apple and complete each provider's developer-console setup.
5. Register the callback URL shown by Appwrite with each OAuth provider. Keep provider client secrets and private keys only in Appwrite's provider settings; never put them in this repository.

Appwrite's browser flow uses `Account.createOAuth2Session` with the selected OAuth provider and success/failure URLs. The SDK and provider setup must be tested against the configured project before enabling the buttons in the live diary.

## 2. Create private cloud storage

1. Create a DocumentsDB database.
2. Create a collection named `diary_data`.
3. Enable document-level security.
4. Do not grant collection-wide read, update, or delete access to all authenticated users.
5. The client should create one document per signed-in account, with a stable document ID derived from the Appwrite user ID.
6. Grant each document read, update, and delete permissions only to its owning user. Grant only the minimum collection-level permission needed to create a document.
7. Test with two separate accounts and confirm neither can read or change the other's diary.

The browser must use the Appwrite client SDK and the current user's session. Never place an Appwrite API key or server secret in frontend code.

## 3. Safe first-time sync behavior

- Sign-in alone must not upload, download, or modify diary data.
- After sign-in, show whether a cloud copy exists and whether local data exists.
- If only local data exists, offer an explicit first backup/upload after a fresh export.
- If only cloud data exists, offer an explicit restore after a fresh local export.
- If both exist, show a conflict/merge choice and preserve a backup of both copies before applying it.
- If sync fails, keep local data unchanged and show a clear error.
- Exclude the TMDB key in every direction.

## 4. What is not configured yet

No Appwrite project, database, OAuth provider credentials, or live cloud sync is configured by this repository. Do not enable sign-in or sync until the project endpoint, project ID, database ID, and collection ID have been supplied through the intended setup process and the permission tests pass.

Appwrite's privacy policy says users under 18 must involve a parent or guardian when providing personal data. Follow the provider's current account and privacy requirements.
