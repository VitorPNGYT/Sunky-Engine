# Sunky Engine - Features and status

This document distinguishes features inherited from Psych Engine Mobile 0.7.3 from Sunky Engine-specific changes. A listed feature is not necessarily verified on a physical Android device yet.

## Main menu and navigation
- Sunky Engine title and tagline.
- Custom dark-and-yellow menu buttons.
- Menu layout adjusts button height and spacing to fit the screen.
- Creator Tools is available directly from the main menu.
- Existing mobile virtual-pad navigation remains available.

## Gameplay and content
- Story Mode and Freeplay are inherited from the base engine.
- Freeplay lists songs from unlocked weeks and installed mods.
- If no songs are available, Freeplay now displays an explanation and a Back action instead of trying to access a missing song entry.
- Gameplay systems, scoring, note charts, characters and stages remain based on the upstream engine.

## Mod management
- The Mod Manager lists detected mods.
- It supports enabling, disabling, reordering and reloading mods.
- Mod settings are available when a mod supplies them.
- These systems are inherited from the base engine and have received Sunky visual changes.

## Creator Tools
The main-menu Creator Tools entry opens the existing editor hub:
- Chart Editor
- Character Editor
- Week Editor
- Menu Character Editor
- Dialogue Editor
- Dialogue Portrait Editor
- Note Splash Debug
- Mod Template Creator

The editors above are inherited from the base engine unless explicitly described as a Sunky Engine addition.

### Mod Template Creator
The Sunky addition creates a new starter folder under the engine's mods directory. It avoids overwriting an existing starter folder and generates a pack.json, a root README, and common folders for data, scripts, songs, characters, stages, weeks, images, music, sounds, custom events and custom note types.

This is a folder/template generator, not a full visual mod editor. It does not create charts, draw sprites, compose music, or automatically package a finished mod.

## Settings
- The settings screen keeps the existing controls, graphics, visuals/UI, gameplay and note-color configuration.
- The screen has Sunky colors and mobile navigation.

## Android and known limitations
- The project targets Android through the Psych Engine Mobile build system.
- A GitHub Actions workflow is configured to build and upload an APK artifact.
- The Android build has not yet completed successfully. Dependency setup is still being repaired, so there is no confirmed installable APK.
- No physical-device test has been completed for this Sunky build.
- Touch navigation, file permissions, mod-folder access and editor behavior still need testing on Android.
- A dedicated visual mod editor, character/sprite drawing workspace, song/audio editor and one-click mod packaging workflow are not implemented yet.
- The current visual theme uses existing engine assets with code-drawn UI elements; it is not a fully original Sunky art pack.

## Release criteria
Do not label the project 1.0 until all of the following are done:
1. Android dependency setup and release compilation succeed.
2. The APK installs and launches on a real Android device.
3. Main menu, Freeplay, Settings, Mod Manager and Creator Tools are tested.
4. A sample mod can be created, detected, enabled and loaded.
5. The upstream license and credits remain included.
6. Remaining limitations are documented and no critical startup or navigation bugs remain.