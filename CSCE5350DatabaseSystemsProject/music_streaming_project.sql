
-- =========================
-- SCHEMA + CRUD + ANALYTICS
-- =========================

-- 1. Artist
CREATE TABLE Artist (
    artist_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

INSERT INTO Artist VALUES
(1, 'The Cranberries'),
(2, 'Michael Jackson'),
(3, 'The Proclaimers'),
(4, 'Ace of Base'),
(5, 'The Verve');

SELECT * FROM Artist;
UPDATE Artist SET name = 'MJ' WHERE artist_id = 2;
DELETE FROM Artist WHERE artist_id = 5;


-- 2. Album
CREATE TABLE Album (
    album_id INTEGER PRIMARY KEY,
    artist_id INTEGER,
    title TEXT,
    release_date INTEGER,
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

INSERT INTO Album VALUES
(1, 1, 'Everybody Else Is Doing It', 1993),
(2, 2, 'Dangerous', 1991),
(3, 3, 'Sunshine on Leith', 1988),
(4, 4, 'Happy Nation', 1993),
(5, 5, 'Urban Hymns', 1997);

SELECT * FROM Album;
UPDATE Album SET title = 'Updated Album' WHERE album_id = 1;
DELETE FROM Album WHERE album_id = 5;


-- 3. Song
CREATE TABLE Song (
    song_id INTEGER PRIMARY KEY,
    album_id INTEGER,
    title TEXT,
    duration TEXT,
    FOREIGN KEY (album_id) REFERENCES Album(album_id)
);

INSERT INTO Song VALUES
(1, 1, 'I Still Do', '03:16'),
(2, 1, 'Dreams', '04:31'),
(3, 1, 'Sunday', '03:31'),
(4, 1, 'Pretty', '02:16'),
(5, 1, 'Waltzing Back', '03:38');

SELECT * FROM Song;
UPDATE Song SET title = 'Dreams (Remastered)' WHERE song_id = 2;
DELETE FROM Song WHERE song_id = 5;


-- 4. User
CREATE TABLE User (
    user_id INTEGER PRIMARY KEY,
    name TEXT,
    username TEXT,
    email TEXT,
    password_hash TEXT,
    created_at TEXT,
    modified_at TEXT
);

INSERT INTO User VALUES
(1, 'James Wilson', 'jwilson88', 'james@email.com', 'hash1', '2024-01-15', '2024-01-15'),
(2, 'Maria Garcia', 'mgarcia_dev', 'maria@email.com', 'hash2', '2024-01-16', '2024-02-01'),
(3, 'Robert Chen', 'bobbyc', 'robert@email.com', 'hash3', '2024-01-16', '2024-01-16');

SELECT * FROM User;
UPDATE User SET username = 'jwilson_updated' WHERE user_id = 1;
DELETE FROM User WHERE user_id = 3;


-- 5. SubscriptionPlan
CREATE TABLE SubscriptionPlan (
    subscription_id INTEGER PRIMARY KEY,
    type TEXT,
    price REAL,
    duration_months INTEGER
);

INSERT INTO SubscriptionPlan VALUES
(1, 'Individual Monthly', 10.99, 1),
(2, 'Individual Annual', 99.99, 12),
(3, 'Family Monthly', 16.99, 1),
(4, 'Family Annual', 169.99, 12);

SELECT * FROM SubscriptionPlan;
UPDATE SubscriptionPlan SET price = 11.99 WHERE subscription_id = 1;
DELETE FROM SubscriptionPlan WHERE subscription_id = 4;


-- 6. UserSubscription
CREATE TABLE UserSubscription (
    user_sub_id INTEGER PRIMARY KEY,
    subscription_id INTEGER,
    user_id INTEGER,
    start_date TEXT,
    end_date TEXT,
    FOREIGN KEY (subscription_id) REFERENCES SubscriptionPlan(subscription_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);

INSERT INTO UserSubscription VALUES
(1, 1, 1, '2024-01-15', '2024-02-15'),
(2, 2, 1, '2024-02-16', '2025-02-16'),
(3, 4, 2, '2024-01-16', '2025-01-16');

SELECT * FROM UserSubscription;
UPDATE UserSubscription SET end_date = '2024-03-15' WHERE user_sub_id = 1;
DELETE FROM UserSubscription WHERE user_sub_id = 3;


-- 7. Region
CREATE TABLE Region (
    region_id INTEGER PRIMARY KEY,
    region TEXT
);

INSERT INTO Region VALUES
(1, 'United States'),
(2, 'Canada'),
(3, 'United Kingdom'),
(4, 'Germany'),
(5, 'Australia');

SELECT * FROM Region;
UPDATE Region SET region = 'USA' WHERE region_id = 1;
DELETE FROM Region WHERE region_id = 5;


-- 8. UserRegion
CREATE TABLE UserRegion (
    user_region_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    region_id INTEGER,
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (region_id) REFERENCES Region(region_id)
);

INSERT INTO UserRegion VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3);

SELECT * FROM UserRegion;
UPDATE UserRegion SET region_id = 4 WHERE user_region_id = 1;
DELETE FROM UserRegion WHERE user_region_id = 3;


-- =========================
-- ADVANCED ANALYTICS QUERIES
-- =========================

-- Songs per Artist
SELECT a.name, COUNT(s.song_id) AS total_songs
FROM Artist a
JOIN Album al ON a.artist_id = al.artist_id
JOIN Song s ON al.album_id = s.album_id
GROUP BY a.artist_id;

-- Active Subscriptions
SELECT u.name, sp.type
FROM User u
JOIN UserSubscription us ON u.user_id = us.user_id
JOIN SubscriptionPlan sp ON us.subscription_id = sp.subscription_id
WHERE DATE('now') BETWEEN us.start_date AND us.end_date;

-- Revenue
SELECT sp.type, COUNT(*) * sp.price AS revenue
FROM SubscriptionPlan sp
JOIN UserSubscription us ON sp.subscription_id = us.subscription_id
GROUP BY sp.subscription_id;

-- Users by Region
SELECT r.region, COUNT(*) 
FROM Region r
JOIN UserRegion ur ON r.region_id = ur.region_id
GROUP BY r.region;

-- Data Quality Check
SELECT al.title
FROM Album al
LEFT JOIN Song s ON al.album_id = s.album_id
WHERE s.song_id IS NULL;
