# Banking SQL Mini-Project (Sarthak Sharma)

**Overview**  
Small sample database to demonstrate SQL skills: schema design, CRUD operations, joins, aggregation, window functions and transaction-safe transfer steps.

**Files**  
- `schema.sql` — create database + tables (customers, accounts, transactions).  
- `data.sql` — sample INSERTs to populate the DB.  
- `queries.sql` — example SELECT / JOIN / GROUP BY / UPDATE / DELETE / window function / transaction steps.  
- `README.md` — this file.

**How to run (MySQL)**  
1. Open MySQL client or MySQL Workbench and run `schema.sql`.  
2. Run `data.sql` to insert sample data.  
3. Use queries in `queries.sql` to test and explore.  
4. For transfers and multi-step operations, use transactions (`START TRANSACTION; ... COMMIT;`).

**What to highlight in your application**  
- Demonstrates normalized schema and relationships (FKs).  
- Shows use of aggregation and window functions (MySQL 8+).  
- Includes safe transfer flow using SQL transactions (commit/rollback).  
- Easy to extend: add account types, interest schedules, or audit logs.

**Suggested next steps (optional to upload to GitHub)**  
- Add a `README` overview (already present).  
- Add simple Python/Node script to run transfers via API (shows full-stack integration).  
- Add ER diagram image and sample screenshots from MySQL Workbench.

**Contact**  
Sarthak Sharma — refer to resume for contact details.
