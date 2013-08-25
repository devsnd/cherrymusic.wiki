[CherryMusic](http://www.fomori.org/cherrymusic/) is a music streaming server based on [CherryPy](http://www.cherrypy.org/) and [jPlayer](http://jplayer.org/). It can be run remotely or on a single computer and is designed to handle huge music libraries of 3 TB and more; it also works well with small collections. In contrast to [MPD](http://www.musicpd.org/), [Icecast](http://www.icecast.org/) and the like, CherryMusic allows multiple users to log in via HTTP/HTTPS using a web browser, browse and search the music database, manage playlists and stream music to the browser. 

# Contents

- [[Install]]
- [[Configure]]
- [[Troubleshoot]]

# Quickstart

The following steps will get you going. For a more permanent setup and further options, see the other documents linked to above.

1. [[Download|https://github.com/devsnd/cherrymusic/releases]] the latest release and unpack.
(Or `git clone --branch master https://github.com/devsnd/cherrymusic.git`.) 

3. Run `python cherrymusic --setup --port 8080` inside the release directory.

4. Go to `http://localhost:8080` for basic configuration and later the web client.

5. From then on, run `python cherrymusic` to start the server.

# Other Sources

http://fomori.org/cherrymusic/

https://wiki.archlinux.org/index.php/CherryMusic
