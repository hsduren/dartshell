# How to Choose a macOS Postgres Client

The right PostgreSQL client for a Mac depends on what you do after connecting: browse tables and write SQL, administer database objects and permissions, or switch between server sessions and several database types. A six-row order table is a practical way to test the everyday workflow before committing to a tool.

| Workflow | Worth evaluating |
| --- | --- |
| Browse tables and run everyday queries | Postico |
| Administer PostgreSQL objects, roles and permissions | pgAdmin |
| Manage server connections alongside PostgreSQL, MySQL and Redis databases | DartShell Pro |

Postico is a native Mac database client with a focus on table browsing and SQL queries. pgAdmin is an open-source PostgreSQL administration tool. The following hands-on demonstration was performed in DartShell Pro; it is not a comparative benchmark or pricing review. 

## Connect to a test database

This example uses PostgreSQL 16.6 in an isolated test environment, not production data. In DartShell Pro, open Databases, add a connection, and select PostgreSQL. Name the connection something you can identify. The client and server are on the same test Mac: host `127.0.0.1`, port `5432`, database `studio`, and a read-only user named `reader`. Use the actual settings supplied for your own database.

When the client reported that SSL was required, the test server was configured to support SSL and the connection was retried successfully. Check the server's TLS policy and certificate requirements rather than disabling encryption to make an error disappear.

Expand the `demo` schema and its tables, and open `orders`. In this example the status values are Chinese: 已发货 means shipped; 待发货 means pending.

![Six sample orders in the test database](../assets/macos-postgres-client/table.jpg)

## Group shipped items by product

One pending mouse order contains five units. Adding all six quantities would give 16, which includes items that have not shipped. Open a query console for the `studio` database and run:

```sql
SELECT product, SUM(qty) AS total
FROM demo.orders
WHERE status = '已发货'
GROUP BY product
ORDER BY total DESC;
```

The WHERE condition filters rows before GROUP BY and SUM aggregate the remaining quantities. The recorded result contains four stands, three mice and two keyboards.

![Actual grouped result: four stands, three mice, two keyboards](../assets/macos-postgres-client/result.jpg)

## Verify the total independently

```sql
SELECT COUNT(*) AS orders,
       SUM(qty) AS shipped
FROM demo.orders
WHERE status = '已发货';
```

The second query returns three matching rows and nine units, consistent with 4 + 3 + 2. In this sample each row represents one order. In a real order-items table, count distinct order IDs when the business definition requires it.

![Actual independent result: three matching rows and nine units](../assets/macos-postgres-client/total.jpg)

## What to check before choosing

Use a non-production database to verify the connection and TLS policy, schema navigation, query execution and result checking. A dedicated database client can be the simplest choice for everyday PostgreSQL work. An administration tool suits frequent role and object management. An integrated client becomes more useful when database checks are part of a broader server-management workflow.

DartShell is a product I help develop. The screenshots and query results here are from our actual isolated test; the other products are described from their documentation, not timed or independently benchmarked.


## Reproduce the example

Run the [example SQL](../assets/macos-postgres-client/example.sql) in a disposable PostgreSQL test database. The transaction rolls back at the end. [Website guide](https://dartshell.com/blogs/macos-postgres-client) · [中文版](macos-postgres-client.md)
