Information, resources and conventions concerning cherrymusic development

[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=master)](https://travis-ci.org/devsnd/cherrymusic) master   
[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=devel)](https://travis-ci.org/devsnd/cherrymusic) devel

# Contents #

- [[Front-End Development|Development#front-end-development]]
- [[Back-End Development|Development#back-end-development]]
- [[Continuous Integration|Development#continuous-integration]]
- [[Useful Links|Development#useful-links]]

# Front-End Developement #
CherryMusic switched to using [Bootstrap 3](http://getbootstrap.com/) which in turn uses [less-css](http://lesscss.org/). less-css is basically css with macros and is normally compiled offline and then deployed with the web-application. We went with a hybrid approach; For the end-user we compile and minify everything. This is the default front-end. For developing, we have a raw and self-compiling version, so we can keep up the developement speed. We've chosen the same approach for the javascript.

The deployment script ([deploy.py](https://github.com/devsnd/cherrymusic/blob/devel/deploy.py)) compresses the javascript and compiles the less-css, so cherrymusic will load more quickly for the end-users. This deployment script uses the [```res/devel.html```](https://github.com/devsnd/cherrymusic/blob/devel/res/devel.html) as input and creates [```res/main.html```](https://github.com/devsnd/cherrymusic/blob/devel/res/devel.html) as output. If you open cherrymusic in the browser, you get the compiled version as default. (you'll notice that all js files are replaced by only one file called ```cherrymusic.dist.js```)
You should never make changes to the ```res/main.html``` since it is auto-generated, so any changes to the main.html will be overwritten by the deployment script. Furthermore, there are some [mustache](https://github.com/janl/mustache.js) HTML templates that might be of interest which are used mostly in ```res/mediabrowser.js``` to render search results.

If you want to make any changes to the frontend you should append a GET parameter ```devel=True``` to your URL, e.g. ```localhost:8080/?devel=True```. This will give you the undeployed version of CM, which contains all the JS files and less-css imports and the less-css compiler. Since the less compiler is distributed with CM, this allows for quick changes. We have a not-so-strict naming scheme for all the less-css. If you're curious, the modded parts of bootstrap are: ```res/bootstrap3/less/cherrymusic.less```, ```res/bootstrap3/less/jplayer.less``` and ```res/bootstrap3/less/mediabrowser.less```

The deployment script ```deploy.py``` requires:

 * node.js and the less compiler lessc
 * jsmin
 * python3

```jsmin``` and ```lessc``` have to be in your ```$PATH```.

You can make changes, test them and submit them without having installed the deploy requirements using the ```devel=True``` GET parameter.

For the location of files and resources, check out the [[Package Structure]] page.

# Back-End Development #

The CherryMusic server code resides in the `cherrymusicserver` package. For an overview of CherryMusic's files and resources, see the [[Package Structure]] page.

## Testing

### Dependencies

To run tests, the following modules are required:
- [nose] (https://pypi.python.org/pypi/nose/)
- [mock] (https://pypi.python.org/pypi/mock)
- [unittest2] (https://pypi.python.org/pypi/unittest2) (Python 2.6)
- [coverage] (https://pypi.python.org/pypi/coverage) (optional)

### Running tests

- The `runtests` script is responsible for running the test-suite (on unix-y systems). If the `coverage` module is installed, a minimum **coverage requirement** is enforced to ensure test coverage does not decrease.

         Usage: runtests [-d OUTPUT_DIR] [TARGET]
    
         -d OUTPUT_DIR   if given, write HTML coverage report to this directory, 
                         creating it if necessary.
    
         TARGET          if given, only test the module "cherrymusicserver.TARGET" 
                         by running "cherrymusicserver.test.test_TARGET". Full 
                         coverage is required in this case.

- As an alternative, `nosetests` can be run in the project directory. This is what our [[travis setup|Development#continous-integration]] does.

- There is also the [`pre-commit`] script, which can be used as a **commit hook** to automatically run tests before a commit gets created. To use it, place an executable symlink of the same name into `.git/hooks`.

[`pre-commit`]: https://github.com/devsnd/cherrymusic/blob/devel/pre-commit


# Continuous Integration #

### Automatic Tests 

[![Build Status](https://travis-ci.org/devsnd/cherrymusic.png?branch=devel)](https://travis-ci.org/devsnd/cherrymusic)

[travis-ci][] tests certain branches after commits to github. [`.travis.yml`][] contains the relevant configuration. There are [browser plugins][] to display project build status while browsing github. 
Add `[ci skip]` to the commit message to *skip a CI build* for a commit.

[travis-ci]: http://about.travis-ci.org/docs/
[`.travis.yml`]: https://github.com/devsnd/cherrymusic/blob/devel/.travis.yml
[browser plugins]: http://about.travis-ci.org/docs/user/browser-extensions/


### Coverage Reports 

[![Coverage Status](https://coveralls.io/repos/devsnd/cherrymusic/badge.png?branch=devel)](https://coveralls.io/r/devsnd/cherrymusic?branch=devel)

Our travis builds are tracked and analyzed for test coverage by [coveralls.io][]. Again, [`.travis.yml`][] is relevant.

[coveralls.io]: https://coveralls.io/r/devsnd/cherrymusic


# RESTful Interface definition (in developement!)#
[[RESTful Interface definition |RESTful-Interface]]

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



# Useful links #

## API ##

- [designing RESTful web services](https://speakerdeck.com/u/dzuelke/p/designing-http-interfaces-and-restful-web-services-sflivesanfrancisco2012-2012-09-27)

## git ##

- [branching model](http://nvie.com/posts/a-successful-git-branching-model/)
- [workflow](http://reinh.com/blog/2009/03/02/a-git-workflow-for-agile-teams.html)
- [commit messages](http://tbaggery.com/2008/04/19/a-note-about-git-commit-messages.html)
- [how git works](http://eagain.net/articles/git-for-computer-scientists/)