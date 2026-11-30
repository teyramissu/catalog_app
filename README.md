# catalog_app

# Tey Makeup Catalog (Lab 02)

Name: TAGAO, ALTHEA KRISSA S.
Section: BSIT251A

## Layout choices and breakpoints
I used LayoutBuilder to read the available width. Below 600 px the catalog shows a ListView.builder of ProductTiles, from 600 to 839 px a two-column GridView.builder, and from 840 px up a three-column grid, following the Material 3 window size class breakpoints. The cards use AspectRatio so the images do not stretch, and the text uses ellipsis so it does not overflow when the font size is larger. Both the light and dark themes come from one seed color using ColorScheme.fromSeed, and the AppBar button switches between them.

## Screenshots
See the `screenshots/` folder: list, 2-column grid, 3-column grid, detail screen, and dark mode.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
