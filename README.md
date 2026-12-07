# Sunky Engine

A mobile-focused Friday Night Funkin' engine based on Psych Engine Mobile 0.7.3.

## Project status

**Version 0.1.0 - Customization and compatibility work in progress.**

Sunky Engine is an independent community project. The current build keeps the upstream engine's gameplay and creator systems while adding Sunky branding, a more accessible creator-tools entry, and starter mod tooling.

## Current features

- Sunky Engine identity across the title screen and main menu.
- Custom main-menu buttons and responsive vertical spacing.
- Freeplay, including a safe empty-library screen when no songs are available.
- Sunky-themed settings and mod manager screens.
- Mod enable/disable and load-order management inherited from the base engine.
- Creator Tools entry in the main menu.
- Existing chart, character, week, dialogue, portrait and note-splash editors.
- Mod Template Creator that creates a starter mod folder without overwriting an existing one.
- Android virtual controls and mobile-oriented support inherited from Psych Engine Mobile.

See [FEATURES.md](FEATURES.md) for the feature list, controls, and known limitations.

## Android builds

The repository includes a GitHub Actions workflow that attempts to build a release APK:

1. Open the repository's **Actions** tab.
2. Select **Build Sunky Engine for Android**.
3. Open the latest run and wait for a successful result.
4. Download the **Sunky-Engine-Android** artifact.

An artifact is only available when the build completes successfully. A successful workflow has not yet been confirmed, so do not treat the project as a tested APK release.

## Building locally

See [BUILDING.md](BUILDING.md) for the upstream build instructions. Android builds require the appropriate Haxe, HaxeFlixel, Android SDK/NDK and library setup.

The repository does not include a signing keystore. Configure your own signing credentials locally when preparing a signed release.

## Security

Never commit signing keystores, passwords, API keys, or other private credentials.

## Credits and licensing

Sunky Engine is based on [Psych Engine Mobile 0.7.3](https://github.com/FunkinPortingMobile/Psych-Engine-0.7.3-Mobile). The upstream project and its contributors retain credit for their work. See [LICENSE](LICENSE) and the upstream repository for applicable notices.

Sunky Engine-specific changes are maintained in this repository.
