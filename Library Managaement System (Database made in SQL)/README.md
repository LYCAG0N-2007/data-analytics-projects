# Library Management System (DBMS Project)

A simple database project that stores and manages the data of a library, such as books, members and book issue records. It is made using **SQL Server (SSMS)** as part of my first-semester Database Management System course.

## About the Project

In a library, a lot of information has to be kept in order: which books are available, who the members are, and who has taken which book. This project builds a small database to handle exactly that, and uses SQL queries to get useful information out of it.

## Objectives

- To design a simple database for a library
- To create tables and connect them using primary and foreign keys
- To practice basic SQL commands (`CREATE`, `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `ALTER`)
- To get useful information like issued books, pending returns and fines using queries

## Tools Used

| Tool | Purpose |
|------|---------|
| SQL Server | Database system |
| SQL Server Management Studio (SSMS) | Writing and running queries |
| GitHub | Storing the project |

## Database Design

The database has **3 tables**.

### 1. Books
Stores details of every book in the library.

| Column | Meaning |
|--------|---------|
| Book ID (PK) | Unique number of the book |
| Title | Name of the book |
| Author | Writer of the book |
| Category | Type of book (Programming, Fiction, etc.) |
| Copies | Number of copies available |

### 2. Members
Stores details of the people who are members of the library.

| Column | Meaning |
|--------|---------|
| Member ID (PK) | Unique number of the member |
| Name | Name of the member |
| Phone | Contact number |
| City | City of the member |

### 3. Issues
Stores which book was issued to which member.

| Column | Meaning |
|--------|---------|
| Issue ID (PK) | Unique number of the issue record |
| Book ID (FK) | Book that was issued |
| Member ID (FK) | Member who took the book |
| Issue Date | Date the book was issued |
| Return Date | Date the book was returned (empty if not returned yet) |
| Fine | Fine amount, if the book was returned late |

### Relationships

- One **member** can take many books, so Members to Issues is **one-to-many**
- One **book** can be issued many times, so Books to Issues is **one-to-many**

## Concepts Used

- Primary key and foreign key
- Data types (`INT`, `VARCHAR`, `DATE`)
- `WHERE`, `ORDER BY`, `GROUP BY`
- Aggregate functions: `COUNT`, `SUM`
- Joining tables to combine information
- `NULL` values and `IS NULL`
- `ALTER TABLE` to change the table structure

## Sample Queries

**Show all books of the Programming category**
```sql
SELECT * FROM Books WHERE Category = 'Programming';
```

**Show books that have not been returned yet**
```sql
SELECT * FROM Issues WHERE [Return Date] IS NULL;
```

**Show the number of books in each category**
```sql
SELECT Category, COUNT(*) FROM Books GROUP BY Category;
```

**Show total fine collected**
```sql
SELECT SUM(Fine) FROM Issues;
```

**Show member name and the book they took**
```sql
SELECT Members.Name, Books.Title, Issues.[Issue Date]
FROM Issues, Members, Books
WHERE Issues.[Member ID] = Members.[Member ID]
AND Issues.[Book ID] = Books.[Book ID];
```

**Add a new column to a table**
```sql
ALTER TABLE Members ADD Email VARCHAR(50);
```

## How to Run

1. Install SQL Server and SQL Server Management Studio (SSMS)
2. Download or clone this repository
3. Open the `.sql` file in SSMS
4. Run the script to create the database, tables and sample data
5. Run the queries one by one and check the output

## Project Structure

```
Library-Management-System/
|-- README.md
|-- library_database.sql
|-- screenshots/
```

## What I Learned

- How to plan a database before building it
- How tables are linked using keys
- How to write basic SQL queries and read their output
- Why `NULL` is different from an empty value
- How to fix my own errors when a query returns nothing

## Future Improvements

- Add separate tables for Authors and Categories
- Add a Fines table with payment status
- Add a staff table
- Create views and stored procedures
- Build a simple front-end for the system

## Author

**Lovish**
BCA (Data Analytics and AI), Lovely Professional University

- GitHub: [LYCAG0N-2007](https://github.com/LYCAG0N-2007)
- LinkedIn: [Lovish](https://www.linkedin.com/in/lovish-a84986433/)
