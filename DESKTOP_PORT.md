# Sunky Engine Desktop Port (0.2.0)

This branch starts the desktop port while keeping the Android 0.2.0 release line intact.

## Supported desktop targets

- Windows
- Linux
- macOS

The project is based on Psych Engine Mobile 0.7.3. Its shared HaxeFlixel/Lime project already contains desktop target configuration in `Project.xml`, and much of the mobile-only code is guarded by the `mobile` compile define. This is a starting point, not proof that every desktop target currently builds or that every editor/mod workflow is fully tested.

## Build status

Desktop builds are experimental until the Windows, Linux, and macOS GitHub Actions jobs all complete successfully and the resulting applications are launched and smoke-tested.

The workflow is in `.github/workflows/desktop-build.yml`. Run it from the Actions tab while this branch is selected. Each successful job uploads a platform-specific artifact.

## Local prerequisites

Install Git, Haxe 4.3.7 (or a compatible version), and the native compiler/toolchain for your operating system.

Install the Haxe libraries declared by `hmm.json`:

```sh
haxelib install hmm
haxelib run hmm setup
haxelib run hmm install
haxelib run lime rebuild hxcpp
```

Then build one target:

```sh
haxelib run lime build windows -release
haxelib run lime build linux -release
haxelib run lime build mac -release
```

Build the target matching your operating system/toolchain unless you have a configured cross-compilation environment.

Linux additionally needs a C++ compiler and the VLC, OpenGL, X11, and ALSA development packages. Windows needs the Visual C++ build tools. macOS needs Xcode Command Line Tools.

## Porting rules

- Android remains supported and must not be regressed by desktop changes.
- Keep the existing 0.2.0 interface, themes, editors, and project structure.
- Do not remove mobile controls; they remain compiled for mobile targets only.
- Desktop must use normal keyboard, mouse, and supported gamepad input.
- Mods and user data must use desktop-safe writable directories. Review every mobile storage path before claiming desktop mod support.
- Do not mark a platform stable until its build and runtime smoke tests pass.
