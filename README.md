# FlowerShopBlooms

A MariaDB database project for managing a flower shop. It models suppliers, flowers, categories, employees, customers, orders, and events, with sample data and SQL examples.

## What this project demonstrates

- A 12-table relational schema with primary and foreign keys
- Constraints, cascading relationships, and indexes
- Disjoint flower subtypes: `YEARROUND` and `SEASONAL`
- Many-to-many relationships through associative tables
- SQL joins, views, aggregation, subqueries, `UNION`, and data-changing operations

This is an educational SQL project, not a production application.

## Tech stack

- MariaDB
- SQL

## Repository contents

| Path | Purpose |
| --- | --- |
| `schema.sql` | Creates a fresh database, tables, constraints, and indexes |
| `data.sql` | Loads fictional sample records |
| `queries.sql` | Read-only reporting queries and documented mutation examples |
| `tests.sql` | Basic schema and data validation checks |
| `assets/er_diagram.png` | Entity-relationship diagram |

## ER diagram

![FlowerShopBlooms ER diagram](assets/er_diagram.png)

The diagram separates flowers into year-round and seasonal subtypes. Associative tables link flowers to categories and orders, and suppliers to events.

## Requirements

- MariaDB Server
- MariaDB or MySQL command-line client
- An account permitted to create and drop databases

## Fresh setup

> **Warning:** `schema.sql` drops `FlowerShopBlooms` if it already exists. Run it only against an environment where the database is safe to replace.

Clone the project and run the scripts from the repository directory:

```bash
git clone https://github.com/nanopiano/FlowerShopBlooms.git
cd FlowerShopBlooms

mysql -u root -p < schema.sql
mysql -u root -p < data.sql
mysql -u root -p FlowerShopBlooms < tests.sql
```

Verify the setup:

```bash
mysql -u root -p FlowerShopBlooms -e "SHOW TABLES;"
mysql -u root -p FlowerShopBlooms -e "SELECT COUNT(*) AS flower_count FROM FLOWER;"
```

## Running SQL examples

Run the reporting examples from `queries.sql` only after setup:

```bash
mysql -u root -p FlowerShopBlooms < queries.sql
```

The file separates read-only reports from mutation examples. Mutation examples are disabled by default. To run them, review and remove the `-- EXAMPLE:` delimiters for the statements you intend to execute.

## Resetting the database

```bash
mysql -u root -p < schema.sql
mysql -u root -p < data.sql
```

This destroys and recreates the entire `FlowerShopBlooms` database.

## Validation

`tests.sql` checks the following when run:

- All 12 expected tables exist
- All 10 flowers have exactly one subtype record
- Referential integrity rejects unknown flower and order references
- Negative flower quantities are rejected
- Cascade deletion removes flower line items
- The sample data totals and rose category are present

Constraint tests intentionally rely on SQL statement failures; run the script in a development database only.

## Limitations

- This project is a schema and SQL exercise, not an application or API.
- The sample records are fictional and are for demonstration only.
- It does not include a production deployment or automated CI workflow.

## License

MIT. See [`LICENSE`](LICENSE).
