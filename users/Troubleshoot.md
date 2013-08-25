*This page is part of the [[User Guide]].*

# Deactivate flash blocker

An active flash blocker can interfere with the web frontend. If you have trouble with things like track selection or playback, try whitelisting the server in your browser's flash blocker/plugin manager.


# Microsoft Windows

If you are using MS Windows the following error may occur:

```
FileNotFoundError: [WinError 2] The system cannot find the file specified: 'C:\\Documents and Settings\\username\\.cherrymusic\
\sessions\\session-622d41384b5f877a840ba5dfe38408dc4853e8f4.lock'
```

This error can be circumvented by setting

    keep_session_in_ram = True

in the configuration file (`C:\Documents and Settings\username\Application Data\cherrymusic\config`).

*This page is part of the [[User Guide]].*