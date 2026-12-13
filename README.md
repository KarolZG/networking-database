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

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
* What attributes will those entities have?
* Why did you choose the types you did?
* Why did you choose the constraints you did?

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
