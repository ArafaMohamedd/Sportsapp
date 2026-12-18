# Sports App

Sports App is a Flutter app for following football. You start at a country, open its leagues, then move into a league's teams, a team's players and the league's top scorers, all from live data instead of hard-coded lists. It also has an onboarding flow and Google sign-in, so a new user gets through the first screens quickly. It was the final project of my ITI Flutter track.

## What it does

- Splash screen and an onboarding flow for first launch
- Sign-in with Firebase Authentication and Google
- Countries list, then the leagues in that country
- League screen, then its teams, and a team's squad with player details
- Top scorers for a league, ranked
- Search on the lists, a side menu for navigation, and sharing a player's data
- Live data from [AllSportsAPI](https://allsportsapi.com/) through a repository and Cubit per endpoint

## Built with

- Flutter and Dart (Dart SDK 3.1 and up)
- `flutter_bloc` and `bloc`, with a separate Cubit and state class for countries, leagues, teams, players and top scorers
- `go_router` for the routes, plus `get` in a few places
- `http` for the API calls, with one repository per endpoint in `lib/model/repository`
- `firebase_auth` and `google_sign_in` for sign-in
- `rive` and `animations` for the splash and onboarding animation
- `country_picker`, `geocode`, `share_plus`, `dots_indicator` and `font_awesome_flutter` for the rest of the UI

## My role

This was the final project of my ITI Flutter track at the Information Technology Institute, built with a team of other trainees. We split the screens and the API layer between us and put the app together over the course.

## Running it

```bash
flutter pub get
flutter run
```

The sports data comes from [allsportsapi.com](https://allsportsapi.com/) and
needs an API key. The key is not stored in the source; pass it at build time:

```bash
flutter run \
  --dart-define=ALLSPORTS_API_KEY=your_key \
  --dart-define=ALLSPORTS_API_KEY_LEAGUES=your_second_key
```

`ALLSPORTS_API_KEY` covers countries, teams, players and top scorers.
`ALLSPORTS_API_KEY_LEAGUES` is the separate key used for the leagues request.
Without them the app opens, but every list that comes from the API stays empty.
