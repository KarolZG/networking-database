-- Lines 1-598 focus on populating the database with data
-- Insert data into the primary tables, starting with people - key entity
INSERT INTO "people" ("first_name", "last_name", "birthday", "nationality", "notes")
VALUES
    ('Fabrizio', 'Tarducci', '1976-10-17', 'Italian', 'Rapper and song writer. Received 3 times golden platin in Italy music industry.'),
    ('Richard', 'Dawkins', '1941-03-26', 'British', 'Evolutionary biologist, ethologist, science communicator, and author known for his gene-centred view of evolution and criticism of religion.'),
    ('Max', 'Richter', '1966-02-10', 'German-British', 'German-born British Composer and pianist known for works such as "The Blue Notebooks" and the soundtrack to "Waltz with Bashir". Known for blending classical music with electronic elements.'),
    ('Anne', 'Hathaway', '1982-11-12', 'American', 'Actress known for films such as "The Princess Diaries", "Les Misérables" and "The Devil Wears Prada". Won an Academy Award for Best Supporting Actress in 2013.'),
    ('Mieko', 'Kawakami', '1976-06-08', 'Japanese', 'Novelist, poet and playwright known for works such as "Breasts and Eggs" and "Heaven". Born in Osaka.');

-- Insert data of relatives for later connection
INSERT INTO "people" ("first_name", "last_name", "relative?")
VALUES
    ('Nesil','Tarducci', 1),
    ('Jana', 'Lenzova', 1),
    ('Juliet', 'Dawkins', 1),
    ('Yulia','Mahr', 1),
    ('Adam', 'Schulman', 1),
    ('Jonathan', 'Hathaway', 1),
    ('Kazushige', 'Abe', 1);

-- Insert all the data needed for later relating
INSERT INTO "companies" ("name", "sector", "headquarters", "founded_year")
VALUES
    ('Sony Music Entertainment', 'Music', 'NYC, US', '1929'),
    ('University of Oxford', 'Education', 'Oxford, UK', '1096'),
    ('Deutsche Grammophon', 'Music', 'Berlin, Germany', '1898'),
    ('Universal Pictures', 'Film Production', 'NYC, US', '1912'),
    ('Pan Macmillan', 'Books', 'London, UK', '1843'),
    ('Europa Editions', 'Books', 'NYC, US', '2005');

INSERT INTO "events" ("name", "place", "type", "start_date")
VALUES
    ('Creative Writing Night', 'Public Library No. 58, Wroclaw, Poland', 'Workshop', '2026-11-20'),
    ('Film Soundtrack Experience', 'Philharmonie Berlin, Berlin, Germany', 'Concert', '2026-11-13'),
    ('Italy Trip', 'Trenitalia to Milan, Italy', 'Trip', '2025-07-21'),
    ('Frankfurter Buchmesse', 'Messe Frankfurt', 'Book Fair', '2024-10-16'),
    ('Festival Cannes', 'Palais des Festivals et des Congrès Cannes', 'Film Festival', '2025-05-13');

INSERT INTO "properties" ("country", "city", "district", "type")
VALUES
    ('Japan', 'Tokyo', 'Shibuya', 'apartement'),
    ('UK', 'Oxford', 'North Oxford', 'villa'),
    ('Italy', 'Milan', 'Navigli', 'house'),
    ('US', 'Los Angeles', 'Calabasas', 'house'),
    ('Spain', 'Sevilla', 'Santa Cruz', 'villa'),
    ('Germany', 'Berlin', 'Charlottenburg', 'apartement');

INSERT INTO "languages" ("name")
VALUES
    ('English'),
    ('German'),
    ('Japanese'),
    ('Modern Chinese'),
    ('Italian'),
    ('Spanish'),
    ('French');

INSERT INTO "hobbies" ("name")
VALUES
    ('reading Greek mythology'),
    ('reading books'),
    ('playing basketball'),
    ('playing video games'),
    ('writing poetry'),
    ('wachting old sci-fi'),
    ('painting graffiti'),
    ('breakdancing'),
    ('playing the drums');

INSERT INTO "skills" ("name", "category")
VALUES
    ('intricate rhyme schemes', 'musical'),
    ('versatile delivery', 'musical'),
    ('classical composition', 'musical'),
    ('piano performance', 'musical'),
    ('electronic production', 'musical'),
    ('sound design', 'musical'),
    ('vocal', 'musical'),
    ('sharp social satire', 'writing'),
    ('storytelling', 'writing'),
    ('science communciation', 'writing'),
    ('evolutionary biology', 'science'),
    ('logical thinking', 'science'),
    ('debating', 'science'),
    ('dramatic range', 'acting'),
    ('comedic range', 'acting'),
    ('impressions', 'acting'),
    ('dishwashing', 'housekeeping'),
    ('fence making', 'housekeeping'),
    ('basketball', 'sports'),
    ('skiing', 'sports'),
    ('horse riding', 'sports');

-- Create many-to-many relations between entities by populating juncture tables with data
-- First person being the main subject of the relation
INSERT INTO "person_relatives" ("person_a_id", "person_b_id", "relation")
SELECT a."id", b."id", 'brother'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Nesil' AND b."last_name" = 'Tarducci'
WHERE a."first_name" = 'Fabrizio' AND a."last_name" = 'Tarducci'
UNION
SELECT a."id", b."id", 'wife'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Jana' AND b."last_name" = 'Lenzova'
WHERE a."first_name" = 'Richard' AND a."last_name" = 'Dawkins'
UNION
SELECT a."id", b."id", 'daughter'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Juliet' AND b."last_name" = 'Dawkins'
WHERE a."first_name" = 'Richard' AND a."last_name" = 'Dawkins'
UNION
SELECT a."id", b."id", 'partner'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Yulia' AND b."last_name" = 'Mahr'
WHERE a."first_name" = 'Max' AND a."last_name" = 'Richter'
UNION
SELECT a."id", b."id", 'husband'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Adam' AND b."last_name" = 'Schulman'
WHERE a."first_name" = 'Anne' AND a."last_name" = 'Hathaway'
UNION
SELECT a."id", b."id", 'son'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Jonathan' AND b."last_name" = 'Hathaway'
WHERE a."first_name" = 'Anne' AND a."last_name" = 'Hathaway'
UNION
SELECT a."id", b."id", 'husband'
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Kazushige' AND b."last_name" = 'Abe'
WHERE a."first_name" = 'Mieko' AND a."last_name" = 'Kawakami';

-- Insertion order doesn't matter - the opposite of person relatives
INSERT INTO "person_acquaintances"("person_a_id", "person_b_id")
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Max' AND b."last_name" = 'Richter'
WHERE a."first_name" = 'Fabrizio' AND a."last_name" = 'Tarducci'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Mieko' AND b."last_name" = 'Kawakami'
WHERE a."first_name" = 'Fabrizio' AND a."last_name" = 'Tarducci'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Max' AND b."last_name" = 'Richter'
WHERE a."first_name" = 'Richard' AND a."last_name" = 'Dawkins'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Anne' AND b."last_name" = 'Hathaway'
WHERE a."first_name" = 'Richard' AND a."last_name" = 'Dawkins'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Anne' AND b."last_name" = 'Hathaway'
WHERE a."first_name" = 'Mieko' AND a."last_name" = 'Kawakami'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Anne' AND b."last_name" = 'Hathaway'
WHERE a."first_name" = 'Max' AND a."last_name" = 'Richter'
UNION
SELECT a."id", b."id"
FROM "people" AS a
JOIN "people" AS b
    ON b."first_name" = 'Mieko' AND b."last_name" = 'Kawakami'
WHERE a."first_name" = 'Max' AND a."last_name" = 'Richter';

-- Assigning jobs to people
INSERT INTO "person_companies"("person_id", "company_id", "role")
SELECT "people"."id", "companies"."id", 'rapper'
FROM "people"
JOIN "companies" ON "companies"."name" = 'Sony Music Entertainment'
WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "companies"."id", 'professor'
FROM "people"
JOIN "companies" ON "companies"."name" = 'University of Oxford'
WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "companies"."id", 'composer'
FROM "people"
JOIN "companies" ON "companies"."name" = 'Deutsche Grammophon'
WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "companies"."id", 'actress'
FROM "people"
JOIN "companies" ON "companies"."name" = 'Universal Pictures'
WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "companies"."id", 'writer'
FROM "people"
JOIN "companies" ON "companies"."name" = 'Pan Macmillan'
WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "companies"."id", 'writer'
FROM "people"
JOIN "companies" ON "companies"."name" = 'Europa Editions'
WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami';

-- Assign properties of type home to people
INSERT INTO "person_properties"("person_id", "property_id")
SELECT "people"."id", "properties"."id"
FROM "people"
JOIN "properties" ON "properties"."id" = 1
WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "properties"."id"
FROM "people"
JOIN "properties" ON "properties"."id" = 2
WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "properties"."id"
FROM "people"
JOIN "properties" ON "properties"."id" = 3
WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "properties"."id"
FROM "people"
JOIN "properties" ON "properties"."id" = 4
WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "properties"."id"
FROM "people"
JOIN "properties" ON "properties"."id" = 6
WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter';

-- Assign properties that aren't home to people
INSERT INTO "person_properties"("person_id", "property_id", "home")
SELECT "people"."id", "properties"."id", 0
FROM "people"
JOIN "properties" ON "properties"."id" = 5
WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway';

-- Assign hobbies to people
INSERT INTO "person_hobbies"("person_id", "hobby_id")
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'painting graffiti'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'breakdancing'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'playing the drums'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'reading books'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'writing poetry'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'reading books'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'playing the drums'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'reading Greek mythology'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'playing basketball'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'playing video games'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'reading books'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "hobbies"."id"
FROM "people"
JOIN "hobbies" ON "hobbies"."id" = (
    SELECT "id" FROM "hobbies" WHERE "name" = 'wachting old sci-fi'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami';

-- Assign languages spoken to people
INSERT INTO "person_languages"("person_id", "language_id", "level")
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Italian'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "languages"."id", 'B1'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Spanish'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "languages"."id", 'C1'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'English'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'English'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "languages"."id", 'B2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'German'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "languages"."id", 'A2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'French'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'German'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'English'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'English'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "languages"."id", 'B2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'French'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "languages"."id", 'A2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Spanish'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "languages"."id", 'C2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Japanese'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "languages"."id", 'B1'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'English'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "languages"."id", 'B2'
FROM "people"
JOIN "languages" ON "languages"."id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Modern Chinese'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami';

-- Asign people skills
INSERT INTO "person_skills"
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'intricate rhyme schemes'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'versatile delivery'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'sharp social satire'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'storytelling'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'dishwashing'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'basketball'
) WHERE "people"."first_name" = 'Fabrizio' AND "people"."last_name" = 'Tarducci'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'science communciation'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'sharp social satire'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'evolutionary biology'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'logical thinking'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'debating'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'dramatic range'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'fence making'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'skiing'
) WHERE "people"."first_name" = 'Richard' AND "people"."last_name" = 'Dawkins'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'classical composition'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'piano performance'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'electronic production'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'sound design'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'storytelling'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'skiing'
) WHERE "people"."first_name" = 'Max' AND "people"."last_name" = 'Richter'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'vocal'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'dramatic range'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'comedic range'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'impressions'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'dishwashing'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'basketball'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'beginner'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'skiing'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'horse riding'
) WHERE "people"."first_name" = 'Anne' AND "people"."last_name" = 'Hathaway'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'storytelling'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "skills"."id", 'advanced'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'sharp social satire'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami'
UNION
SELECT "people"."id", "skills"."id", 'intermediate'
FROM "people"
JOIN "skills" ON "skills"."id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'horse riding'
) WHERE "people"."first_name" = 'Mieko' AND "people"."last_name" = 'Kawakami';


-- Update and query the database
-- Update people details - e.g. notes, last_name
UPDATE "people"
SET "notes" = 'Composer and pianist known for works such as "The Blue Notebooks" and the soundtrack to "Waltz with Bashir". Known for blending classical music with electronic elements.'
WHERE "first_name" = 'Max' AND "last_name" = 'Richter';

UPDATE "people"
SET "last_name" = 'Gatsby'
WHERE "first_name" = 'Anne' AND "last_name" = 'Hathaway';

-- Perform a soft deletion
UPDATE "people"
SET "deleted?" = 1
WHERE "first_name" = 'Mieko' AND "last_name" = 'Kawakami';

-- Search only for acquaintances, without their relatives
SELECT * FROM "people" WHERE "relative?" = 0;

-- Search for details of not deleted acquaintances
SELECT "first_name", "last_name", "birthday", "nationality", "notes" FROM "people" WHERE "deleted?" = 0 AND "relative?" = 0;

-- Reverse the soft deletion
UPDATE "people"
SET "deleted?" = 0
WHERE "first_name" = 'Mieko' AND "last_name" = 'Kawakami';

-- Update a property status, when someone moved
UPDATE "person_properties"
SET "home" = 1
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Anne' AND "last_name" = 'Gatsby'
) AND "property_id" = (
    SELECT "id" FROM "properties" WHERE "country" = 'Spain' AND "city" = 'Sevilla' AND "district" = 'Santa Cruz'
);

UPDATE "person_properties"
SET "home" = 0
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Anne' AND "last_name" = 'Gatsby'
) AND "property_id" = (
    SELECT "id" FROM "properties" WHERE "country" = 'US' AND "city" = 'Los Angeles' AND "district" = 'Calabasas'
);

-- Search for person properties details given a name and a surname
SELECT "country", "city", "district", "type", "person_properties"."home" FROM "properties"
JOIN "person_properties" ON "properties"."id" = "person_properties"."property_id"
WHERE "person_properties"."person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Anne' AND "last_name" = 'Gatsby'
);

-- Update language level
UPDATE "person_languages"
SET "level" = 'C1'
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Mieko' AND "last_name" = 'Kawakami'
) AND "language_id" = (
    SELECT "id" FROM "languages" WHERE "name" = 'Modern Chinese'
);

-- Search for languages spoken by your community
SELECT "people"."first_name", "people"."last_name", "languages"."name", "level"
FROM "person_languages"
JOIN "people" ON "person_languages"."person_id" = "people"."id"
JOIN "languages" ON "person_languages"."language_id" = "languages"."id";

-- Search for English Native speakers
SELECT "people"."first_name", "people"."last_name"
FROM "person_languages"
JOIN "people" ON "person_languages"."person_id" = "people"."id"
JOIN "languages" ON "person_languages"."language_id" = "languages"."id"
WHERE "languages"."name" = 'English' AND "level" = 'C2';

-- Search for person hobbies
SELECT "hobbies"."name"
FROM "person_hobbies"
JOIN "hobbies" ON "hobbies"."id" = "person_hobbies"."hobby_id"
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Fabrizio' AND "last_name" = 'Tarducci'
);

-- Update skill level
UPDATE "person_skills"
SET "level" = 'beginner'
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Max' AND "last_name" = 'Richter'
) AND "skill_id" = (
    SELECT "id" FROM "skills" WHERE "name" = 'storytelling'
);

-- Search for people with intermediate or advanced writing skills
SELECT "people"."first_name", "people"."last_name", "skills"."name", "level"
FROM "person_skills"
JOIN "people" ON "people"."id" = "person_skills"."person_id"
JOIN "skills" ON "skills"."id" = "person_skills"."skill_id"
WHERE "skills"."category" = 'writing' AND "level" IN ('intermediate', 'advanced');

-- Update where specific people where met
UPDATE "people"
SET "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Italy Trip'
) WHERE "first_name" = 'Fabrizio' AND "last_name" = 'Tarducci';

UPDATE "people"
SET "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Frankfurter Buchmesse'
) WHERE "first_name" = 'Richard' AND "last_name" = 'Dawkins';

UPDATE "people"
SET "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Film Soundtrack Experience'
) WHERE "first_name" = 'Max' AND "last_name" = 'Richter';

UPDATE "people"
SET "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Festival Cannes'
) WHERE "first_name" = 'Anne' AND "last_name" = 'Gatsby';

UPDATE "people"
SET "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Creative Writing Night'
) WHERE "first_name" = 'Mieko' AND "last_name" = 'Kawakami';

-- Search for people met at the Frankfurter Buchmesse
SELECT "first_name", "last_name"
FROM "people"
WHERE "met_at" = (
    SELECT "id" FROM "events" WHERE "name" = 'Frankfurter Buchmesse'
);

-- Search for people met in 2025
SELECT "first_name", "last_name"
FROM "people"
JOIN "events" ON "people"."met_at" = "events"."id"
WHERE "start_date" LIKE '2025%';

-- Search for acquaintances working at the Deutsche Grammophon
SELECT "people"."first_name", "people"."last_name", "role"
FROM "person_companies"
JOIN "people" ON "people"."id" = "person_companies"."person_id"
JOIN "companies" ON "companies"."id" = "person_companies"."company_id"
WHERE "companies"."name" = 'Deutsche Grammophon';

-- Update person's role at the company
UPDATE "person_companies"
SET "role" = 'translator'
WHERE "person_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Mieko' AND "last_name" = 'Kawakami'
) AND "company_id" = (
    SELECT "id" FROM "companies" WHERE "name" = 'Europa Editions'
);

-- Find a person with the highest amount of jobs
SELECT "people"."first_name", "people"."last_name"
FROM "person_companies"
JOIN "people" ON "people"."id" = "person_companies"."person_id"
GROUP BY "people"."first_name", "people"."last_name"
ORDER BY COUNT(*) DESC LIMIT 1;

-- Find the connections of a certain individual
SELECT a."first_name" AS "person_a_first_name", a."last_name" AS "person_a_last_name",
b."first_name" AS "person_b_first_name", b."last_name" AS "person_b_last_name"
FROM "person_acquaintances"
JOIN "people" AS a ON "person_acquaintances"."person_a_id" = a."id"
JOIN "people" AS b ON "person_acquaintances"."person_b_id" = b."id"
WHERE "person_a_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Max' AND "last_name" = 'Richter'
) OR "person_b_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Max' AND "last_name" = 'Richter'
);

-- Search for relatives of your contact
SELECT b."first_name" AS "relative_first_name", b."last_name" AS "relative_last_name", "relation"
FROM "person_relatives"
JOIN "people" AS b ON "person_relatives"."person_b_id" = b."id"
WHERE "person_a_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Richard' AND "last_name" = 'Dawkins'
);

-- Delete obsolete skill
DELETE FROM "person_skills"
WHERE person_id = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Fabrizio' AND "last_name" = 'Tarducci'
) AND skill_id = (
    SELECT "id" FROM "skills" WHERE "name" = 'dishwashing'
);
