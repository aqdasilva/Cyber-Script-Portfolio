Notes and scripts for CMD Labs
10/13/26 in class assignment
Equipment Tracking Table

This SQL creates a small database table that tracks borrowed equipment: what each item is, who has it, and whether it's available. It then fills the table with five sample records.

Tools Used
SQLite: the database engine
SQL: CREATE TABLE to build the table and INSERT INTO to add the data
What I Did
1. Created the table

I built a table named equipment with four columns:

Column	Type	Rules	Purpose
equipment_id	INTEGER	PRIMARY KEY	Unique ID for each item. SQLite fills it in automatically (1, 2, 3, ...)
item_name	TEXT	NOT NULL	What the item is. Required
borrowed_by	TEXT	allows NULL	Who has the item. Left empty (NULL) when no one has it
status	TEXT	NOT NULL	'Available' or 'Not Available'. Required
2. Added the data

One INSERT statement adds five rows. I left equipment_id out of the column list, so SQLite assigns the IDs itself.

equipment_id	item_name	borrowed_by	status
1	tablet	Daniel	Not Available
2	laptop	Sofia	Not Available
3	camera	NULL	Available
4	projector	NULL	Available
5	laptop	Maya	Not Available

Two laptops are listed. Because each has its own equipment_id, they're stored as separate items even though they share a name.

SQL Techniques Used
CREATE TABLE to define the columns and their data types
PRIMARY KEY to give every row a unique ID that fills in automatically
NOT NULL constraints so required fields can't be left blank
NULL to mark items that no one has borrowed
One multi-row INSERT INTO ... VALUES to add all the records at once
How to Run

Using the SQLite command line (replace equipment.sql with your file's name):

sqlite3 equipment.db < equipment.sql

To check the result:

sqlite3 equipment.db "SELECT * FROM equipment;"

Or open the database in DB Browser for SQLite and run the SQL in the Execute SQL tab.
