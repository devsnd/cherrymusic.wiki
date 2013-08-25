[CherryMusic](http://www.fomori.org/cherrymusic/) is a music streaming server based on [CherryPy](http://www.cherrypy.org/) and [jPlayer](http://jplayer.org/). It can be run remotely or on a single computer and is designed to handle huge music libraries (3 TB and more) but also works well with small collections. In contrast to [MPD](http://www.musicpd.org/), [Icecast](http://www.icecast.org/) and the like, CherryMusic allows multiple users to (individually) login via HTTP/HTTPS using a web browser, browse/search the music database and create/edit playlists and stream music to the browser. From the [CherryMusic website](http://www.fomori.org/cherrymusic/):

> CherryMusic is a standalone music server written in python based on CherryPy and jPlayer. It is intended to be an alternative to Last.fm, Spotify, Grooveshark... you name it.

The project is developed here, on [GitHub](https://github.com/devsnd/cherrymusic).

***

**AS OF NOW, THIS WIKI IS RATHER *NIX SPECIFIC. PLEASE HELP TO MAKE THIS PAGE MORE MS WINDOWS FRIENDLY AND REMOVE THIS NOTE WHEN ALL SECTIONS ARE DONE!**

# Installation

## OS specific

### Arch Linux

Please see the [CherryMusic page at the Arch Linux Wiki](https://wiki.archlinux.org/index.php/CherryMusic).

### Debian

Soon to come! ~6arms1leg

### Microsoft Windows

Please see this [blog post](http://blog.kibotu.net/python/how-to-install-cherrymusic-on-windows-8-an-amazing-simplistic-but-powerful-music-streaming-server#sthash.2Yjt4mG8.dpuf).

## Generic

CherryMusic is available here, on [GitHub](https://github.com/devsnd/cherrymusic). There are two branches, the stable branch _master_ and the development branch _devel_. If you do not depend on a completely stable version, the development version is recommended, as it includes all the newest features.

**There is no real installation process, just download CherryMusic and run it directly from the directory!**

### Stable version

The latest stable version of CherryMusic is available as direct download [here](https://github.com/devsnd/cherrymusic/releases) or via _Git_:

`git clone --branch master https://github.com/devsnd/cherrymusic.git CHERRYMUSIC-DIR`

where "CHERRYMUSIC-DIR" is the destination directory for the download.

### Git version

For a more up-to-date version with experimental features the CherryMusic development version, can be chosen. A dircect download as *.zip archive is available at the [GitHub main page for CherryMusic](https://github.com/devsnd/cherrymusic) ( _Download ZIP_ button on the right side of the page). Alternatively, use _Git_:

`git clone --branch devel https://github.com/devsnd/cherrymusic.git CHERRYMUSIC-DIR`

where "CHERRYMUSIC-DIR" is the destination directory for the download.

### Dependencies

#### Required

Required dependencies are:

[_python_](http://python.org/download/releases/), [_cherrypy_](http://www.cherrypy.org/).

If possible, you should install those dependencies via your system's package management (on UNIX-like OS).

If you do not want to install the dependency "CherryPy" on your system, you can simply skip it. On the first start of CherryMusic, it will figure out that the required dependency "CherryPy" is missing and offer you to download a local copy into the CherryMusic directory, keeping your system clean.

#### Optional

Optional dependencies are:

_lame_, _vorbis-tools_, _flac_, _faad2_, _mpg123_, _ffmpeg_ (For live transcoding), _stagger_ (For ID3-Tag reading; only with python 3), _imagemagick_ (For automatic image resizing on displayed cover art), _pyOpenSSL_ (For HTTPS support; only with python 2)

If possible, you should install those dependencies via your system's package management (on UNIX-like OS).

If you do not want to install the dependency "Stagger" on your system, you can simply skip it. On the first start of CherryMusic, it will figure out that the optional dependency "Stagger" is missing and offer you to download a local copy into the CherryMusic directory, keeping your system clean.

# Configuration

## Quick start

To just get it up and running with a basic setup, issue:

`$ python cherrymusic --setup --port 8080`

and open the address "localhost:8080" in your browser (e.g. with [Firefox](https://mozilla.org/firefox)):

`$ firefox localhost:8080`

This will let you configure the most important options from within the browser and you can set up the admin account.

If you want CherryMusic to run as a system service and to automatically start on boot, see section **Systemd service file** below.

## Manual setup

Start CherryMusic for the initial setup:

`$ python cherrymusic`

On first startup CherryMusic will create its data and configuration files in `~/.local/share/cherrymusic/` and `~/.config/cherrymusic/`, print a note to _stdout_ and exit.
Now, edit the configuration file in `~/.config/cherrymusic/cherrymusic.conf` and change the following lines to match your setup:

**File:** _~/.config/cherrymusic/cherrymusic.conf_
```
[...]
basedir = /path/to/your/music
[...]
port = 8080
[...]
```

Open the address "localhost:8080" in your browser (e.g. with [Firefox](https://mozilla.org/firefox)) to create an admin account:

`$ firefox localhost:8080`

After logging in, populate the search database by clicking _Update Music Library_ in the _Admin_ panel.

If you want CherryMusic to run as a system service and to automatically start on boot, see section **Systemd service file** below.

There are many more options to configure, please see section **Fine tuning** below.

## Fine tuning

CherryMusic comes with well-documented manpages. see

`$ man cherrymusic`

or

`$ man cherrymusic.conf`.

# Tips & Tricks

## Symlinks in "basedir"

**Note:** This is only useful if your music is in different locations, e.g. on an internal hard drive **and** an external hard dirve.

Probably, the most modular and flexible way of populating CherryMusic's music directory (called "basedir") is to create a dedicated directory and only symlink all paths to your music collections into that directory, e.g.:

`$ mkdir ~/.local/share/cherrymusic/basedir`

`$ ln -s /path/to/musicdir1 ~/.local/share/cherrymusic/basedir/musicdir1`

`$ ln -s /path/to/musicdir2 ~/.local/share/cherrymusic/basedir/musicdir2`

## Systemd service file

CherryMusic does not come with a daemon yet, but both CherryMusic _AUR_ packages, [stable](https://aur.archlinux.org/packages/cherrymusic/) and [devel](https://aur.archlinux.org/packages/cherrymusic-devel-git/), provide a _systemd service file_ that can be used on any _systemd_ operating system.
If you want CherryMusic to run as a system service and to automatically start on boot, simply do:

**Note:** Replace "USER" with the user that should run CherryMusic (do not use root!).

`$ sudo systemctl start cherrymusic@USER.service`

`$ sudo systemctl enable cherrymusic@USER.service`

Note that although the CherryMusic service is now run as the user "USER", the service calls still have to be given as root.

## Running in a GNU Screen session

To keep CherryMusic running after logout, it can be run in a [GNU Screen](https://www.gnu.org/software/screen/) session.

`$ screen -d -m -S cherrymusic cherrymusic`

Since CherryMusic only writes the output to the GNU Screen session, there is nothing to control from within the session. It may be more convenient to use a [systemd](http://freedesktop.org/wiki/Software/systemd/) service file (See section **Systemd service file** above.). However, this may still be useful for debugging.

To run it in a GNU Screen session after boot, the following [systemd](http://freedesktop.org/wiki/Software/systemd/) service file can also be used:

**File:** _/usr/lib/systemd/system/cherrymusic@.service_
```
[Unit]
Description = CherryMusic server
Requires = network.target
After = network.target

[Service]
User = %I
Type = simple
ExecStart = /usr/bin/screen -d -m -S cherrymusic /usr/bin/cherrymusic
ExecStop = /usr/bin/screen -X -S cherrymusic quit
StandardOutput = null
PrivateTmp = true
Restart = always

[Install]
WantedBy = multi-user.target
```

This file has to be placed into `/usr/lib/systemd/system/`:

`$ sudo cp cherrymusic@.service /usr/lib/systemd/system/cherrymusic@.service`

and the permissions should be changed:

`$ sudo chmod 644 /usr/lib/systemd/system/cherrymusic@.service`

To finally enable and start the service, see section **Systemd service file** above.

# Troubleshooting

## Deactivate flash blocker

An active flash blocker can interfere with the web frontend. If you have trouble with things like track selection or playback, try whitelisting the server in your browser's flash blocker/plugin manager.

## Microsoft Windows
If you are using MS Windows the following error may occur:
```
FileNotFoundError: [WinError 2] The system cannot find the file specified: 'C:\\Documents and Settings\\username\\.cherrymusic\
\sessions\\session-622d41384b5f877a840ba5dfe38408dc4853e8f4.lock'
```
This error can be circumvented by setting

```
keep_session_in_ram = True
```

in the configuration file (`C:\Documents and Settings\username\Application Data\cherrymusic\config`).

# Other Sources

http://fomori.org/cherrymusic/

https://wiki.archlinux.org/index.php/CherryMusic
