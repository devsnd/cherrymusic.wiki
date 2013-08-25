*This page is part of the [[User Guide]].*

# Contents
- [[Quick start|Configure#quick-start]]
- [[Manual setup|Configure#manual-setup]]
- [[Fine tuning|Configure#fine-tuning]]
- [[Tips & Tricks|Configure#tips---tricks]]
    - [[Music in several locations|Configure#Music-in-several-locations]]
    - [[CherryMusic as a systemd service|Configure#cherrymusic-as-a-systemd-service]]
    - [[Running in a GNU Screen session|Configure#running-in-a-gnu-screen-session]]

# Quick start

To just get CherryMusic up and running with a basic setup, run:

    $ python cherrymusic --setup --port 8080

and open the address "localhost:8080" in your browser (e.g. with [Firefox](https://mozilla.org/firefox)):

    $ firefox localhost:8080

This will let you configure the most important options from within the browser and you can set up the admin account.

If you want CherryMusic to run as a system service and to automatically start on boot, see section **Systemd service file** below.

# Manual setup

Start CherryMusic for the initial setup:

    $ python cherrymusic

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

    $ firefox localhost:8080

After logging in, populate the search database by clicking _Update Music Library_ in the _Admin_ panel.

If you want CherryMusic to run as a system service and to automatically start on boot, see section [[Systemd service file|Configure#systemd-service-file]] below. There are many more options; [[Fine tuning|Configure#fine-tuning]] has more information.

# Fine tuning

CherryMusic comes with well-documented manpages. See

    $ man cherrymusic

and

    $ man cherrymusic.conf

for available options.

# Tips & Tricks

## Music in several locations

Probably the most modular and flexible way of populating CherryMusic's music directory (called "basedir") is to create a dedicated directory and only symlink all paths to your music collections into that directory, e.g.:

    $ mkdir ~/.local/share/cherrymusic/basedir

    $ ln -s /path/to/musicdir1 ~/.local/share/cherrymusic/basedir/musicdir1

    $ ln -s /path/to/musicdir2 ~/.local/share/cherrymusic/basedir/musicdir2


## CherryMusic as a systemd service

CherryMusic does not come with a daemon yet, but both CherryMusic _AUR_ packages, [stable](https://aur.archlinux.org/packages/cherrymusic/) and [devel](https://aur.archlinux.org/packages/cherrymusic-devel-git/), provide a _systemd service file_ that can be used on any _systemd_ operating system.

If you want CherryMusic to run as a system service and to automatically start on boot, simply do:

**Note:** Replace "USER" with the user that should run CherryMusic (do not use root!).

    $ sudo systemctl start cherrymusic@USER.service

    $ sudo systemctl enable cherrymusic@USER.service

Note that although the CherryMusic service is now run as the user "USER", the service calls still have to be given as root.


## Running in a GNU Screen session

To keep CherryMusic running after logout, it can be run in a [GNU Screen](https://www.gnu.org/software/screen/) session.

    $ screen -d -m -S cherrymusic cherrymusic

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

    $ sudo cp cherrymusic@.service /usr/lib/systemd/system/cherrymusic@.service

and the permissions should be changed:

    $ sudo chmod 644 /usr/lib/systemd/system/cherrymusic@.service

To finally enable and start the service, see section [[Systemd service file|Configure#systemd-service-file]] above.

*This page is part of the [[User Guide]].*