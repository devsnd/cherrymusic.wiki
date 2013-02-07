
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

Because lists are special to people, they get a *name* to remember them by and to describe their content. It's like having a tag `my selection #1` on each of the songs, only better.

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


### conclusion

Tags are a very good way of explicitly grouping pieces of music and establishing an order at the same time. It's the centralised, top-down form of organising music.



Comparison: Tags vs. Lists
--------------------------

The essential difference between tags and lists is that **lists define song order, while tags don't**. If it weren't for that, they would be the same thing: a way to create subsets of a whole music collection. Tags and lists would just be different ways to express the same functionality.

You could also say that with the added benefit of order, **lists are an extension of tagging**. Adding order may not seem like a big difference, but it is: it changes what each concept can best be used for.

Like we mentioned before, music is played sequentially. Since they define that sequence, **lists are ready-made for playing**. You can just feed them to the player without any further ado. Tags, on the other hand, while also forming groups of songs, do not define their order; additional information or assumptions are needed before they can be played.

This downside is offset by a big advantage: **tags can be combined** with each other to modify the resulting set of songs. Basically, all set operations are possible: union (OR), intersection (AND), complement (NOT) and all combinations of these. This doesn't work very well with lists. When you combine lists that way, the order of the combination is generally not defined; and when order is lost, lists stop being lists.

As a result, lists are great to store preselected, er, playlists; like *albums*. Especially when combined with namespaces, **lists are great for browsing**. They are also useful as temporary constructs to show the groups created by tags. Even though these groups are unordered, we can't display *unorder* very well. It wouldn't make much sense, either.

Because they are so readily combined, **tags are great for search**: they are a wonderful tool to find music to build lists from.


Bringing it all together
------------------------

Now let's try to use these insights to bring order into a music collection. We're going to need *lists*, *tags* and *namespaces* to do that.

We start out with a number of songs (tracks, pieces) in an unordered heap; picture it as a randomly ordered list:

* `[♫ ♫ ♫]`
* `[♬ ♩]`
* `[♩ ♬]`
* `[♫ ♩ ♩]`

All of these songs have a number of tags attached to them, which have word-like types.


### Tag Grouping

One basic thing we can do is make groups by tags. All songs that share a tag get put in a common group. We could sort them alphabetically, or by size, or define a certain order; doesn't matter right now. What matters is that we put each group in a namespace called after the content of the common tag.

Now, if we need to introduce some more order, we can sort these group into supergroups that get formed by the tagtypes, which we also make into namespaces. But we don't have to. Now we get:

| tag types | tag content | songs |
|-----------|-------------|-------|
|artist     |||
|| abba     ||
|||`[♫ ♫ ♫]`|
|||`[♬ ♩]`|
|||`[♫ ♩ ♩]`|
|||`[♩ ♬]`|
|| : ||
|| zappa    ||
|||`[♬ ♩]`|
|||`[♫ ♩ ♩]`|
|||`[♩ ♬]`|
| genre |||
|| polka ||
| : | : | : |

When displayed, these namespace-groups can initally be folded. And: We can keep doing this recursively! Inside one tag group, we can group by other tags or tag types we haven't used yet. We could impose limits for how many items have to be there before we start or stop grouping. We can also define which types to prefer or when not to group.


### Lists



### Search

Search works by providing terms which the tag contents must match. Results are limited to songs that contain a matching tag. It's possible to narrow this down to selected tag types and also to exclude certain types. 