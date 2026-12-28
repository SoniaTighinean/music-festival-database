# Music Festival Database

Relational database for managing a multi-edition music festival, designed and implemented in **Oracle Database 21c** with SQL and PL/SQL. University project for a Database Management Systems course. Table and column names are in Romanian.

## What it covers

- Clients, ticket types and tickets, with stock tracking and unique ticket series
- Festival editions, artists, stages and the concert schedule
- Sponsors and sponsorship contracts

## Data model

Entity-relationship diagram:

![Entity-relationship diagram](docs/erd.png)

Conceptual diagram:

![Conceptual diagram](docs/conceptual_diagram.png)

| Table | Contents |
|---|---|
| `client` | festival attendees |
| `tip_bilet` | ticket types, prices and available stock per edition |
| `bilet` | tickets bought by clients |
| `editie` | festival editions |
| `artist` | artists and their fees |
| `scena` | stages |
| `concert` | schedule linking edition, artist and stage |
| `sponsor` | sponsors |
| `contract_sponsorizare` | sponsorship contracts per edition |

## PL/SQL features

| Feature | Objects |
|---|---|
| Collections (nested table, associative array, varray) | `raport_colectii_editie` |
| Explicit and parameterized cursors | `raport_activitate_scene` |
| Stored function with exception handling | `get_data_concert_artist` |
| Entry validation with custom exceptions | `valideaza_acces_concert` |
| Statement-level trigger: restricts sponsor deletion to set hours | `trg_secu_sponsori` |
| Row-level trigger: updates ticket stock on sale | `trg_actualizare_stoc` |
| DDL trigger: blocks dropping objects | `trg_fara_drop` |
| Package with records and collections | `pachet_gestiune_festival` |

## How to run

Use an empty Oracle schema and run the scripts with **Run Script (F5)** in SQL Developer, in this order:

1. `sql/01_tables.sql`
2. `sql/02_data.sql`
3. `sql/03_reports.sql`
4. `sql/04_function_and_validation.sql`
5. `sql/05_triggers.sql`
6. `sql/06_package.sql`

Each script with PL/SQL objects also contains example calls.

`trg_fara_drop` prevents any `DROP` in the schema. To reset the database, run `sql/00_reset.sql`, which removes that trigger first. **It deletes all project data.**

All data in the scripts is sample data.