## Build Requirements

 - LDC2 (DMD >= v2.80) - https://github.com/ldc-developers/ldc/releases
 - Python 3.7 - https://www.python.org/downloads/windows/
 - Microsoft Visual Studio Build Tools - https://visualstudio.microsoft.com/downloads/#vs-2017
 - ISCC (Inno Setup 5 Compiler) - http://www.jrsoftware.org/isdl.php
 - rcedit - https://github.com/electron/rcedit/releases

You must have the following on your system path:
`ldc2.exe`, `python.exe` or `py.exe` (Python Launcher), `iscc.exe`, and `rcedit.exe`.

Wherever you have the VS Build Tools installed I'm sure is fine, LDC2 is pretty good about finding it.


## Directory Structure

By default, you are expected to have the repository cloned and the `source`,
`installer`, `icons`, and `libs` folders exactly where they are.
If you move them however, you can specify the new path with the `-sources` flag.

**Example:** `python build.py -m r -sources "mypath/source" "myotherpath/icons"`

The build script doesn't care which folder the files are in, as long as they are provided to the command line.

The default output path is by default `build`, but again that can be changed with `-out`.

When you compile, you will end up with a directory structure somewhat like the following.

```
build
├── bin
│   ├── deflector.exe
│   ├── libcurl.dll
│   ├── setup.exe
│   └── updater.exe
├── dist
│   └── SearchDeflector-Installer.exe
└── vars
    ├── engines.txt
    ├── issue.txt
    ├── license.txt
```

## Build Script Information

For testing, using the `-mode debug` option is recommended. It's faster to compile, and it
generates debug files (`*.pdb`) to make stack traces a little easier to understand.
You can remove these later with `python build.py -clean`.

For release, use `-mode release`. This will compile the installer to `dist/`.

The `-mode store` option isn't implimented yet, but it will eventually generate a package
for the Microsoft Store.

For more expansive documentation, see the
[source](https://github.com/spikespaz/search-deflector/blob/master/build.py)
of the build script. The `-help` argument should get you started though.

```
$ ./build.py -h
usage: build.py [-h] [-a] [-s] [-u] [-d] [-i] [-c] [-cp]
                [-m {r,release,s,store,d,debug}]
                [-sources [<path> [<path> ...]]] [-imports <path>]
                [-out <path>] [-v]

Search Deflector Build Script

optional arguments:
  -h, --help            show this help message and exit
  -a, -all              build setup, updater, and deflector binaries
  -s, -setup            build setup binary
  -u, -updater          build updater binary
  -d, -deflector        build deflector binary
  -i, -installer        build installer executable
  -c, -clean            remove object and debug files
  -cp, -copy            copy libraries and imports
  -m {r,release,s,store,d,debug}, -mode {r,release,s,store,d,debug}
                        build classic installer, store edition, or debug mode
  -sources [<path> [<path> ...]]
                        paths of the source files
  -imports <path>       path of modules imported by the source code
  -out <path>           path of the output files
  -v, -verbose          show log output
```

Note that if you're using the debug mode, your registry will not be set up properly to handle
the `microsoft-edge` protocol. You can either do it manually by looking
[here](https://github.com/spikespaz/search-deflector/blob/0.3.0/installer/installer.iss#L70-L104)
or run the installer once and set the install location to `build/bins`.
