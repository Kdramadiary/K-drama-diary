# K-Drama Diary — V5

## What changed
- Replaced TVmaze search with TMDB, which supports localized TV-series data, Russian descriptions, cast/credits and actor profile images.
- Search results are restricted to series whose original language is Korean.
- When you add a drama, the site imports its Russian synopsis (only Russian is displayed), poster, actor names and photos, episode count, genres, year and TMDB rating when available.
- In My Library, the word “Edit” is gone. Click a drama poster to open its details: Russian synopsis, actor photo gallery, TMDB rating and your own rating.
- The details window has a button to edit your personal watch record.

## First-time setup
1. Open `index.html` in a browser while connected to the internet.
2. Create a free TMDB account and request a developer API key at https://www.themoviedb.org/settings/api
3. Paste the TMDB API key (the v3 API key) into the field on the Search page and press “Save key”.
4. Search for a Korean drama in English or Russian.

TMDB API documentation: https://developer.themoviedb.org/docs/getting-started
TMDB is free for non-commercial use subject to its terms and attribution requirements. This is a personal, non-commercial diary.

## Important notes
- The synopsis prefers Russian. If TMDB has no Russian synopsis, the app falls back to the English synopsis. If neither is available, it shows a short unavailable message.
- Actor photos depend on whether TMDB has a profile image for that actor.
- Ratings shown in the details window are TMDB community ratings. Your own diary rating is stored separately.
- Your entries and API key are stored in localStorage in this browser on this device. This version does not yet sync between phone and computer.
- The app displays TMDB attribution in its interface and uses TMDB image assets.
