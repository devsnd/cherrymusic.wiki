CREATE TABLE tagtypes(
	typeid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
	type TEXT NOT NULL UNIQUE,
	groupname TEXT,
	subgroups TEXT,
	users TEXT
);
INSERT INTO tagtypes(typeid, type, groupname) VALUES (1, 'artist', 'Artists');
INSERT INTO tagtypes(typeid, type, groupname) VALUES (2, 'album', 'Albums');
INSERT INTO tagtypes(typeid, type, groupname) VALUES (3, 'genre', 'Genres');
INSERT INTO tagtypes(typeid, type, groupname) VALUES (4, 'playlist', 'Playlists');
INSERT INTO tagtypes(typeid, type, groupname) VALUES (5, 'tag', 'Tags');
INSERT INTO tagtypes(typeid, type, groupname) VALUES (6, 'filesystem', 'Files');

CREATE TABLE textdata(
	dataid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
	data TEXT NOT NULL UNIQUE
);
INSERT INTO textdata(dataid, data) VALUES (1, 'madonna');
INSERT INTO textdata(dataid, data) VALUES (2, 'true blue');
INSERT INTO textdata(dataid, data) VALUES (3, 'lucky star');
INSERT INTO textdata(dataid, data) VALUES (4, 'pop');
INSERT INTO textdata(dataid, data) VALUES (5, 'madonna_-_true_blue_-_lucky_star.mp3');


CREATE TABLE tags(
	tagid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
	typeid INTEGER NOT NULL,
	dataid INTEGER NOT NULL,
	userid INTEGER NOT NULL,
	public INTEGER DEFAULT 0
);
INSERT INTO tags(typeid, dataid, userid, public) VALUES(1, 1, 0, 1);  --artist=madonna    1
INSERT INTO tags(typeid, dataid, userid, public) VALUES(2, 2, 0, 1);  --album=true blue   2
INSERT INTO tags(typeid, dataid, userid, public) VALUES(3, 4, 0, 1);  --genre=pop         3
INSERT INTO tags(typeid, dataid, userid, public) VALUES(6, 1, 0, 1);  --filesystem        4
INSERT INTO tags(typeid, dataid, userid, public) VALUES(6, 2, 0, 1);  --                  5
INSERT INTO tags(typeid, dataid, userid, public) VALUES(6, 5, 0, 1);  --                  6
INSERT INTO tags(typeid, dataid, userid, public) VALUES(4, 1, 1, 1);  --playlist          7
INSERT INTO tags(typeid, dataid, userid, public) VALUES(4, 4, 1, 0);  --                  8

CREATE TABLE tracks(
	trackid INTEGER PRIMARY KEY NOT NULL DEFAULT (lower(hex(randomblob(16)))),
	_content TEXT
);
INSERT INTO tracks(_content) VALUES ('madonna_-_true_blue_-_lucky_star');  --1

CREATE TABLE tagged(
	taggedid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
	tagid INTEGER NOT NULL,
	trackid INTEGER NOT NULL,
	seq INTEGER
);
INSERT INTO tagged(tagid, trackid, seq) VALUES (1, 1, NULL);
INSERT INTO tagged(tagid, trackid, seq) VALUES (2, 1, NULL);
INSERT INTO tagged(tagid, trackid, seq) VALUES (3, 1, NULL);
INSERT INTO tagged(tagid, trackid, seq) VALUES (4, 1, 1);
INSERT INTO tagged(tagid, trackid, seq) VALUES (5, 1, 2);
INSERT INTO tagged(tagid, trackid, seq) VALUES (6, 1, 3);
INSERT INTO tagged(tagid, trackid, seq) VALUES (7, 1, 1);
INSERT INTO tagged(tagid, trackid, seq) VALUES (8, 1, 1);

CREATE VIEW tagbase AS 
	SELECT * FROM tags
		JOIN textdata USING (dataid) 
		JOIN tagtypes USING (typeid) 
		JOIN tagged USING (tagid) 
		JOIN tracks USING (trackid)
;

ATTACH DATABASE ":memory:" AS mem;
CREATE TABLE mem.filesystem(
	fileid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
	dataid INTEGER NOT NULL,
	filetype TEXT,
	isdir INTEGER,
	parent INTEGER
	trackid INTEGER,
);
INSERT INTO mem.filesystem(fileid, dataid, isdir, parent, trackid) VALUES (1, 1, 1, -1, NULL);
INSERT INTO mem.filesystem(fileid, dataid, isdir, parent, trackid) VALUES (2, 2, 1, 1, NULL);
INSERT INTO mem.filesystem(fileid, dataid, isdir, parent, trackid) VALUES (3, 5, 1, 1, NULL);