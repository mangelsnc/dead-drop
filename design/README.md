# Design

Source artwork for DeadDrop.

- `assets/icon-1024.png` — the app icon at full size: a drop inside a
  scanner frame. It is a reference copy, not a build input. Nothing
  generates the platform icons from it; each platform keeps its own sized
  copies, and changing the icon means replacing all of them:
  - `app/assets/branding/app_icon.png` (shown on the home screen)
  - `app/android/app/src/main/res/mipmap-*/ic_launcher.png`
  - `app/ios/Runner/Assets.xcassets/AppIcon.appiconset/`
  - `app/macos/Runner/Assets.xcassets/AppIcon.appiconset/`
  - `app/windows/runner/resources/app_icon.ico`
  - `site/icon.png` and `site/favicon.png` (the website)

The colours live in [`app/lib/ui/theme.dart`](../app/lib/ui/theme.dart),
and the website copies them in [`site/style.css`](../site/style.css).
Body text sits on the muted accent (`#5A4FD1`) or uses the light one
(`#9D93FA`); the base accent (`#7C6FF7`) is for graphics only, because
under white text it falls short of WCAG AA. The ratios are pinned by
[`app/test/theme_contrast_test.dart`](../app/test/theme_contrast_test.dart).

The interface itself is not mocked up here. It lives in
[`app/lib/ui/`](../app/lib/ui/), and the widget tests under
[`app/test/`](../app/test/) are what pin how it behaves.
