# Sunky Engine - Features and status

This document distinguishes features inherited from Psych Engine Mobile 0.7.3 from Sunky Engine-specific changes. Sunky Engine 0.2.0 is the first official release; individual feature limitations are listed below.

## Visual identity and themes

- Blue, dark-blue, and white Sunky Engine interface.
- The custom Sunky Engine logo is used as the Android launcher icon and repository banner, not as decoration inside the game menus.
- The original title-screen background and title artwork are preserved.
- Theme selector with persistent selection.
- Sunky Classic uses the custom cereal-bowl background.
- Troll, Shrek, and Jarvis themes have their own theme artwork.
- Specialist, Clipa, and Alan themes are included. Skeleton Edition has been removed.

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
- Modding Tools

The editors above are inherited from the base engine unless explicitly described as a Sunky Engine addition.

### Mod Template Creator

The Sunky addition creates a new starter folder under the engine's mods directory. It avoids overwriting an existing starter folder and generates a pack.json, a root README, and common folders for data, scripts, songs, characters, stages, weeks, images, music, sounds, custom events, and custom note types.

This is a folder/template generator, not a full visual mod editor. It does not create charts, draw sprites, compose music, or automatically package a finished mod.


## Experimental Modder's Lab (0.2.1 development branch)

The separate `feature/0.2.1-modders-lab` branch adds a new entry to the existing Editor Hub. Existing menu entries, themes, gameplay, and editor implementations are retained.

- **Chart Assistant:** read-only scan of JSON files under the selected mod's `data` folder; counts sections and note entries and flags missing/invalid BPM or chart data.
- **Character Workshop:** opens the existing Character Editor, preserving the established character workflow.
- **Audio Lab:** inventories OGG, MP3, and WAV files in the selected mod's `songs` folder and counts Inst, Voices, and other tracks. It is an inventory/check tool, not a waveform editor or audio mixer.
- **Event Builder:** creates a Lua custom-event starter file in `custom_events`; it chooses a new filename and never overwrites an existing file.
- **Asset Inspector:** read-only check of `pack.json`, expected mod folders, and total file count. It does not repair, move, or delete assets.

These tools require a selected mod directory in the Editor Hub. The branch still needs a successful Android build and hands-on testing before it can be called a release.

## Settings

- Settings options are organized into rounded blue cards.
- Existing controls, graphics, visuals/UI, gameplay, and note-color configuration remain available.
- Theme selection is available from the settings menu.
- Mobile navigation is supported.

## Android and known limitations

- The project targets Android through the Psych Engine Mobile build system.
- A GitHub Actions workflow is configured to build and upload an APK artifact.
- The 0.2.0 Android release build completed successfully through GitHub Actions and was installed and tested on an Android device.
- Touch navigation, file permissions, mod-folder access, and editor behavior still need testing on Android.
- Specialist, Clipa, and Alan artwork previews still need to be packaged as game assets.
- A dedicated visual mod editor, character/sprite drawing workspace, song/audio editor, and one-click mod packaging workflow are not implemented yet.

## Release status

Version 0.2.0 is the first official Sunky Engine release. The Android release build succeeds in GitHub Actions and has been installed and tested on an Android device. This does not imply that every inherited editor or every theme is fully complete; known limitations remain documented above.
