# Sunky Engine Desktop Port (0.2.0)

This branch starts the desktop port while keeping the Android 0.2.0 release line intact.

## Supported desktop targets

- Windows
- Linux

macOS is not part of the current desktop port scope.

The project is based on Psych Engine Mobile 0.7.3. Its shared HaxeFlixel/Lime project already contains desktop target configuration in `Project.xml`, and much of the mobile-only code is guarded by the `mobile` compile define. The desktop workflow filters Android/iOS-only Haxe libraries in a temporary copy of `hmm.json`; the tracked dependency manifest remains unchanged. Discord Rich Presence stays enabled for Android and is temporarily disabled on desktop until a compatible desktop binding is validated.

## Build status

Desktop builds are experimental until the Windows and Linux GitHub Actions jobs both complete successfully and the resulting applications are launched and smoke-tested.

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
```

Build the target matching your operating system/toolchain unless you have a configured cross-compilation environment.

Linux additionally needs a C++ compiler and the VLC, OpenGL, X11, and ALSA development packages. Windows needs the Visual C++ build tools.

## Porting rules

- Android remains supported and must not be regressed by desktop changes.
- Keep the existing 0.2.0 interface, themes, editors, and project structure.
- Do not remove mobile controls; they remain compiled for mobile targets only.
- Desktop must use normal keyboard, mouse, and supported gamepad input.
- Desktop builds must not install Android/iOS-only libraries from the shared dependency manifest.
- Do not enable desktop Discord RPC until its native binding and runtime behavior are validated.
- Mods and user data must use desktop-safe writable directories. Review every mobile storage path before claiming desktop mod support.
- Do not mark a platform stable until its build and runtime smoke tests pass.
