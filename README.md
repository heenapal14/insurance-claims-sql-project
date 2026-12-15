# Insurance Claims Database (SQL Project)

A beginner-level SQL project built in MySQL. It stores insurance customers, policies, claims and claim reviews, and answers 20 business questions about them.

The idea comes from my work experience reviewing insurance and medical claims data in a Human-in-the-Loop role. **All data in this project is fictional**, created only for practice.

## Database design

Four tables connected by keys:

| Table | What it stores | Key columns |
|---|---|---|
| `customers` | Who the customers are | `customer_id` (primary key), `name`, `city` |
| `policies` | Policies bought by customers | `policy_id` (primary key), `customer_id` (foreign key), `policy_type`, `premium` |
| `claims` | Claims made on policies | `claim_id` (primary key), `policy_id` (foreign key), `claim_date`, `amount`, `status` |
| `claim_reviews` | A reviewer's quality check of a claim | `review_id` (primary key), `claim_id` (foreign key), `reviewer`, `error_found` |

```
customers --< policies --< claims --< claim_reviews
```

## SQL skills used

- Creating a database and tables, with primary and foreign keys
- `INSERT`, `SELECT`, `WHERE`, `AND`, `IN`, `BETWEEN`, `LIKE`
- `ORDER BY`, `LIMIT`, `DISTINCT`
- `COUNT`, `SUM`, `AVG`, `MAX`, `ROUND`
- `GROUP BY` and `HAVING`
- `INNER JOIN` (including 3 tables) and `LEFT JOIN`

## How to run

1. Install MySQL and MySQL Workbench.
2. Open `01_setup.sql` in Workbench and click the lightning bolt once. This creates the `claims_db` database, the tables and the sample data.
3. Open `02_queries.sql`, highlight one query at a time and run it.

## Questions answered

| Part | Queries | Topic |
|---|---|---|
| A | Q1 to Q8 | Filtering and sorting claims and customers |
| B | Q9 to Q12 | Totals, averages and counts by group |
| C | Q13 to Q17 | Joining tables, and finding customers or claims with no match |
| D | Q18 to Q20 | Reviewer quality checks, like error rate per reviewer |

## Sample findings from the data

- There are 16 claims worth 7,76,500 in total. Ten are approved, three are pending and three are rejected.
- Life policies have the highest total claimed (3,50,000), followed by Health (3,02,000) and Vehicle (1,24,500).
- Three customers have never made a claim.
- Two approved claims have not been reviewed yet.
- Reviewer B found errors in 3 of 5 reviews (60%), compared with 20% for Reviewer A and 25% for Reviewer C.

## Author

Heena Pal
