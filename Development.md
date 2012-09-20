Information, resources and conventions concerning cherrymusic development
'[[_TOC_]]
# Github RSS Feeds #

## Personal news ##

After logging in, the github home page shows your personal news feed. On the same page, there's a link to the RSS feed of this stream, currently towards the top right corner. In general, it takes the form of

    https://github.com/$USER.private.atom?token=$APITOKEN

There seems to be now way to find out one's API token without finding this RSS link.


## Branch commits ##

generally:  `https://github.com/$USER/$REPOSITORY/commits/$BRANCH.atom`

With diff:   `http://github-rss.heroku.com/?feed=$FEEDURL`

**master:** [https://github.com/devsnd/cherrymusic/commits/master.atom](https://github.com/devsnd/cherrymusic/commits/master.atom)

**devel:** [https://github.com/devsnd/cherrymusic/commits/devel.atom](https://github.com/devsnd/cherrymusic/commits/devel.atom)

Since cherrymusic is a public repository, there's no need for authentication.

## Wiki

Changes: [https://github.com/devsnd/cherrymusic/wiki.atom](https://github.com/devsnd/cherrymusic/wiki.atom)

## User public activity

It's also possible to stalk users and get a feed of their public activity:

    https://github.com/$USER.atom
