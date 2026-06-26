# car-rental-database

An **Oracle relational database** for a car-rental business ("Cheap Rent a Car"), implemented entirely in **SQL / PL-SQL**. It covers the full database lifecycle: schema design, constraints, sequences, indexes, views, triggers, stored functions/procedures, packages, seed data, and role-based user privileges.

## Domain model

The schema models manufacturers, vehicle models and categories, individual cars, customers, branch locations, rentals, and optional extra equipment:

`manufacturer` · `model` · `car_category` · `car` · `customer` · `location` · `car_rental` · `extra_equipment` · `extra_equipment_rental`

An ERD is provided in [`erd/car_rental_erd.architect`](erd/car_rental_erd.architect) (open with [SQL Power Architect](https://github.com/SQLPower/power-architect)).

## Tech stack

- **Oracle Database** (SQL DDL/DML + **PL/SQL**)
- Packages, stored procedures & functions, triggers, views, sequences, indexes
- Role-based access control (`general_user`, `read_only_user`)

## Repository structure

```
.
├── erd/
│   └── car_rental_erd.architect      # entity-relationship diagram (SQL Power Architect)
└── sql/
    ├── CREATE_USERS_script_SYS_PRIVS.sql   # users, roles & privileges (run as DBA)
    ├── DATABASE_SCHEMA_script_REVISED.sql  # tables & constraints
    ├── SEQUENCES_script_REVISED.sql        # sequences
    ├── INDEXES_script_REVISED.sql          # indexes
    ├── VIEWS_script_REVISED.sql            # views
    ├── FUNCTIONS_script_REVISED.sql        # stored functions
    ├── PROCEDURES_script_REVISED.sql       # stored procedures
    ├── PACKAGE_SPEC_REVISED.sql            # package specification
    ├── PACKAGE_BODY_REVISED.sql            # package body
    ├── TRIGGERS_script_REVISED.sql         # triggers
    ├── INSERT_DATA.sql                     # sample data
    └── ANONYMOUS_BLOCKS_REVISED.sql        # PL/SQL test blocks
```

## Setup

> Requires an Oracle instance (e.g. Oracle XE) and SQL\*Plus / SQL Developer.

Run the scripts **in this order** (each builds on the previous):

1. `CREATE_USERS_script_SYS_PRIVS.sql` — *(run as a DBA/SYS account; creates users & grants)*
2. `DATABASE_SCHEMA_script_REVISED.sql`
3. `SEQUENCES_script_REVISED.sql`
4. `INDEXES_script_REVISED.sql`
5. `VIEWS_script_REVISED.sql`
6. `FUNCTIONS_script_REVISED.sql`
7. `PROCEDURES_script_REVISED.sql`
8. `PACKAGE_SPEC_REVISED.sql`
9. `PACKAGE_BODY_REVISED.sql`
10. `TRIGGERS_script_REVISED.sql`
11. `INSERT_DATA.sql`
12. `ANONYMOUS_BLOCKS_REVISED.sql` — *(exercises the packages/procedures)*

> **Note:** `CREATE_USERS_script_SYS_PRIVS.sql` contains placeholder demo passwords for a local Oracle instance — change them for any real deployment.

## Collaboration

Group project for the **IT7005 (Database Programming)** module at **Bahrain Polytechnic**. The database design and PL/SQL implementation were a shared team effort.

- **Ali Hussain Alsaffar** — schema design, PL/SQL packages/procedures, and queries.
- Additional team members contributed to schema design, data, and testing.
