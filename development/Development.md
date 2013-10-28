Information, resources and conventions concerning cherrymusic development

[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=master)](https://travis-ci.org/devsnd/cherrymusic) master   
[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=devel)](https://travis-ci.org/devsnd/cherrymusic) devel

# RESTful Interface definition (in developement!)#
[[RESTful Interface definition |RESTful-Interface]]

# Front-End Developement #
CherryMusic switched to using bootstrap 3 with less-css. less-css is normally compiled offline and then deployed with the application. We went with a hybrid approach (compiled and minified as default; raw and self-compiling for developement) so we can keep up the developement speed. We've chosen the same approach for the javascript.

There is a new deployment script (deploy.py), which automatically compresses the javascript and compiles the less-css, so cherrymusic will load more quickly for the end-users. This deployment script uses the ```res/devel.html``` as input and creates ```res/main.html``` as output. If you open cherrymusic in the browser, you get the compiled version as default. (you'll notice that all js files are replaced by only one file called ```cherrymusic.dist.js```)
You should never make changes to the ```res/main.html``` since it is auto-generated, so  any changes to the main.html will be overwritten by the deployment script. Furthermore, there are some [mustache](https://github.com/janl/mustache.js) HTML templates that might be of interest which are used mostly in ```mediabrowser.js``` to render search results.

If you want to make any changes to the frontend you should append a GET parameter ```devel=True``` to your URL, e.g. ```localhost:8080/?devel=True```. This will give you the undeployed version of CM, which contains all the JS files and less-css imports and the less-css compiler. Since the less compiler is distributed with CM, this allows for quick changes. We have a not-so-strict naming scheme for all the less-css. If you're curious, the modded parts of bootstrap are: ```res/bootstrap3/less/cherrymusic.less```, ```res/bootstrap3/less/jplayer.less``` and ```res/bootstrap3/less/mediabrowser.less```

The deployment script ```deploy.py``` requires:

 * node.js and the less compiler lessc
 * jsmin
 * python3

```jsmin``` and ```lessc``` have to be in your ```$PATH```.

You can make changes, test them and submit them without having installed the deploy requirements using the ```devel=True``` GET parameter.

# Continuous Integration #
[travis-ci] (http://about.travis-ci.org/docs/) tests certain branches after commits to github. `.travis.yml` contains the relevant configuration.  
*travis* provides [browser plugins](http://about.travis-ci.org/docs/user/browser-extensions/) to display project build status while browsing github. (for firefox, chrome and opera, currently.)  
Add `[ci skip]` to the commit message to [skip a CI build](http://about.travis-ci.org/docs/user/how-to-skip-a-build/) for a commit.


# Release #
Here's the recommended way to create a new release from the current devel branch.

1. **Set up a virtualenv.**

        $ virtualenv release
        $ source release/bin/activate
        $ pip install cherrypy
        $ cd release

2. **Check out the current devel/HEAD.**

        $ git clone --branch devel git@github.com:devsnd/cherrymusic.git
        $ cd cherrymusic

3. **Test.**

        $ ./runtests
        $ python setup.py -q install
        $ cherrymusic
        $ firefox localhost:8080

4. **Fix.**

        $ # ...
        $ git commit ...
        $ git push

5. **Bump the version.**
    - `cherrymusicserver/__init__.py`
    - `CHANGES`
    - `README.md`

6. **Create the release commit.**

        $ git status    # only the files above should have changed
        $ git diff      # if you wanna doublecheck
        $ git commit --all -m "version X.Y.Z"

7. **Push the release commit**

        $ git push

    (If upstream has changes, revert them.)

8. **Tag the release commit.**

        $ git tag -a "X.Y.Z" [-m <MESSAGE>]

9. **Bring master up to date.**

        $ git checkout master
        $ git merge --ff-only "X.Y.Z"

    This should work as a commit-less fast forward merge, since master should be in the history of the tag.

10. **Push.**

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