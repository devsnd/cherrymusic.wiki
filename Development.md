Information, resources and conventions concerning cherrymusic development

[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=master)](https://travis-ci.org/devsnd/cherrymusic) master   
[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=devel)](https://travis-ci.org/devsnd/cherrymusic) devel

# Continuous Integration #
[travis-ci] (http://about.travis-ci.org/docs/) tests certain branches after commits to github. `.travis.yml` contains the relevant configuration.  
*travis* provides [browser plugins](http://about.travis-ci.org/docs/user/browser-extensions/) to display project build status while browsing github. (for firefox, chrome and opera, currently.)  
Add `[ci skip]` to the commit message to [skip a CI build](http://about.travis-ci.org/docs/user/how-to-skip-a-build/) for a commit.


# Release #
Here's the recommended way to create a new release.

0. **Make sure `devel` is up to date**

        $ git checkout devel
        $ git pull

1. **Merge `devel` into `master`**

    The latest `master` commit should be in the history of `devel`, 
    so this should be possible as a fast-forward merge. However, to preserve
    history correctly, it's better to have an explicit merge commit:

        $ git checkout master
        $ git merge --no-ff devel

2. **Bump the version**

    Decide on the [new version number](http://semver.org/). Update `CHANGES` 
    and the `cherrymusicserver` module accordingly.

        $ vim CHANGES
        $ vim cherrymusicserver/__init__.py

3. **Create the release commit**

        $ git commit -m "version X.Y.Z"

4. **Tag the release commit**

        $ git tag -a -m "vX.Y.Z"

5. **Merge the release back into `devel`**

        $ git checkout devel
        $ git merge master

6. **Push everything to origin**

        $ git checkout master
        $ git push --tags 


# Github RSS Feeds #
Useful news feeds to keep up to date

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

# API #

[designing RESTful web services](https://speakerdeck.com/u/dzuelke/p/designing-http-interfaces-and-restful-web-services-sflivesanfrancisco2012-2012-09-27)

# links about working with git #
just some ideas...
- [branching model](http://nvie.com/posts/a-successful-git-branching-model/)
- [workflow](http://reinh.com/blog/2009/03/02/a-git-workflow-for-agile-teams.html)
- [commit messages](http://tbaggery.com/2008/04/19/a-note-about-git-commit-messages.html)
- [how git works](http://eagain.net/articles/git-for-computer-scientists/)