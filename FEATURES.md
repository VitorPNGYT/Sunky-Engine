# Sunky Engine - Features and status

This document distinguishes features inherited from Psych Engine Mobile 0.7.3 from Sunky Engine-specific changes. Version 0.2.0 is the first official release. Version 0.2.1 is currently in development on the `feature/0.2.1-modders-lab` branch.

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

The existing Editor Hub provides:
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

The Sunky addition creates a new starter folder under the engine's mods directory. It avoids overwriting an existing starter folder and generates a pack.json, a root README, and common folders for data, scripts, songs, characters, stages, weeks, images, music, sounds, custom events, and custom note types. The creator also offers an optional checklist of original Lua starter scripts (camera beat zoom, HUD visibility, note opacity, starting scroll speed, health-bar colors, beat logging, non-lethal health drain on opponent notes, health gain on hit, camera follow strength, and beat screen shake); users choose which files are generated in the new mod's scripts folder. These are editable examples, not copied scripts from other mods.

This is a folder/template generator, not a full visual mod editor. It does not create charts, draw sprites, compose music, or automatically package a finished mod.

## Experimental Modder's Lab (0.2.1 development branch)

The `feature/0.2.1-modders-lab` branch adds a Modder's Lab entry to the existing Editor Hub. The existing editor entries and their navigation remain in place.

- **Chart Assistant:** read-only scan of JSON files under the selected mod's `data` folder; counts chart files and valid note entries and flags missing/invalid BPM, malformed sections, missing note arrays, and malformed note entries. It does not rewrite charts.
- **Character Editor / Character Workshop:** keeps the established Psych character editor and exposes it from the Modder's Lab. It supports character selection, sprite/image path, scale, position, camera position, flip and antialiasing settings, health icon and health-bar color, vocals file, animation definitions (prefix/symbol, frame rate, loop and indices), per-animation offsets, ghost preview, and character JSON export. The Workshop is an additional entry point, not a replacement editor.
- **Audio Lab:** inventories OGG, MP3, and WAV files in the selected mod's `songs` folder; breaks down formats and counts Inst, Voices, and other tracks; reports unpaired folders, duplicate stem names across supported formats, unsupported audio formats, and unreadable folders. It is not a waveform editor or audio mixer.
- **Event Builder:** creates a Lua custom-event starter file in `custom_events`, with comments explaining chart event parameters and a debug example. It selects a new filename when the default already exists and does not overwrite an existing file.
- **Asset Inspector:** read-only check of `pack.json`, required `data`/`songs` folders, optional mod-folder presence, total file count, and unreadable folders. Optional folders are not treated as errors when absent. It does not repair, move, or delete assets.

These tools require a valid selected mod directory in the Editor Hub. The Android APK workflow completed successfully for this development branch, but successful compilation does not prove that every tool works correctly at runtime. The tools still require hands-on testing on supported devices and with real mod folders before 0.2.1 can be considered release-ready.

## Settings

- Settings options are organized into rounded blue cards.
- Existing controls, graphics, visuals/UI, gameplay, and note-color configuration remain available.
- Theme selection is available from the settings menu.
- Mobile navigation is supported.

## Android and known limitations

- The project targets Android through the Psych Engine Mobile build system.
- GitHub Actions builds and uploads an Android APK artifact for the development branch.
- The 0.2.1 development-branch Android build completed successfully in GitHub Actions on December 9, 2026. The generated `Sunky-Engine-Android` artifact was present and had not expired at the time this documentation was updated.
- Build success confirms that the configured Android build pipeline produced an APK. It does not confirm installation, launch, touch navigation, file permissions, mod-folder access, or correct runtime behavior of every editor and Modder's Lab tool.
- Specialist, Clipa, and Alan artwork previews still need to be packaged as game assets.
- A dedicated visual mod editor, character/sprite drawing workspace, song/audio editor, and one-click mod packaging workflow are not implemented yet.

## Release status

Version 0.2.0 remains the first official release. Version 0.2.1 is a development branch, not an official release. Its Android build pipeline has completed successfully, but runtime/device testing and final review of the new tools remain outstanding. Do not describe 0.2.1 as fully tested or release-ready until those checks have been completed.
