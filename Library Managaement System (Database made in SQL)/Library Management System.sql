CREATE DATABASE [Library Management System]
use [Library Management System]

CREATE TABLE Books ([Book ID] INT PRIMARY KEY,Title VARCHAR(50),Author VARCHAR(50),Category VARCHAR(30),[Available Copies] INT)

INSERT INTO Books VALUES (1, 'The Girl In The Glass Case', 'Devashish Sardana', 'Psychological crime thriller', 5),
(2, 'It Ends With Us', 'Colleen Hoover', 'Romance', 4),
(3, 'Wings of Fire', 'APJ Abdul Kalam', 'Biography', 3),
(4, 'God of Malice ', 'Rina Kent', 'Romance', 2),
(5, 'Solo Leveling', 'Chugong', 'Fantasy', 6)



CREATE TABLE Members ([Member ID] INT PRIMARY KEY,[Name] VARCHAR(50),Phone VARCHAR(15),City VARCHAR(30))

INSERT INTO Members VALUES (101, 'Lovish', '8360000001', 'Amritsar'),
(102, 'Aman', '9876500002', 'Jalandhar'),
(103, 'Gurnoor', '9876500003', 'Ludhiana'),
(104, 'Aryan', '9876500004', 'Amritsar')


CREATE TABLE Issues ([Issue ID] INT PRIMARY KEY,[Book ID] INT,[member ID] INT,[Issue Date] DATE,[Return Date] DATE,Fine INT,FOREIGN KEY ([Book ID]) REFERENCES Books([Book ID]),FOREIGN KEY ([Member ID]) REFERENCES Members([Member ID]));

INSERT INTO Issues VALUES (1,1,101,'2026-10-01','2026-10-14',0),
(2, 2, 101, '2026-11-01','', 0),
(3, 3, 102, '2026-10-10','2026-11-02', 90),
(4, 1, 103, '2026-11-10','', 0),
(5, 5, 104, '2026-11-15','2026-11-25', 0)

select*from Issues
select*from Books
select*from Members

select*from Books order by Title

select*from Issues where [Return Date]=NULL

update Issues set [Return Date]= NULL where [Issue ID]=2 or [Issue ID]=4

select*from Issues where [Issue ID]=2 or [Issue ID]=4