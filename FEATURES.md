# Sunky Engine — Features and status

**Current development update:** 0.2.1 — Modder's Lab Update  
**Latest official release:** 0.2.0  
**Development branch:** `feature/0.2.1-modders-lab`

This document distinguishes features inherited from Psych Engine Mobile 0.7.3 from Sunky Engine-specific additions. Features described under 0.2.1 are part of the development branch and must not be treated as a stable release until the new build and runtime checks are complete.

## Version 0.2.1 — Modder's Lab Update

The main goal of this update is to improve the workflow for people creating Friday Night Funkin' mods. The new utilities are available through the existing Editor Hub. Existing editor entries and navigation are retained.

### Modder's Lab

- **Chart Assistant:** read-only scan of JSON files under the selected mod's `data` folder. Counts chart files and valid note entries and flags missing or invalid BPM, malformed sections, missing note arrays, and malformed note entries. It does not rewrite charts.
- **Character Workshop:** an additional entry point to the established Psych Character Editor. It retains the existing editor workflow, including character selection, sprite/image path, scale, position, camera position, flip and antialiasing settings, health icon and health-bar color, vocals file, animation definitions, per-animation offsets, preview, and character JSON export. It is not a replacement editor.
- **Audio Lab:** inventories OGG, MP3, and WAV files in the selected mod's `songs` folder; breaks down formats and counts Inst, Voices, and other tracks; reports unpaired folders, duplicate stem names across supported formats, unsupported audio formats, and unreadable folders. It is not a waveform editor or audio mixer.
- **Event Builder:** creates a Lua custom-event starter file in `custom_events`, with comments explaining chart event parameters and a debug example. It selects a new filename when the default already exists and does not overwrite an existing file.
- **Asset Inspector:** read-only check of `pack.json`, required `data`/`songs` folders, optional mod-folder presence, total file count, and unreadable folders. Optional folders are not treated as errors when absent. It does not repair, move, or delete assets.

These tools require a valid selected mod directory in the Editor Hub.

### Mod Template Creator

The Sunky addition creates a new starter folder under the engine's mods directory. It avoids overwriting an existing starter folder and generates a `pack.json`, a root README, and common folders for data, scripts, songs, characters, stages, weeks, images, music, sounds, custom events, and custom note types.

The creator also offers a selectable list of original Lua starter scripts:

- Camera Beat Zoom
- Hide HUD
- Semi-Transparent Notes
- Starting Song Speed
- Health Bar Colors
- Beat Debug Logger
- Health Drain on Opponent Notes
- Health Gain on Hit
- Camera Follow Strength
- Screen Shake on Beat

The health-drain example applies damage on opponent non-sustain note hits and clamps health to a minimum above zero, so the example cannot kill the player. These scripts are editable examples, not copied scripts from other mods.

This is a folder/template generator, not a full visual mod editor. It does not create charts, draw sprites, compose music, or automatically package a finished mod.

## Visual identity and themes

- Blue, dark-blue, and white Sunky Engine interface.
- The custom Sunky Engine logo is used as the Android launcher icon and repository banner, not as decoration inside the game menus.
- The original title-screen background and title artwork are preserved.
- Theme selector with persistent selection.
- Sunky Classic uses the custom cereal-bowl background.
- Troll, Shrek, and JARVIS themes have their own theme artwork.
- Specialist, Clipa, and Alan themes are included in the selector. Their artwork previews still need to be packaged as game assets. Skeleton Edition has been removed.

## Main menu and navigation

- Responsive rounded-card main menu with a two-column layout on wider screens and a single-column layout on narrower screens.
- Cards include titles, short descriptions, and a blue selected state.
- Mouse/touch selection and keyboard/controller navigation.
- The editor hub is opened through the existing debug editor shortcut (`debug_1`; mobile virtual-pad C).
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

## Existing creator tools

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
- Modder's Lab (0.2.1)

The editors above are inherited from the base engine unless explicitly described as a Sunky Engine addition.

## Settings

- Settings options are organized into rounded blue cards.
- Existing controls, graphics, visuals/UI, gameplay, and note-color configuration remain available.
- Theme selection is available from the settings menu.
- Mobile navigation is supported.

## Android and known limitations

- The project targets Android through the Psych Engine Mobile build system.
- GitHub Actions provides an Android APK build workflow.
- A successful APK build only confirms that the configured pipeline produced an artifact. It does not confirm installation, launch, touch navigation, file permissions, mod-folder access, or correct runtime behavior of every editor and Modder's Lab tool.
- The 0.2.1 branch requires a fresh build of the latest commit and hands-on testing on supported devices before release.
- Specialist, Clipa, and Alan are complete palette-based themes with distinct accent and background colors. Dedicated illustrated backgrounds are outside the 0.2.1 theme scope.
- A dedicated visual mod editor, character/sprite drawing workspace, song/audio editor, and one-click mod packaging workflow are not implemented.

## Release status

Version 0.2.0 remains the latest official release. Version 0.2.1 — Modder's Lab Update is in development. Do not describe 0.2.1 as fully tested or release-ready until its latest commit builds successfully and the new tools have been checked at runtime.
