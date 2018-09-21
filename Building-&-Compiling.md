You need a D compiler. I recommend [`LDC2`](https://github.com/ldc-developers/ldc/releases), if you have that you can just run `build.sh` with MinGW or Git Bash. Read the build script to figure out what needs to be done. You also need the [Microsoft Visual Studio Build Tools](https://visualstudio.microsoft.com/downloads/#vs-2017).

To compile with debug information, just run `./build.sh`.

The build script can also compile one module at a time, but only one.

- `./build.sh setup`
- `./build.sh launcher`
- `./build.sh updater`
- `./build.sh deflector`

Additionally, `copy` will move license information and external libraries to the build path.

- `./build.sh copy`

To compile for release, add `all` and `clean`.

- `./build.sh all clean`

You need `rcedit.exe` on your system `PATH` variable to add the icon to the executable. Get that from https://github.com/electron/rcedit.

To build the installer, use [Inno Setup](http://www.jrsoftware.org/isinfo.php). Install it (you don't need anything other than the minimal confguration) and right click `installer.iss` in the repository root. Select `Compile` in the context menu. This will use the files in the form of `<tag>-<branch>`, where `<tag>` is the version number and `<branch>` is probably `master`.

For example, building version 0.2.1's installer would require running `./build.sh all clean`, then right-clicking `installer.iss` and selecting `Compile`. The Inno Setup will take the executables and dependencies from `build/0.2.1-master` and compile to `build/SearchDeflector-Installer.exe`.
