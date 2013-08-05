[[Category:Web Server]]
[[Category:Player]]
[[Category:Internet Applications]]
{{Article summary start}}
{{Article summary text|Installation, configuration, tips & tricks and basic troubleshooting of CherryMusic - a music streaming server.}}
{{Article summary heading|Other sources}}
{{Article summary text|[http://www.fomori.org/cherrymusic/ CherryMusic website]}}
{{Article summary text|[https://github.com/devsnd/cherrymusic CherryMusic on GitHub]}}
{{Article summary end}}

'''[http://www.fomori.org/cherrymusic/ CherryMusic]''' is a music streaming server based on [http://www.cherrypy.org/ CherryPy] and [http://jplayer.org/ jPlayer]. It can be run remotely or on a single computer and is designed to handle huge music libraries (3 TB and more) but also works well with small collections. In contrast to [[MPD]], [[Icecast]] and the like, CherryMusic allows multiple users to (individually) login via HTTP/HTTPS using a web browser, browse/search the music database and create/edit playlists and stream music to the browser. From the [http://www.fomori.org/cherrymusic/ website]:

"CherryMusic is a standalone music server written in python based on CherryPy and jPlayer. It is intended to be an alternative to Last.fm, Spotify, Grooveshark... you name it."

The project is developed on [https://github.com/devsnd/cherrymusic GitHub].

== Installation ==

CherryMusic is available in the [[AUR]]. There are two packages, the [[#Stable version|stable release]] and the [[#Git version|development version]]. If you do not depend on a completely stable version, the development version is recommended, but needs [[Git]] for installation.

=== Stable version ===

The latest stable version of {{AUR|cherrymusic}} is available in the [[AUR]].

=== Git version ===

For a more up-to-date version with experimental features the CherryMusic development version, {{AUR|cherrymusic-devel-git}}, can be chosen. In order to build this version, you need {{Pkg|Git}}.

{{Note|This AUR package needs pacman > &#61; 4.1!}}

=== Dependencies ===

==== Required ====

Required dependencies are:

{{Pkg|python}}, {{Pkg|python-cherrypy}}.

==== Optional ====

Optional dependencies are:

{{Pkg|lame}}, {{Pkg|vorbis-tools}}, {{Pkg|flac}}, {{Pkg|faad2}}, {{Pkg|mpg123}}, {{Pkg|ffmpeg}} (For live transcoding),
{{AUR|python3-stagger-svn}} (For ID3-Tag reading),
{{Pkg|imagemagick}} (For automatic image resizing on displayed cover art)

== Configuration ==

=== Quick start ===

To just get it up and running with a basic setup, issue:

  $ cherrymusic --setup --port 8080

and open the address "localhost:8080" in your browser (e.g. with [[Firefox]]):

  $ firefox localhost:8080

This will let you configure the most important options from within the browser and you can set up the admin account.

If you want CherryMusic to run as a system service and to automatically start on boot, see [[#Systemd service file|systemd service file]].

=== Manual setup ===

Start CherryMusic for the initial setup:

  $ cherrymusic

On first startup CherryMusic will create its data and configuration files in {{ic|~/.local/share/cherrymusic/}} and {{ic|~/.config/cherrymusic/}}, print a note to ''stdout'' and exit.
Now, edit the configuration file in {{ic|~/.config/cherrymusic/cherrymusic.conf}}and change the following lines to match your setup:

{{hc|~/.config/cherrymusic/cherrymusic.conf|
[...]
basedir &#61; /path/to/your/music
[...]
port &#61; 8080
[...]
}}

Open the address "localhost:8080" in your browser (e.g. with [[Firefox]]) to create an admin account:

  $ firefox localhost:8080

After logging in, populate the search database by clicking ''Update Music Library'' in the ''Admin'' panel.

If you want CherryMusic to run as a system service and to automatically start on boot, see [[#Systemd service file|systemd service file]].

There are many more options to configure, please see [[#Fine tuning|this section]].

=== Fine tuning ===

CherryMusic comes with well-documented manpages. see

  $ man cherrymusic

or

  $ man cherrymusic.conf

== Tips & Tricks ==

=== Symlinks in "basedir" ===

{{note|This is only useful if your music is in different locations, e.g. on an internal hard drive '''and''' an external hard dirve.}}

Probably, the most modular and flexible way of populating CherryMusic's music directory (called "basedir") is to create a dedicated directory and only symlink all paths to your music collections into that directory, e.g.:

  $ mkdir ~/.local/share/cherrymusic/basedir
  $ ln -s /path/to/musicdir1 ~/.local/share/cherrymusic/basedir/musicdir1
  $ ln -s /path/to/musicdir2 ~/.local/share/cherrymusic/basedir/musicdir2

=== Systemd service file ===

CherryMusic does not come with a daemon yet, but [[#Installation|both CherryMusic AUR packages]] provide a systemd service file.
If you want CherryMusic to run as a system service and to automatically start on boot, simply do:

{{Note|Replace "USER" with the user that should run CherryMusic (do not use root!).}}

 $ sudo systemctl start cherrymusic@USER.service
 $ sudo systemctl enable cherrymusic@USER.service

Note that although the CherryMusic service is now run as the user "USER", the service calls still have to be given as root.

=== Running in a GNU Screen session ===

To keep CherryMusic running after logout, it can be run in a [[GNU Screen]] session.

  $ screen -d -m -S cherrymusic cherrymusic

Since CherryMusic only writes the output to the GNU Screen session, there is nothing to control from within the session. It may be more convenient to use a [[#Systemd service file|systemd service file]]. However, this may still be useful for debugging.

To run it in a GNU Screen session after boot, the following [[systemd]] service file can also be used:

{{hc|/usr/lib/systemd/system/cherrymusic@.service|
[Unit]
Description &#61; CherryMusic server
Requires &#61; network.target
After &#61; network.target

[Service]
User &#61; %I
Type &#61; simple
ExecStart &#61; /usr/bin/screen -d -m -S cherrymusic /usr/bin/cherrymusic
ExecStop &#61; /usr/bin/screen -X -S cherrymusic quit
StandardOutput &#61; null
PrivateTmp &#61; true
Restart &#61; always

[Install]
WantedBy &#61; multi-user.target
}}

This file has to be placed into {{ic|/usr/lib/systemd/system/}}:

  $ sudo cp cherrymusic@.service /usr/lib/systemd/system/cherrymusic@.service

and the permissions should be changed:

  $ sudo chmod 644 /usr/lib/systemd/system/cherrymusic@.service

To finally enable and start the service, see [[#Systemd service file|systemd service file]].

== Troubleshooting ==

=== Deactivate flash blocker ===

An active flash blocker can interfere with the web frontend. If you have trouble with things like track selection or playback, try whitelisting the server in your browser's flash blocker/plugin manager.
