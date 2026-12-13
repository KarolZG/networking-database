-- Networking database designed to keep track of people met
-- Designed from the perspective of the single user
-- Person is the main entity
CREATE TABLE "people" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "birthday" NUMERIC DEFAULT NULL,
    "nationality" TEXT DEFAULT NULL,
    "notes" TEXT DEFAULT NULL,
    "met_at" INTEGER,
    "relative?" INTEGER DEFAULT 0, -- Flag indicating whether a person has been addded purely as a relative (1)
    "deleted?" INTEGER DEFAULT 0, -- Soft deletion mechanism, where 1 stands for deleted
    PRIMARY KEY("id"),
    FOREIGN KEY("met_at") REFERENCES "events"("id")
);

CREATE TABLE "companies" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "sector" TEXT NOT NULL,
    "headquarters" TEXT,
    "founded_year" INTEGER,
    PRIMARY KEY("id")
);

CREATE TABLE "properties" (
    "id" INTEGER,
    "country" TEXT,
    "city" TEXT,
    "district" TEXT,
    "type" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE "events" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "place" TEXT NOT NULL,
    "type" TEXT,
    "start_date" NUMERIC,
    "end_date" NUMERIC,
    PRIMARY KEY("id")
);

CREATE TABLE "skills" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "category" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE "languages" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE "hobbies" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- Juncture tables for many-to-many relationships
CREATE TABLE "person_relatives" (
    "person_a_id" INTEGER,
    "person_b_id" INTEGER,
    "relation" TEXT NOT NULL,
    PRIMARY KEY("person_a_id", "person_b_id"),
    FOREIGN KEY("person_a_id") REFERENCES "people"("id"),
    FOREIGN KEY("person_b_id") REFERENCES "people"("id")
);

CREATE TABLE "person_acquaintances" (
    "person_a_id" INTEGER,
    "person_b_id" INTEGER,
    PRIMARY KEY("person_a_id", "person_b_id"),
    FOREIGN KEY("person_a_id") REFERENCES "people"("id"),
    FOREIGN KEY("person_b_id") REFERENCES "people"("id")
);

CREATE TABLE "person_companies" (
    "person_id" INTEGER,
    "company_id" INTEGER,
    "role" TEXT NOT NULL,
    PRIMARY KEY("person_id", "company_id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("company_id") REFERENCES "companies"("id")
);

CREATE TABLE "person_properties" (
    "person_id" INTEGER,
    "property_id" INTEGER,
    "home" INTEGER DEFAULT 1, -- 1 means yes, 0 means no
    PRIMARY KEY("person_id", "property_id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("property_id") REFERENCES "properties"("id")
);

CREATE TABLE "person_skills" (
    "person_id" INTEGER,
    "skill_id" INTEGER,
    "level" TEXT CHECK("level" IN ('beginner', 'intermediate', 'advanced')),
    PRIMARY KEY("person_id", "skill_id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("skill_id") REFERENCES "skills"("id")
);

CREATE TABLE "person_languages" (
    "person_id" INTEGER,
    "language_id" INTEGER,
    "level" TEXT,
    PRIMARY KEY("person_id", "language_id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("language_id") REFERENCES "languages"("id")
);

CREATE TABLE "person_hobbies" (
    "person_id" INTEGER,
    "hobby_id" INTEGER,
    PRIMARY KEY("person_id", "hobby_id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("hobby_id") REFERENCES "hobbies"("id")
);

-- Views
-- View of exisiting connections only, excluding relatives with the event name
CREATE VIEW "connections_info" AS
SELECT "first_name" AS "first name", "last_name" AS "last name", "birthday", "nationality", "events"."name" AS "met at", "notes"
FROM "people"
JOIN "events" ON "people"."met_at" = "events"."id"
WHERE "deleted?" = 0 AND "relative?" = 0;

-- View of people met before 2026, sorted ascending by a year of the connection, first name, last name
CREATE VIEW "met_before_2026" AS
SELECT "first_name", "last_name", SUBSTR("events"."start_date", 1, 4) AS "year"
FROM "people"
JOIN "events" ON "people"."met_at" = "events"."id"
WHERE "start_date" < '2026-01-01'
ORDER BY "year", "first_name", "last_name";

-- View of people and their skills sorted by their level
CREATE VIEW "people_skills_sorted_by_proficiency" AS
SELECT "people"."first_name", "people"."last_name", "skills"."name", "level"
FROM "person_skills"
JOIN "people" ON "people"."id" = "person_skills"."person_id"
JOIN "skills" ON "skills"."id" = "person_skills"."skill_id"
ORDER BY CASE "level"
    WHEN 'advanced' THEN 1
    WHEN 'intermediate' THEN 2
    WHEN 'beginner' THEN 3
END;

-- View of English Native Speakers
CREATE VIEW "english_native_speakers" AS
SELECT "people"."first_name", "people"."last_name"
FROM "person_languages"
JOIN "people" ON "person_languages"."person_id" = "people"."id"
JOIN "languages" ON "person_languages"."language_id" = "languages"."id"
WHERE "languages"."name" = 'English' AND "level" = 'C2';

-- Indexes
CREATE INDEX "search_person_by_first_and_last_name" ON "people"("first_name", "last_name");
CREATE INDEX "search_people_by_deleted_and_relative_status" ON "people"("deleted?", "relative?");
CREATE INDEX "search_relatives_by_person_id" ON "person_relatives"("person_a_id");
CREATE INDEX "search_properties_by_home_status" ON "person_properties"("home");
CREATE INDEX "query_languages_based_on_level" ON "person_languages"("level");
