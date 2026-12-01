# FlowerShopBlooms

A small MariaDB database project for a flower shop. It models inventory, suppliers, customers, employees, orders, product categories, and events, with sample data and SQL exercises.

## What this project demonstrates

- A 12-table relational schema with primary keys, foreign keys, constraints, and indexes
- Flower subtypes represented by `YEARROUND` and `SEASONAL` tables
- Many-to-many relationships represented by `FLOWER_ORDER`, `FLOWER_CATEGORY`, and `SUPPLIER_EVENT`
- Example SQL using joins, aggregation, views, subqueries, and `UNION`

This is an educational SQL project, not a production-ready application or database deployment.

## Tech stack

- MariaDB
- SQL

## Repository contents

| Path | Purpose |
| --- | --- |
| `schema.sql` | Creates the `FlowerShopBlooms` database, tables, constraints, and indexes |
| `data.sql` | Inserts the sample records |
| `queries.sql` | SQL examples and exercises; includes both read and write operations |
| `assets/er_diagram.png` | Entity-relationship diagram |

## Requirements

Install MariaDB Server and the MariaDB command-line client. These instructions assume the `mysql` client is available in your terminal and that your database account can create a database and tables.

## Set up a fresh database

From the repository directory, run the schema and sample-data scripts in order:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < data.sql
```

Enter your MariaDB password when prompted. `schema.sql` creates the `FlowerShopBlooms` database; `data.sql` selects that database and loads the sample rows.

To check that the tables were created, connect and list them:

```bash
mysql -u root -p FlowerShopBlooms -e "SHOW TABLES;"
```

## Running the SQL examples

**Use a disposable copy of the database before running `queries.sql`.** It contains schema and data changes, including `CREATE VIEW`, `DELETE`, `ALTER TABLE`, `UPDATE`, and `CREATE INDEX`. It is not a read-only query file, and parts of it are not designed to be run repeatedly without resetting the database.

The script can be run with:

```bash
mysql -u root -p < queries.sql
```

Review the script first and run only the statements you intend to use. To start over, remove the sample database and repeat setup. **This permanently deletes the database and all its data:**

```bash
mysql -u root -p -e "DROP DATABASE FlowerShopBlooms;"
mysql -u root -p < schema.sql
mysql -u root -p < data.sql
```

## Design notes

The ER diagram shows flowers connected to suppliers and categories, with order line items linking flowers to customer orders. `YEARROUND` and `SEASONAL` store subtype-specific details for flowers. The associative tables represent relationships where either side can be related to multiple records.

## Limitations

- The repository contains SQL scripts and sample data, not an application or API.
- The sample data is for demonstration and should not be treated as real customer information.
- `queries.sql` mixes reporting examples with database mutations; it should be split into read-only reports and separate exercises in a future cleanup.
- The project does not include automated tests or a documented production deployment process.

## License

MIT. See [`LICENSE`](LICENSE).
