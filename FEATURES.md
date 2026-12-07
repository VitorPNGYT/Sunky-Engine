# Sunky Engine - Features and status

This document distinguishes features inherited from Psych Engine Mobile 0.7.3 from Sunky Engine-specific changes. A listed feature is not necessarily verified on a physical Android device yet.

## Visual identity and themes

- Blue, dark-blue, and white Sunky Engine interface.
- The custom Sunky Engine logo is used as the Android launcher icon and repository banner, not as decoration inside the game menus.
- The original title-screen background and title artwork are preserved.
- Theme selector with persistent selection.
- Sunky Classic uses the custom cereal-bowl background.
- Troll, Shrek, and Jarvis themes have their own theme artwork.
- Specialist, Skeleton, Clip, and Alan themes are marked **(WIP)**.

## Main menu and navigation

- Responsive rounded-card main menu with a two-column layout on wider screens and a single-column layout on narrower screens.
- Cards include titles, short descriptions, and a blue selected state.
- Mouse/touch selection and keyboard/controller navigation.
- The editor hub is opened through the existing debug editor shortcut (debug_1; mobile virtual-pad C).
- Existing mobile virtual-pad navigation remains available.

## Gameplay and content

- Story Mode and Freeplay are inherited from the base engine.
- Freeplay song entries are presented in rounded blue cards.
- Freeplay lists songs from unlocked weeks and installed mods.
- If no songs are available, Freeplay displays an explanation and a Back action instead of trying to access a missing song entry.
- Gameplay systems, scoring, note charts, characters, and stages remain based on the upstream engine.

## Mod management

- The Mod Manager lists detected mods.
- It supports enabling, disabling, reordering, and reloading mods.
- Mod settings are available when a mod supplies them.
- These systems are inherited from the base engine and have received Sunky blue visual changes.

## Creator tools

The editor hub provides the following tools:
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

The Sunky addition creates a new starter folder under the engine's mods directory. It avoids overwriting an existing starter folder and generates a pack.json, a root README, and common folders for data, scripts, songs, characters, stages, weeks, images, music, sounds, custom events, and custom note types.

This is a folder/template generator, not a full visual mod editor. It does not create charts, draw sprites, compose music, or automatically package a finished mod.

## Settings

- Settings options are organized into rounded blue cards.
- Existing controls, graphics, visuals/UI, gameplay, and note-color configuration remain available.
- Theme selection is available from the settings menu.
- Mobile navigation is supported.

## Android and known limitations

- The project targets Android through the Psych Engine Mobile build system.
- A GitHub Actions workflow is configured to build and upload an APK artifact.
- The 0.1 Beta Android release build completed successfully through GitHub Actions, and the 0.1 build has been installed and tested on an Android device.
- The 0.2 changes still need a fresh successful build and physical-device regression test.
- Touch navigation, file permissions, mod-folder access, and editor behavior still need testing on Android.
- Specialist, Skeleton, Clip, and Alan theme artwork/presentation are still in progress.
- A dedicated visual mod editor, character/sprite drawing workspace, song/audio editor, and one-click mod packaging workflow are not implemented yet.

## Release criteria

Do not label the project 1.0 until all of the following are done:
1. Android dependency setup and release compilation succeed.
2. The APK installs and launches on a real Android device.
3. Main menu, Freeplay, Settings, Mod Manager, and Creator Tools are tested.
4. A sample mod can be created, detected, enabled, and loaded.
5. The upstream license and credits remain included.
6. Remaining limitations are documented and no critical startup or navigation bugs remain.
