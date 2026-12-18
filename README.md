# Sports App

A Flutter sports app for football, tennis, basketball and other sports, built
with the team at ITI. It pulls live data from several APIs (leagues, teams,
players, top scorers, countries) and includes onboarding, Firebase
authentication with Google sign-in, and location features.

## Screenshots

There are no screenshots for this project yet.

## Features

- Leagues, teams, players and top scorers for football and other sports
- Splash screen and onboarding flow
- Sign-in with Firebase Authentication and Google
- Search, side menu and share

## Tech stack

- Flutter and Dart
- `flutter_bloc` and `bloc` for state management
- `go_router` for navigation
- `http` for the sports API calls
- Firebase Authentication and `google_sign_in`
- `geocode` and `country_picker` for location and country selection

## API key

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

## Getting started

```bash
flutter pub get
flutter run
```
