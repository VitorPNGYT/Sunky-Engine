# Sunky Engine

![Sunky Engine](art/sunky-engine-logo.png)

A mobile-focused Friday Night Funkin' engine based on Psych Engine Mobile 0.7.3, with a blue Sunky-inspired interface and tools for creating and managing mods.

## Project status

**Latest official release: 0.2.0.**

Version 0.2.1 is in development on the `feature/0.2.1-modders-lab` branch. This branch adds an experimental Modder's Lab to the existing Editor Hub. Its Android APK build completed successfully in GitHub Actions on December 9, 2026, but the new tools still need hands-on runtime and device testing. It is not an official release yet.

Sunky Engine is an independent community project. Version 0.2.0 is the first official Sunky Engine release. It adds a responsive card-based interface, selectable visual themes, an editor-hub Mod Template Creator, and starter mod tooling while preserving the upstream engine's gameplay and creator systems.

## Current features

- Responsive rounded-card main menu with touch, keyboard, and controller navigation.
- Blue-themed settings cards and Freeplay song cards.
- Selectable visual themes. Sunky Classic uses the custom cereal-bowl background; Troll, Shrek, and Jarvis have their own theme artwork.
- Specialist, Clipa, and Alan themes are included in the selector with their own color identities. Skeleton Edition has been removed.
- Sunky Engine logo used for the Android launcher icon and this repository's project banner. The original title-screen background and title artwork are preserved.
- Mod Manager with Sunky blue styling and inherited mod enable/disable and load-order management.
- Existing editor hub, opened with the debug editor shortcut (debug_1; mobile virtual-pad C).
- Existing chart, character, week, dialogue, portrait, note-splash, Mod Template Creator, and Modding Tools editors.
- Mod Template Creator that creates a starter mod folder without overwriting an existing one.
- Experimental Modder's Lab on the `feature/0.2.1-modders-lab` development branch, with Chart Assistant, Character Workshop, Audio Lab, Event Builder, and Asset Inspector.
- Android virtual controls and mobile-oriented support inherited from Psych Engine Mobile.

See [FEATURES.md](FEATURES.md) for the detailed feature list, controls, and known limitations.

## Android builds

The repository includes a GitHub Actions workflow to build a release APK:

1. Open the repository's **Actions** tab.
2. Select **Build Sunky Engine for Android**.
3. Open the relevant workflow run and confirm that its conclusion is **success**.
4. Download the **Sunky-Engine-Android** artifact.

The 0.2.1 development-branch Android build completed successfully in GitHub Actions on December 9, 2026, and the APK artifact was available when checked. A successful build confirms that an APK was generated; it does not replace installation, launch, device compatibility, or gameplay testing. Version 0.2.0 remains the latest official release.

## Building locally

See [BUILDING.md](BUILDING.md) for the upstream build instructions. Android builds require the appropriate Haxe, HaxeFlixel, Android SDK/NDK, and library setup.

The repository does not include a signing keystore. Configure your own signing credentials locally when preparing a signed release.

## Security

Never commit signing keystores, passwords, API keys, or other private credentials.

## Credits and licensing

Sunky Engine is based on [Psych Engine Mobile 0.7.3](https://github.com/FunkinPortingMobile/Psych-Engine-0.7.3-Mobile). The upstream project and its contributors retain credit for their work. See [LICENSE](LICENSE) and the upstream repository for applicable notices.

Sunky Engine-specific changes are maintained in this repository.
