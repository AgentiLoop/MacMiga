# MacMiga command line

MacMiga builds three programs into `.build/release` (`swift build -c release`).
The 68000 CPU core comes from [M68K](https://github.com/AgentiLoop/M68K) 1.1.0
or later, which Swift Package Manager fetches from GitHub. More detail on each
feature is in [README.md](README.md).

## MacMiga (the app)

```sh
swift run -c release MacMiga [kickstart.rom [extended.rom]] [disk.adf] [disk.hdf] [-Setting value]...
```

| Argument | Meaning |
|---|---|
| `kickstart.rom` | Kickstart ROM. The first non-`.adf`/`.hdf` argument before any `-Setting`. Without it MacMiga uses the last ROM opened, then `Kickstart ROMs/kickstart-1.3.rom`, otherwise it asks for one. |
| `extended.rom` | Optional extended ROM for `$E00000`, given right after the Kickstart (for example AROS's second file). |
| `disk.adf` | Floppy image inserted in DF0:. |
| `disk.hdf` | Hardfile attached as DH0:. A file that is not writable is attached write-protected. |

Settings are macOS user defaults, so any of them can be given for one run as
`-Name value` (the app's menus change and remember them):

| Setting | Values | Menu equivalent |
|---|---|---|
| `-FastRAM` | `0`, `1`, `2`, `4`, `8` (MiB); `YES` means 8 | Machine ▸ Fast RAM |
| `-ChipRAM1MB` | `YES` / `NO` | Machine ▸ 1 MB Chip RAM (ECS Agnus) |
| `-VideoStandard` | `PAL`, `NTSC`, `Auto` | video standard menu |
| `-Warp` | `YES` / `NO` | Machine ▸ Warp Speed |
| `-InstantLoad` | `YES` (default) / `NO` | instant floppy loading |
| `-SyncToDisplay` | `YES` (default) / `NO` | Sync to Display |
| `-FrameBlending` | `YES` / `NO` | frame blending |
| `-CropBorders` | `YES` / `NO` | crop borders |
| `-CursorKeysJoystick` | `YES` / `NO` | cursor keys as joystick |

Files can also be dropped on the window: `.hdf` attaches a hardfile, `.rom`/`.bin`
opens a Kickstart, anything else is inserted as a floppy.

```sh
swift run -c release MacMiga 'Kickstart ROMs/kickstart-1.3.rom' Workbench.adf -FastRAM 4
```

## MakeHardfile

Builds an Amiga hardfile (`.hdf`) for DH0: from Mac folders and LHA archives.

```text
MakeHardfile [--name VOLUME] [--free MiB] [--startup "COMMAND"]... [--exclude PATH]...
             [--auto] [--ofs] [--intl] [--dircache] [--kickstart ROM]... [--skip-long-names]
             <folder | archive.lha>... <output.hdf>
MakeHardfile --rdb [--fs HEXTYPE:VERSION.REVISION:FILE]... <PARTITION>... <output.hdf>
MakeHardfile --list <folder | archive.lha>
MakeHardfile --extract <archive.lha> <new folder>
```

| Option | Meaning |
|---|---|
| `--name VOLUME` | Volume name. |
| `--free MiB` | Extra free space. |
| `--startup "COMMAND"` | Add a line to the startup sequence (repeatable). |
| `--exclude PATH` | Leave out a path from the top of a source, any case (repeatable). |
| `--auto` | Run the only program automatically, as the app does. |
| `--ofs` | Old File System, for Kickstart 1.x. |
| `--intl` | International mode (DOS\2/DOS\3), for Kickstart 2.04+. |
| `--dircache` | Directory cache (DOS\4/DOS\5), for Kickstart 3.0+. |
| `--kickstart ROM` | Add a Kickstart file for WHDLoad (repeatable). |
| `--skip-long-names` | Skip files whose names are too long for the Amiga. |
| `--rdb` | Build a partitioned (RDB) image. `PARTITION` is `NAME=FILE.hdf` or `NAME=<MiB>M,type=HEXTYPE`, then any of `,pri=N ,noboot ,nomount ,type=HEXTYPE`. |
| `--fs HEXTYPE:VERSION.REVISION:FILE` | Add a filesystem driver to an RDB image, e.g. `--fs 50465303:19.2:pfs3aio`. |
| `--list` | List an archive's or folder's contents. |
| `--extract` | Extract an LHA archive to a new folder. |

Running without valid arguments prints the usage text and exits with status 2.

## KickstartProbe

A headless diagnostic that runs a Kickstart and can script input; it is not a
compatibility test.

```text
KickstartProbe [options] <raw ROM path> [<raw ROM path> ...]
```

| Option | Meaning |
|---|---|
| `--limit N` | Instructions to run (default 10,000). |
| `--frames DIR` | Write frames as images to a folder. |
| `--snapshot FRAME` | Save the screen at a frame (repeatable). |
| `--adf DISK.adf` / `--insert FRAME:DISK.adf` | Insert a floppy at start / at a frame. |
| `--hdf DISK.hdf` / `--hdf-out COPY.hdf` | Attach a hardfile / save it afterwards. |
| `--ext EXTENDED.rom` | Extended ROM at `$E00000`. |
| `--fast MiB` / `--chip 512\|1024\|2048` | Fast RAM size / chip RAM in KiB. |
| `--key FRAME:HEXCODE`, `--fire FRAME`, `--mouse FRAME:DX:DY`, `--click FRAME`, `--right FRAME:FRAMES` | Scripted keyboard, joystick and mouse input (repeatable). |
| `--trace N`, `--wild N`, `--exceptions FRAME`, `--watch FRAME:HEXADDRESS` | CPU tracing and watchpoints. |

Running with no ROM prints the usage line.
