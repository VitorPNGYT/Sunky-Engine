# Sunky Engine

![Sunky Engine](art/sunky-engine-logo.png)

A mobile-focused Friday Night Funkin' engine based on Psych Engine Mobile 0.7.3, with a blue Sunky-inspired interface and tools for creating and managing mods.

## Project status

**Latest release: 0.2.0 (first official release).**

Sunky Engine is an independent community project. Version 0.2.0 is the first official Sunky Engine release. It adds a responsive card-based interface, selectable visual themes, an editor-hub Mod Template Creator, and starter mod tooling while preserving the upstream engine's gameplay and creator systems.

## Current features

- Responsive rounded-card main menu with touch, keyboard, and controller navigation.
- Blue-themed settings cards and Freeplay song cards.
- Selectable visual themes. Sunky Classic uses the custom cereal-bowl background; Troll, Shrek, and Jarvis have their own theme artwork.
- Specialist, Skeleton, Clip, and Alan themes are marked **(WIP)** while their artwork and presentation are unfinished.
- Sunky Engine logo used for the Android launcher icon and this repository's project banner. The original title-screen background and title artwork are preserved.
- Mod Manager with Sunky blue styling and inherited mod enable/disable and load-order management.
- Existing editor hub, opened with the debug editor shortcut (debug_1; mobile virtual-pad C).
- Existing chart, character, week, dialogue, portrait, and note-splash editors.
- Mod Template Creator that creates a starter mod folder without overwriting an existing one.
- Android virtual controls and mobile-oriented support inherited from Psych Engine Mobile.

See [FEATURES.md](FEATURES.md) for the feature list, controls, and known limitations.

## Android builds

The repository includes a GitHub Actions workflow that attempts to build a release APK:

1. Open the repository's **Actions** tab.
2. Select **Build Sunky Engine for Android**.
3. Open the latest run and wait for a successful result.
4. Download the **Sunky-Engine-Android** artifact.

An artifact is only available when the build completes successfully. The 0.2.0 Android release APK completed successfully in GitHub Actions and was installed and tested on an Android device. This is the first official Sunky Engine release.

## Building locally

See [BUILDING.md](BUILDING.md) for the upstream build instructions. Android builds require the appropriate Haxe, HaxeFlixel, Android SDK/NDK, and library setup.

The repository does not include a signing keystore. Configure your own signing credentials locally when preparing a signed release.

## Security

Never commit signing keystores, passwords, API keys, or other private credentials.

## Credits and licensing

Sunky Engine is based on [Psych Engine Mobile 0.7.3](https://github.com/FunkinPortingMobile/Psych-Engine-0.7.3-Mobile). The upstream project and its contributors retain credit for their work.

### Psych Engine Mobile

- [HomuHomu833](https://www.youtube.com/@HomuHomu833) — Head Porter of Psych Engine Mobile; credited in the upstream source as the author of `linc_luajit-rewriten`.
- [StarNova](https://youtube.com/@starnovaoficial) and [LumiCoder / FNF BR](https://youtube.com/@fnf-br) — Mobile port programmers, as credited by the upstream project.
- [GaboXey](https://youtube.com/@gaboxey) — Creator of the upstream mobile port's credit icons.

### Original Psych Engine

- [Shadow Mario](https://ko-fi.com/shadowmario) — Main Programmer and Head of Psych Engine.
- [Riveren](https://twitter.com/riverennn) — Main Artist/Animator of Psych Engine.

See the [upstream Psych Engine Mobile credits](https://github.com/FunkinPortingMobile/Psych-Engine-0.7.3-Mobile/blob/master/source/states/CreditsState.hx) and [upstream repository](https://github.com/FunkinPortingMobile/Psych-Engine-0.7.3-Mobile) for the complete original attribution. See [LICENSE](LICENSE) for the applicable license.

Sunky Engine-specific changes are maintained in this repository.
