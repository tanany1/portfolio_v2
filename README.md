# My Portfolio

Ahmed Mohamed Ali’s Flutter portfolio covers mobile and desktop applications, web platforms, AI tools and interactive installations.

[Browse project descriptions](projects/README.md)

## Local development

Use Flutter stable with Dart 3.13 or later. Run the following from the repository root.

```sh
flutter pub get
flutter run -d chrome
```

The first visit follows the device color scheme. The header switch saves the visitor’s choice on the device. The contact form prepares a message in the visitor’s email app. Sending happens there.

## Content

Edit [the project catalog](lib/core/utils/app_constants.dart) and run `dart tool/project_readmes.dart` to regenerate the public project descriptions. Featured entries reference matching SVG files in `assets/covers/`. Use [social_links.dart](lib/core/utils/social_links.dart) for the résumé and contact links. Keep internal setup guides, credentials and guest data outside the site.

## Verify and build

```sh
dart tool/project_readmes.dart --check
flutter analyze
flutter test
flutter build web --release --base-href /portfolio_v2/
```

The base path matches the GitHub Pages workflow. Serve the contents of `build/web` under that path.
