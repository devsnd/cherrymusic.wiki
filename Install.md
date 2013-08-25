*This page is part of the [[User Guide]].*

CherryMusic works on Linux, Windows and OS X and runs from everywhere you decide to put it. So, there's not really an installation process, you just [[get it and go|Install#generic]].

However, there might be more [[OS-specific|Install#os-specific]] stuff available, like special information or whole packages  providing more automation. Anything of that kind we know about is listed here, on this page.

## Contents

- [[OS specific|Install#os-specific]]
    - [[Arch Linux|Install#arch-linux]]
    - [[Windows|Install#microsoft-windows]]
- [[Everywhere|Install#generic]]
- [[Dependencies|Install#dependencies]]

## OS specific

### Arch Linux

Please see the [CherryMusic page at the Arch Linux Wiki](https://wiki.archlinux.org/index.php/CherryMusic).

### Debian

Soon to come! ~6arms1leg

### Microsoft Windows

Please see this [blog post](http://blog.kibotu.net/python/how-to-install-cherrymusic-on-windows-8-an-amazing-simplistic-but-powerful-music-streaming-server).

## Generic

CherryMusic is available here, on [GitHub](https://github.com/devsnd/cherrymusic). There are two branches, the stable branch _master_ and the development branch _devel_. If you do not depend on a completely stable version, the development version is recommended, as it includes all the newest features.

**There is no real installation process, just download CherryMusic and run it directly from the directory!**

### Stable version

The latest stable version of CherryMusic is available as [direct download](https://github.com/devsnd/cherrymusic/archive/master.zip) or via _Git_:

    git clone --branch master https://github.com/devsnd/cherrymusic.git CHERRYMUSIC-DIR

where `CHERRYMUSIC-DIR` is the destination directory for the download.

### Development version

For a more up-to-date version with experimental features, there's the CherryMusic development version, available via [direct download](https://github.com/devsnd/cherrymusic/archive/devel.zip). Alternatively, use _Git_:

    git clone --branch devel https://github.com/devsnd/cherrymusic.git CHERRYMUSIC-DIR

where `CHERRYMUSIC-DIR` is the destination directory for the download.

## Dependencies

### Required Dependencies

- [Python](http://python.org/download/releases/) (>= 2.6, >=3.2 preferred),
- [CherryPy](http://www.cherrypy.org/) (>= 3).

If possible, you should install these via your system's package management (on UNIX-like OS).

If you do not want to install CherryPy on your system, you can also use a local copy in your CherryMusic directory instead. When CherryMusic does not find CherryPy on startup, it will offer to download a copy of it into its own directory, keeping your system clean.

### Optional

Optional dependencies are:

- live transcoding:
_lame_, _vorbis-tools_, _flac_, _faad2_, _mpg123_, _ffmpeg_

- ID3-Tag reading:
_stagger_ (works only with Python 3)

- automatic image resizing on displayed cover art:
_imagemagick_ 

- HTTPS support in Python 2:
_pyOpenSSL_ (in Python 3 it works out of the box)

If possible, you should install those dependencies via your system's package management (on UNIX-like OS).

If you do not want to install the dependency "Stagger" on your system, you can simply skip it. On the first start of CherryMusic, it will figure out that the optional dependency "Stagger" is missing and offer you to download a local copy into the CherryMusic directory, keeping your system clean.


*This page is part of the [[User Guide]].*