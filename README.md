# Design Document

By Karol Zuzda

Video overview: <URL HERE>

## 📋 Scope

The purpose of this database is to track the ever-growing list of contacts and provide the necessary context to the people we've met. It's designed as a private tool 🔧 to extend our memory 🧠 and to save the essential facts 📋 about the person, such as:
1. Person details: first name, last name, birthday, notes
2. Acquaintances: who does this person know from the pool already exisiting in the database
3. Relatives: short mention with a relation to the person
4. Events: in what circumstances did we meet this person
5. Companies: essential information plus the role a person fullfils at the company(ies)
6. Properties: where do they live and their home specficiation
7. Languages and skills: skills with a category; both with a specificed level
8. Hobbies: list of hobbies - extremelly helpful for gift ideas 🎁

Outside of scope of this database is:
- saving history: former employers, all events attended, etc.
- tracking of education history
- tracking of any information we couldn't gather at the cocktail party - medical records, lawsuits, etc.

## ✅ Functional Requirements

By using this database user should be able to write down the most necessary information about the person they've met to be able to relate them later. When querying the records they should easily find:
* specific language speakers
* people with skills developed in certain areas of interest
* people living in specific region or having a property there
* people working at the specific company
* people we have met at the specific event
* hobbies, event, notes that could help us with a recap on who is this person, how did we meet them and what should we pay attention to during our next encounter
* relatives if we're really close with that person
* birthdays
* social stars ⭐ - the most well connected people
* **Insert, Update, Select and Delete records of their choice**
* **perform soft deletion of people added**

User can't achieve following outputs using this database: 
- easily delete the people records as they form the cornerstone of the database - soft deletion available instead
- adding entities other then provied without modifying the database - key information can be written in _notes_ attribute of a person entity
- adding multitple events attended by a person - only the one we have met them (optional) by design
- provide more detailed information about the entities other then the person - no free writing fields like _notes_ available
 
## 🫂 Representation

### Entities

Entities representend in the database. The obligatory fields are mentioned explicitely. Their number has been reduced by design to allow quicker and more elastic data insertion.

1. *Person* - key entity representing a person met or his relative. Every person has the following attributes:
    * id - primary key
    * first name - required text field
    * last name - required text field
    * birthday - date in format _YYYY-MM-DD_
    * nationality - written in Pascal Case by convention, e.g. Italian
    * met_at - foreign key refering to event id, giving the possibility to indicate the occasion we have met someone. Optional by design - one or zero relation.
    * notes - free text field to write anything of use about a person
    * relative? - integer flag to signal whether a person is just someone relative and give a hint why less information has been filled out: 0 stands for no-relative and is a default value, 1 for being a relative
    * deleted? - soft deletion flag: 0 stands for no and is a default value, 1 for deleted

2. *Company*
    * id - primary key
    * name - required text field, every company needs to have a name, which doesn't need to be unique
    * sector - required text field, useful for the database purposes and corner cases where two companies have similiar names, yet they're operating in different fields
    * headquarters - text field to indicate company HQ: _city, country_ by convention, e.g. NYC, US
    * founded year - integer field: year when the company was founded

3. *Event*
    * id - primary key, used by a person entity to identify where we have met someone
    * name - required text field, not unique to allow similar events in different time intervals
    * place - required text field, not strictly defined to remain agile
    * type - free text field, written in Pascal Case, e.g. Workshop
    * start_date - date in format _YYYY-MM-DD_ indicating the start date or the date event took place (if it lasted only one day)
    * end_date - date in format _YYYY-MM-DD_, optional field

4. *Property*
    * id - primary key
    * country - text field indicating in which country the property is located
    * city - text field indicating in which city the property is located
    * district - text field indicating in which city district the property is located
    * type - text field to specify the type of property, e.g. villa, apartment

5. *Hobby*
    * id - primary key
    * name - required text field describing a hobby, e.g. reading Greek mythology

6. *Language*
    * id - primary key
    * name - required text field representing a language written in Pascal Case, e.g. English, Modern Chinese

7. *Skill*
    * id - primary key
    * name - required text field describing a skill, e.g. storytelling
    * category - optional text field assigning a more general label, e.g. writing for storytelling

### Relationships

![Networking Database Entity Relationship Diagram](Networking%20Database%20ERD.png)

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

## ⏱️ Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?

## 🛑 Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
* What might your database not be able to represent very well?
