# Coffee Shop App

Flutter UI for the Coffee Shop App design.

## Attribution

Coffee Shop App UI UX Design by Abdul Sarkar - Figma Community - CC BY 4.0 - https://www.figma.com/community/file/1323284891091577109

License recorded by the repository owner: CC BY 4.0 - Figma Community free file - confirmed by owner 2026-12-20 - icons and photos approved by owner.

Fonts: Sora (SIL Open Font License) and Roboto Light (SIL Open Font License).

## Getting started

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter analyze
flutter test
flutter build web
```

## Screens

- Onboarding
- Home with category filters, search, and product cards
- Product detail with size selection
- Favorite, cart, and notifications tabs

Favorite, cart, and notifications appear as home tab icons in the Figma file without dedicated frames. Those tabs use the same tokens and local data.

## Asset notes

Images and icons were exported from the authorized Figma file. The home card image `assets/images/coffee_cappuccino_chocolate.png` includes a Netmeds watermark that is present in the source Figma fill. Status bar chrome from the frames is left to the platform.

The Figma file had no prototype interactions, motion tracks, or design variables. Screen motion is limited to subtle entrance and selection feedback, and it respects reduced-motion settings. The detail hero uses the designed 375px image, so size chips can sit below the first viewport on a 375x812 frame and remain reachable by scrolling. Home cards keep the Figma spelling "Cappucino".

Linux validation covers analyze, widget tests, and web build. iOS and macOS runtime were not exercised on this Linux environment.
