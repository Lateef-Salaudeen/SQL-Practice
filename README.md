# SQL-Practice

SQL exercises and database projects.

## Purpose

This repository holds the queries and small databases I build while learning SQL.

## Topics

- SELECT, WHERE and ORDER BY
- JOINs
- GROUP BY and aggregates
- Creating tables and inserting data

## Projects

### 1. IT Helpdesk Tickets Database ([helpdesk_tickets.sql](helpdesk_tickets.sql))

A small database that tracks IT support tickets and the technicians who handle them. It is based on the kind of work I do in IT support. The data is made up for practice.

**What is inside**

- 2 tables: `technicians` and `tickets` (linked by `technician_id`)
- 4 technicians and 12 sample tickets
- 10 practice queries covering filtering, sorting, `GROUP BY`, `HAVING`, `LEFT JOIN`, dates and `NULL` values

**Questions the queries answer**

- Which tickets are still open, most urgent first?
- How many tickets are in each category and status?
- How many tickets does each technician have?
- How long does it take to resolve tickets in each category?
- Which tickets are unassigned or have been open too long?

**How to run it**

1. Open [sqliteonline.com](https://sqliteonline.com), or install DB Browser for SQLite.
2. Copy the full contents of `helpdesk_tickets.sql` and paste them into the SQL editor.
3. Run it. The tables are created and filled with data.
4. Run each query (Q1 to Q10) one at a time to see the results.

## Coming Soon

- A second database project (for example, a small sales or inventory database)
- Window functions and subqueries
