# Building Obsoletium

Depending on what platform or features you need, the build process may
differ. After you've built a binary, running the
test suite to confirm that the binary works as intended is a good next step.

If you can reproduce a test failure, search for it in the
[Obsoletium issue tracker](https://github.com/Source-Authors/Obsoletium/issues) or
file a new issue.

## Table of contents

* [Supported platforms](#supported-platforms)
  * [Strategy](#strategy)
  * [Platform list](#platform-list)
  * [Supported toolchains](#supported-toolchains)
  * [Official binary platforms and toolchains](#official-binary-platforms-and-toolchains)
* [Building Obsoletium on supported platforms](#building-obsoletium-on-supported-platforms)
  * [Prerequisites](#prerequisites)
  * [CMake](#cmake)
    * [CMake options](#cmake-options)
    * [Linux and macOS](#linux-and-macos)
    * [Adding or changing projects](#adding-or-changing-projects)
  * [Windows](#windows)
    * [Windows Prerequisites](#windows-prerequisites)
    * [How to build games](#how-to-build-games)
    * [How to debug games](#how-to-debug-games)
    * [How to release games](#how-to-release-games)
    * [How to build Hammer](#how-to-build-hammer)
    * [How to debug Hammer](#how-to-debug-hammer)

## Supported platforms

This list of supported platforms is current as of the branch/release to
which it belongs.

### Strategy

There are three support tiers:

* **Tier 1**: These platforms represent the majority of Obsoletium users. Infrastructure has full test coverage.
  Test failures on tier 1 platforms will block releases.
* **Tier 2**: These platforms represent smaller segments of the Obsoletium user
  base. Infrastructure has full test coverage. Test failures on tier 2 platforms will block releases.
  Infrastructure issues may delay the release of binaries for these platforms.
* **Experimental**: May not compile or test suite may not pass. Releases are not created for these platforms. Test failures on experimental
  platforms do not block releases. Contributions to improve support for these
  platforms are welcome.

Platforms may move between tiers between major release lines. The table below
will reflect those changes.

### Platform list

Obsoletium compilation/execution support depends on operating system, architecture,
and libc version. The table below lists the support tier for each supported
combination. A list of [supported compile toolchains](#supported-toolchains) is
also supplied for tier 1 platforms.

**For production applications, run Obsoletium on supported platforms only.**

Obsoletium does not support a platform version if a vendor has expired support
for it. In other words, Obsoletium does not support running on End-of-Life (EoL)
platforms. This is true regardless of entries in the table below.

| Operating System | Architectures    | Versions                          | Support Type | Notes                                |
| ---------------- | ---------------- | --------------------------------- | ------------ | ------------------------------------ |
| GNU/Linux        | x64              | kernel >= 4.18[^1], glibc >= 2.28 | Experimental       | e.g. Ubuntu 20.04, Debian 10, RHEL 8 |
| GNU/Linux        | arm64            | kernel >= 4.18[^1], glibc >= 2.28 | Experimental       | e.g. Ubuntu 20.04, Debian 10, RHEL 8 |
| GNU/Linux        | loong64          | kernel >= 5.19, glibc >= 2.36     | Experimental |                                      |
| Windows          | x64              | >= Windows 10/Server 2016         | Tier 1       | [^2],                                |
| Windows          | arm64            | >= Windows 10                     | Experimental       |                                      |
| macOS            | x64              | >= 13.5                           | Experimental       | For notes about compilation see [^3] |
| macOS            | arm64            | >= 13.5                           | Experimental       |                                      |
| FreeBSD          | x64              | >= 13.2                           | Experimental |                                      |

[^1]: Older kernel versions may work.

[^2]: The Windows Subsystem for Linux (WSL) is not
    supported, but the GNU/Linux build process and binaries should work. The
    community will only address issues that reproduce on native GNU/Linux
    systems. Issues that only reproduce on WSL should be reported in the
    [WSL issue tracker](https://github.com/Microsoft/WSL/issues). Running the
    Windows binary (`hl2{_win64}.exe`) in WSL will not work without workarounds such as
    stdio redirection.

[^3]: Our macOS Binaries are compiled with 13.5 as a target. Xcode 16 is
    required to compile.

### Supported toolchains

Depending on the host platform, the selection of toolchains may vary.

| Operating System | Compiler Versions                                              |
| ---------------- | -------------------------------------------------------------- |
| Linux            | GCC >= 12.2 or Clang >= 19.1                                   |
| Windows          | Visual Studio >= 2022 with the Windows 11 SDK on a 64-bit host |
| macOS            | Xcode >= 16.3 (Apple LLVM >= 19)                               |

### Official binary platforms and toolchains

Binaries at <https://github.com/Source-Authors/Obsoletium/releases> are produced on:

| Binary package          | Platform and Toolchain                                        |
| ----------------------- | ------------------------------------------------------------- |
| darwin-x64              | macOS 13, Xcode 16 with -mmacosx-version-min=13.5             |
| darwin-arm64 (and .pkg) | macOS 13 (arm64), Xcode 16 with -mmacosx-version-min=13.5     |
| linux-arm64             | RHEL 8 with Clang 19.1 and gcc-toolset-14-libatomic-devel[^1] |
| linux-x64               | RHEL 8 with Clang 19.1 and gcc-toolset-14-libatomic-devel[^1] |
| win-arm64               | Windows Server 2022 (x64) with Visual Studio 2022             |
| win-x64                 | Windows Server 2022 (x64) with Visual Studio 2022             |

[^1]: Binaries produced on these systems are compatible with glibc >= 2.28
    and libstdc++ >= 6.0.25 (`GLIBCXX_3.4.25`). These are available on
    distributions natively supporting GCC 8.1 or higher, such as Debian 10,
    RHEL 8 and Ubuntu 20.04.

## Building Obsoletium on supported platforms

### Prerequisites

To run the games you need to _own_ ones. Check Steam store pages for Half-Life 2, Half-Life 2 Episode 1/2 or Portal and buy them. **Note you need ```steam_legacy``` branch for Half-Life 2 and episodes, as [`20th Anniversary Update`](https://www.half-life.com/en/halflife2/20th) not supported *yet***.

### CMake

CMake with Clang is the main build. VPC (the `create_*.bat` scripts below) still works and is kept
separately, the two don't depend on each other.

Windows needs the same thirdparty libraries as VPC, so run `build_game_thirdparty.bat x64` once from a
`x64 Native Tools Command Prompt for VS2022` first. You also need
[LLVM](https://github.com/llvm/llvm-project/releases) (clang-cl, lld-link) in `PATH`.

From the `x64 Native Tools Command Prompt for VS2022`:

```bat
cmake --preset windows-clang
cmake --build --preset windows-clang-release
```

Binaries land in `..\game` like they do with VPC (`..\game\bin\x64`, `..\game\hl2\bin\x64`,
`..\game\hl2_win64.exe`). The build tree is `out\windows-clang`.

Other presets: `windows-msvc` (cl.exe), `linux-clang`, `macos-clang`. Each has `-debug` and `-release`
build presets.

To use the build in Visual Studio or VS Code, open the folder and pick the `windows-clang` preset, both
read `CMakePresets.json`.

#### CMake options

| Option | Default | What it does |
| ------ | ------- | ------------ |
| `SE_GROUPS` | `game` | VPC groups to build, from `vpc_scripts/groups.vgc`. `game`, `hammer`, `ShaderCompile`, `dedicated`, `everything`, ... Anything they link against is pulled in. |
| `SE_GAMES` | `hl2` | Games to build client/server for. Any of `hl2;episodic;hl2mp;portal;lostcoast`. |
| `SE_PROJECTS` | | Extra projects on top of the groups, e.g. `vbsp;vvis_dll`. |
| `SE_GAME_DIR` | `../game` | Where binaries get published. |
| `SE_USE_PCH` | `ON` | Precompiled headers, same files as VPC. |
| `SE_ENABLE_LTO` | `OFF` | LTO for Release, VPC's `/define:LTCG`. |
| `SE_WARNINGS_AS_ERRORS` | `OFF` | |
| `SE_RUN_NEWDAT` | `ON` | Writes `<exe>.md5` with `newdat` after linking, like VPC. |

Everything:

```bat
cmake --preset windows-clang "-DSE_GROUPS=game;hammer;ShaderCompile;everything" "-DSE_GAMES=hl2;episodic;hl2mp;portal;lostcoast"
```

A single project and what it needs: `cmake --build --preset windows-clang-release --target engine`.

Hammer, qc_eyes and filesystemopendialog link against static MFC (`nafxcw.lib`), so they need the
`C++ MFC for latest build tools` Visual Studio component, same as with VPC.

Some projects in the `everything` group don't build with VPC either (missing `resource.h` / `resources\app.ico`,
missing `p4lib`, `CIPAddr` in vmpi, old APIs in some unit tests and tools). They fail the same way with
CMake, the `game`, `hammer` and `ShaderCompile` groups build.

#### Linux and macOS

The CMake files carry the Linux and macOS file lists, defines and libraries from the VPC scripts, but
those platforms aren't built or tested yet. Thirdparty libraries are expected where the VPC makefiles
expect them (`thirdparty/*/out`, `lib/public/linux64`, `lib/common/linux64`, ...).

#### Adding or changing projects

* Every project has a `CMakeLists.txt` next to its `.vpc` (or `<project>.cmake` when a folder has several,
  `game/client` and `game/server` share `client_base.cmake` / `server_base.cmake` across games).
  Projects inside the `ivp` submodule keep theirs in `cmake/projects/ivp`.
* `se_add_static_library`, `se_add_shared_library` and `se_add_executable` from `cmake/SourceEngine.cmake`
  apply what `vpc_scripts/source_*_base.vpc` does. Project files only list their own sources, defines,
  include dirs and libraries.
* `cmake/SourceEngineBase.cmake` has the base defines per platform and project kind.
* `cmake/SourceEngineProjects.cmake` registers every project (folder, platforms, dependencies) and the
  VPC groups. Add new projects there.
* VPC files aren't read by CMake. Changes to `.vpc` files have to be made in the CMake files too (and the
  other way round) to keep both builds working.

### Windows

#### Windows Prerequisites

* Git. Follow [`Git downloads`](https://git-scm.com/downloads).
* CMake. Can be [`C++ CMake Tools for Windows`](https://learn.microsoft.com/en-us/cpp/build/cmake-projects-in-visual-studio#installation) component of Visual Studio.
* Visual Studio 2022 with v143+ platform toolset.
  Use `Desktop development with C++` **workload** and select additional
  `Windows 11 SDK <latest version>`,
  `C++ ATL for latest v143 build tools`,
  `C++ MFC for latest v143 build tools`
  **individual components**.
* Create [`Github account`](https://docs.github.com/en/get-started/start-your-journey/creating-an-account-on-github) if needed.
* Setup [`SSH key connection`](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account#prerequisites) for your Github account.

### How to build games

* Open Git bash (search in Start menu).
* Change directory to place where source code be located by typing:
  `cd <directory to place source>`.
* Clone repository by `git clone --recurse-submodules git@github.com:Source-Authors/Obsoletium.git`
  in Git bash.
* Open Visual Studio 2022 `<ARCH> Native Tools Command Prompt For VS2022`
  shortcut (search in Start menu) where `<ARCH>` is CPU architecture you want to
  build for.  Supported values are `x86` and `x64`. `x64` is **experimental**.
* Run `create_<GAME_NAME>_dev_<ARCH>.bat` in opened command prompt where
  `<GAME_NAME>` is game to build, `<ARCH>` is same as in step above.  See cloned
  repository directory tree for supported games.
* Open `<GAME_NAME>_<ARCH>.sln`.
* Build by selecting `Build` menu, `Build Solution` submenu.

### How to debug games

* Ensure you placed hl2 / episodic / portal game into `game` folder near cloned 
  repository.  Your directory structure should look like this:
```
  |
  |-- game <directory with game>
  |
  |-- source <directory with cloned source repository>
```
* Open `<GAME_NAME>_<ARCH>.sln` in source directory.
* Set `launcher_main` project `Command` property to `$(SolutionDir)..\game\hl2.exe`.
* Set `launcher_main` project `Command Arguments` property to `+mat_dxlevel 95 -windowed`.
* Set `launcher_main` project `Working Directory` property to `$(SolutionDir)..\game\`.
* Click on `Set as Startup Project` menu for `launcher_main` project.
* Start debugging.

### How to release games

* Ensure you placed hl2 / episodic / portal game into `game` folder near cloned 
  repository.  Your directory structure should look like this:
```
  |
  |-- game <directory with game>
  |
  |-- source <directory with cloned source repository>
```
* Open `<GAME_NAME>_<ARCH>.sln` in source directory.
* Choose `Release` Configuration.
* Build.
* `game` folder contains the ready game.

### How to build Hammer

* Open Git bash (search in Start menu).
* Change directory to place where source code be located by typing:
  `cd <directory to place source>`.
* Clone repository by `git clone --recurse-submodules git@github.com:Source-Authors/Obsoletium.git`
  in Git bash.
* Open Visual Studio 2022 `<ARCH> Native Tools Command Prompt For VS2022`
  shortcut (search in Start menu) where `<ARCH>` is CPU architecture you want to
  build for.  Supported values are `x86` and `x64`. `x64` is **experimental**.
* Run `create_hammer_<ARCH>.bat` in opened command prompt where `<ARCH>` is same
  as in step above.
* Open `hammer_<ARCH>.sln`.
* Build by selecting `Build` menu, `Build Solution` submenu.

### How to debug Hammer

* Ensure you placed hl2 / episodic / portal game into `game` folder near cloned 
  repository.  Your directory structure should look like this:
```
  |
  |-- game <directory with game>
  |
  |-- source <directory with cloned source repository>
```
* Open `hammer_<ARCH>.sln`.  **Append ```x64\``` to ```bin``` in commands below
  for x64 Hammer**.
* Set `hammer_launcher` project `Command` property to `$(SolutionDir)..\game\bin\hammer.exe`.
* Set `hammer_launcher` project `Working Directory` property to `$(SolutionDir)..\game\bin`.
* Click on `Set as Startup Project` menu for `hammer_launcher` project.
* Start debugging.
