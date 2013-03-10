
Media
=====

What it is, and how to organize it.

This is by no means definitive, finished or final. Just some thoughts on how
things work and what to do about them. I'm explicitly starting from scratch,
without giving much of a thought about how CherryMusic is currently handling
these matters, to see where it ends up.

The first principle:

CherryMusic is about listening to music -- playing the right track at the
right time. Let's find out what we need to be able to do that.

## Music

Firstly, music is just that. It's sound, nothing more. In our case, we're dealing with potential sound stored in digital form. **Tracks**, from here on, is what we call the atomic pieces music comes in, and they are what CherryMusic wants to provide access to.

All you need to listen to it is the music itself. Everything else is more complicated: forget about finding, organizing or even talking about it. To do all that, there needs to be a way to refer to music.

## Meta Information

How do people deal with music in real life? The give it names, like they name the artists who write and perform it, and they invent all kinds of categories and listings to put their music in. This is all **meta information**: data not part of the music itself, but describing it in some way.

### In real life

Here are a few important things to realize about this natural process. Meta information is

- **incomplete**: 
    No amount of meta information describes a piece of music completely.
- **infinite**:
    There is always one more thing you can say about a track.
- **subjective**:
    Different people will disagree over which meta information applies.
- **semantic**:
    Meta data comes with meaning. The same data can mean different things.
    Think about *Lady Gaga* vs. *Lady Madonna*.
- **non-standard**:
    There is generally no standard how meta data is to be represented, even for data with the same meaning. People use different languages and alphabets, for example.
- **ambiguous**:
    Tracks with the same meta data can still be different.
- **temporary**:
    In general, we cannot assume that all meta data associated with a song will remain so.
- **social**:
    It is not only subjective and individual; meta data also depends on interactions and agreements between people.

### So, we should...

To allow people to interact with their music like they are used to, we should emulate their ways as closely as we can. There are some conclusions to draw from the points above. We should:

- not expect perfection.
    We will never have all the meta data, and some of it will become stale.
- be flexible.
    To allow many uses, our model of meta data must be very simple and based on few assumptions.
- allow change.
- allow personalization.
- allow publication.
- make it easy to find connections.


## Tags

Tags are the simple mechanism by which to attach meta data to tracks. They model how people associate music with other concepts in their heads.

Here's the tag as a "concept":

    tag(value, type, user, public)

A tag has the following attributes:

- **value**:
    The actual data being attached. Because it must make sense to people, it is in **textual** form: we expect it to be made up of words. Other forms of data must be supported through additional means.
- **type**:
    The semantic component. Gives meaning to the *value*.
- **owner**:
    Tags are per-user, like ideas and thoughts are per-person. They can be shared, however, so they can be...
- **public**:
    Whether other people can see which music the user tags with it.


Finally, we need to associate the tag with music. Between all possible tracks and all possible tags, we define a relationship

    tagged(tag, track)

which means that `track` has been tagged with `tag` by the tag's owner.

Now it's possible to make groups of tracks marked by the same tag:

    tagset(tag) = {track | if tagged(track, tag)}


Between these groups, we can use all the common set operations, so we have already covered a good deal of how people categorize music.


## Lists and Sequences

So, what's still missing? **Order** is. 

Music is played sequentially, which means that once you have a group of tracks, you need to find out which plays first. Because people are people, they like to decide such things themselves; they also like to rank stuff. We need to provide for that: we need a way to make lists.

Fortunately, lists are almost the same as tags. We only need to add order, and maybe the possibility to include the same track more than once, for consistency with the general notion of how lists work.

We can actually re-use tags for that; for example, by **adding sequence information** to the link between a tag and a track:

    listed(tag, track, seq)

Very little is required of the `seq` value. We simply demand it to be of an orderable type; a string of text will do. It doesn't have to be unique. And we don't even define the exact meaning it has for the relationship between tag and track. Think of it as a **hint for how to bring order** into the chaos.

The original *tagged* relationship is now the same as the *listed* relationship with sequence info ignored. We can even make a special case for it, if we want to be explicit:

    tagged(tag, track, seq='')

And there, I claim, we have all we need to organize music.


## But... the filesystem?

Files and directories don't matter -- not as "files" and "directories", anyway. They matter as *tags*. Because, what is a music collection organized in folders if not another way to make groups of all the tracks it contains?

It's obvious that actually, **filesystem names are tags**. They have their own special type, they are public, and are created by a special user.

Of course, the hierarchy is more complicated: folders can contain files and *other folders*! The tag system is flat, so what can be done?

One solution lies in the observation that the filesystem is flat, too. A directory is identified completely by its relative path from the most common basepath. Nothing else is needed to turn a directory into a tag.

But there's another, more interesting approach: Every local directory name and file name is turned into a tag, and every track gets a tag for everything on its path, file name and directories. We can even preserve the hierarchy! How? Sequence!

The path to a file is a sequence, so we can **use `seq` to store depth** info. For example, we could store the depth from the basedir; or mark the filename as `0` and count up for every dir we pass, or we could even count *down*... It should definitely be possible to come up with a sensible scheme.

One obvious benefit is that we are just one lookup away of listing all tracks contained in a directory, directly *or not*. For a sensibly organized collection, this is a very interesting proposition.


## Interlude

### Special Types and Access

Users should be allowed to create their own tags. (Duh!) I'm not sure if they need to be able to create tag types, or if they even need write access to all types. As far as I can see, it should probably be enough to restrict them to a *playlist* and to a general *tag* or *label* type.


### Modularity

Tags are typed and owned by a user. We can use both for a modular approach in CherryMusic, where **plugins provide access to tracks** of different kinds and have the ability to **define relationships** between them.

You could imagine there to be a `Filesystem` plugin that has access to the `filesystem` tag. Running as the `system`, or maybe `filesystem` user, it creates tracks backed by the filesystem and publishes them by tagging them accordingly. It can also use other tag types to fill them with ID3 data contained in the files.

There could also be a playlist plugin that offers playlist-based services.


### Selectiveness

Where users and robots are allowed to publish data, it might be wise to provide the tools to their audience to control this information stream. Therefore, it should be possible to define **permanent and temporary filters** on any combination of tag types (`!type`), tag values (`#value`) and users (`@user`).

It's also possible to take the opposite approach and give users the ability to **subscribe** to filters that are of interest to them.



## Basic Organisation

We now have a tagging system that can be used to represent categories and playlists and even filesystem structure. It's time to talk about how to turn it into a proper organizing tool.

### Grouping

The problem we are facing is that we have a potentially huge selection of music to display in a limited space. On the upside, this selection is divided into groups by different tags, and we can use that to our advantage: all tracks in a group can be represented by an entry for the group, which can be expanded and collapsed as necessary.

Given a certain selection, it is conceivable to use all tag attributes for grouping:

1. type,
2. value,
3. user,
4. sequence, even.

Of these, type and value make the most sense and are universally applicable; grouping by user is only beneficial for tag types heavily populated by users, and a grouping by sequence is probably a rare beast, indeed.


### General Rules

Grouping could follow a general, default approach that can be modified when appropriate.

1. ignore empty groups;
2. groups smaller than a certain threshold can be represented by a list of their tracks;
3. larger groups are split into subgroups, if possible, first by type, then by value. If still to large, split by type again.
4.  Groups can be further subdivided by finding a common prefix.

There is a defined order in which type groups get displayed; value and sequence groups are in alphanumerical order.


### Special Rules

It should be possible to determine, per type, which other types can and cannot be used for creating further subgroups.

    legal_subtypes = (existant & wanted) - unwanted - already_used

For example: use `album` and `playlist` as a subgroup of an `artist` type, or these three as subgroups of a `genre`.

The general grouping algorithm might be overridden for certain tag types; filesystem tags, for instance, probably need to be handled a little differently.


### Example

A partially unfolded hierarchy, showing the number of direct subgroups and total number of individual tracks in a group. The files in the filesystem are not consistently ID3-tagged.

* **Artists** (133) [4791]
    * **A** (2) [141]
        * **Abba** (8) [122]
        * **Artsypants** (3) [19]
            * **Albums** (1) [16]
            * **Playlists** (1) [2]
            * `a_capella_pants.mp3`
    * ...
    * **Z** (1) [9]
* **Albums** (317) [4791]
* **Playlists** (12) [164]
    * **me** (3) [18]
    * **other** (9) [149]
* **Filesystem** (154) [5483]



## Search

Searching works by looking for text **matches in *all* tag values**. All tags with a match are ranked, and those placing high enough are returned as groups and in the ranked order.

It should be possible to specify filters to limit the search to certain tag types (`!type`) and users (`@user`). 

But generally, search works for everything associated with the music: playlists, id3 tags, file names... whatever we come up with!

## Integration with existing API

Since groups, subgroups and tracks make up a filesystem-like structure, it should be possible to use the existing API without changing the frontend very much.

At least initially, the bulk of the changes would be limited to the back end.

## Pics & Tables

- [[SQL|media.sql]]

[[media_connections.png|alt=visualization of above text]]

