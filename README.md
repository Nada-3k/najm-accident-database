# Traffic Accident Database

An Oracle SQL database for reporting and following up traffic accidents, inspired by how Saudi Arabia's Najm service works. It connects drivers, vehicles, accident agents, police and insurance companies.

![ER diagram](docs/er-diagram.png)

## What it answers

- Which drivers had an accident but have no insurance record?
- Which city has the most accidents?
- Which drivers own a sedan?
- Which officers handled more than one accident?
- In which accidents was the driver mostly at fault?

## Run it

Run the scripts in order in Oracle SQL Developer or SQL*Plus:

| Script | Purpose |
|---|---|
| `sql/00_reset_database.sql` | Drops the tables. **Use only in a practice schema.** Needs Oracle 23ai for `DROP TABLE IF EXISTS` |
| `sql/01_build_tables.sql` | Creates nine tables with keys and constraints |
| `sql/02_load_data.sql` | Adds sample data |
| `sql/03_queries.sql` | Runs the queries, one delete and one update |

All people, phone numbers, plates and accidents in the data are made up. Company names are only examples.

## About

Group project (four students) for IS 220, Princess Nourah bint Abdulrahman University, 2025. This is coursework and is not connected to Najm.
