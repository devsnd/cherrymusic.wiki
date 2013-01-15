
What it is, and how to organize it.

This is by no means definitive, finished or final. Just some thoughts on how things work and what to do about them. I'm explicitly starting from scratch, without giving much of a thought about how CherryMusic is currently handling these matters, to see where we end up.


Music matters most
------------------

CherryMusic is about listening to music: playing the right music at the right time is the primary function. Everything else is merely a means to that end.

What is music? In our case, it's digital audio data that represents music. But that's all! It's just sound (potential or real), nothing more.

Here's our music: `[♫ ♫ ♫]`.



Meta matters more
-----------------

Well, no. But it's pretty important if we want to do stuff with music: find it, pick it out, talk about it, sort it... Whatever it is, it would be hard if you always had to whistle melodies to do it, especially if you're me. All the music would be pretty useless!

We need a way to add more information -- which we'll call *meta information*, because it's not music itself, but about the music.


Tags
----

So that's exactly what we do: we **associate information with music**, more specifically: atomic lumps of data. Could be words, could be numbers -- we'll mostly stick with words here, because they're more readable. 

`[♫ ♫ ♫]` --> `subterranean homesick blues` `bob dylan` `folk` `acoustic` `1965` `workout`

So here we have information in the form of word groups sticking to our piece of music. Let's call them *tags*.

### goodness

Tags are good, because each of them is a handle by which we can grab our music. But they're even better, because they **define relationships** in the set of *All Music*: pieces of music which share a common tag belong together. It's a handle that can grab many songs at once.

Why? Because tags aren't random; they're *meaningful*. A big part of that meaning, incidentally, is which songs they connect. Cool, huh?

`[♫ ♫ ♫]` --> `acoustic` <-- `[♬ ♩]`


### types

However, if we only use the tags' content to determine relationships, some of their meaning gets lost; we need a way to express the difference between `Lady Gaga` and `Lady Madonna`.

So, we **add semantic identifiers** to these tags and call them their *types*: 
`artist: Lady Gaga`, `title: Lady Madonna`.

Now for a very cool thing: the type is really **just a word**. Pick one, and you have a new type. Any word will do. Don't have a word? No problem, that's a type, too.

What we implied before about tags remains valid: you can stick as many of them to a song as you like; even if they're the same type. Why be stingy?

`[♫ ♫ ♫]` --> `title: subterranean homesick blues` `artist: bob dylan` `genre: folk` `genre: acoustic` `year: 1965` `mood: workout`


### conclusion

Tags are a very good way of sneakily grouping pieces of music. Just add some local info, and it automatically comes together in a big way. It's the decentralised, bottom-up form of organising music. 



Lists
-----

Tags are handy and they really shine when they're used for fairly broad categories. But categories can also be narrow. What if you feel like putting a couple of songs together that are unrelated otherwise? Are you gonna add a tag to each of them: `my selection #1`?

This is the other way to organize music: making *lists*.


### goodness

While tagging lets us create sets of songs by their associated properties, lists get created by **explicitly enumerating songs**. (Here's a shout-out to set theory.)

And because of that, they are **ordered**. That's very important! Because music is played sequentially, people want to be the deciders over what gets played first.

1. `[♫ ♫ ♫]`
2. `[♬ ♩]`
3. :


### names

Because lists are special to people, they get a *name* to remember them by and to describe their content. It's a bit like having a tag `my selection #1` on each of the songs, only better.

* `my selection #1`:
    1. `[♫ ♫ ♫]`
    2. `[♬ ♩]`
    3. ...

**Names are unique**, so lists won't get confused. Same name, same list. With one big **exception:** Because people are individualists who like to imitate each other, everyone can use the names of other people's lists to make their own. 


### namespaces

Therefore, **people are namespaces**: protected areas within which the same name always refers to the same thing.

Namespaces are a good idea in general, because the number of lists might get so big that showing them all at once would be too confusing. 

Namespaces have names, too, just like lists. In fact, each **list name is a namespace**. We decide that:

* there are *people* namespaces and *listname* namespaces;
* *people* namespaces contain the actual lists;
* *listname* namespaces contain people namespaces and other listname namespaces.

Examples:

* `my selection #1`/`til`:
    1. `[♫ ♫ ♫]`
    2. `[♬ ♩]`
    3. ...
* `party`/`favorite funeral marches`/`jackskellington`:
    1. `[♫ ♩ ♩]`
    2. `[♩ ♬]`
    3. ...



Comparison
----------

  To be continued...
  ------------------

