# Foodgo

A Flutter food ordering app built from the Foodgo Figma design.

## Screens

- Splash
- Login and Register (connected to the Shoply auth API)
- Home: search, categories, favourites
- Product detail: spicy level, portion, price
- Payment and success popup
- User profile and order history

## Run

```
flutter pub get
flutter run
```

## Test

```
flutter test
```

## Notes

- Login and Register call `https://shoply-kj50.onrender.com/api/auth`. The server can take up to a minute to wake up.
- The menu, payment, profile edits and order history stay in the app only (no API for them).
