# RGI Trucking Database System

 Trucking Company Database Design & Implementation

## Project Overview
This project implements a fully normalized database for RGI Trucking Company, demonstrating the practical application of database normalization theory (1NF → 2NF → 3NF) and SQL implementation skills.

## Database Schema (3NF Design)

The final design consists of **5 tables**:

| Table | Primary Key | Foreign Key | Purpose |
|-------|-------------|-------------|---------|
| Licence | Licence_ID | - | Stores licence types and descriptions |
| Route | Route_ID | - | Stores route designations |
| Truck | Truck_ID | - | Stores truck descriptions |
| Driver | Driver_ID | Licence_ID | Stores driver personal information |
| Assignment | Assignment_ID | Driver_ID, Truck_ID, Route_ID | Links drivers to trucks and routes |

## Normalization Process

| Normal Form | Tables | Key Action |
|-------------|--------|------------|
| 1NF | 1 table | Atomic values, primary key identified |
| 2NF | 4 tables | Separated Truck, Route, and Assignment |
| 3NF | 5 tables | Added Licence table to remove transitive dependency |

## Files in This Repository

| File | Description |
|------|-------------|
| `database_schema.sql` | CREATE TABLE and INSERT statements for all 5 tables |
| `queries.sql` | SELECT queries to generate the trucking report |
| `assignment_document.pdf` | Complete written assignment with ERD and theory |

## Technologies Used
- MySQL 8.0
- MySQL Workbench

## How to Run

1. Open MySQL Workbench
2. Execute `database_schema.sql` to create and populate tables
3. Execute `queries.sql` to generate reports

## Author
**Name:** Katanda Bin Hamuri Jonathan
