# Which MySQL client should you use on a Mac?

[中文](mysql-client-mac.md) · [DartShell guide](https://dartshell.com/blogs/mysql-client-mac)

A shop asks you to list every product with fewer than five units left. You send back two names. Someone points to the jasmine green tea and asks why it’s missing. There are exactly five packs on the shelf.

That one row makes a useful test when you’re choosing a MySQL client. Try producing the list, changing the rule and checking the result. Which part would you want to repeat at work?

## For an occasional lookup, try the mysql command line

Our local test database is called shop. Its stock table contains five products. The column names are 商品 (product) and 库存 (units in stock). If you already have the mysql client, connect to your test server, select the shop database and run this query against the sample table.

```sql
SELECT 商品, 库存
FROM stock
WHERE 库存 < 5
ORDER BY 库存;
```

SELECT picks the two columns we want to see. WHERE keeps only products below the threshold. ORDER BY puts the lowest stock count first. The first row is peach black tea with one pack left. Osmanthus oolong comes next with three.

![The mysql client returns two products with one and three packs left](images/mysql-client-mac/query.jpg)

If you need the same report tomorrow, save the query. Check the database name before you run it again, especially if you keep a separate database for each shop.

## For regular table browsing, try the filter field

Sequel Ace is worth a look if you mainly browse MySQL or MariaDB tables. A table view is handy when someone gives you a product name and you need to inspect the available columns before deciding how to filter.

If you also connect to servers and move files, DartShell Pro puts hosts, SFTP and databases in the same sidebar. In this example the local MySQL connection is already open. Expand shop and double-click stock. Look for the middle row, jasmine green tea (茉莉绿茶), with five packs left.

![The stock table in DartShell Pro before filtering](images/mysql-client-mac/shop.jpg)

The filter bar already supplies WHERE. Enter just `库存 < 5` and press Return. A complete SELECT statement belongs in a query editor.

On this run, the oolong appeared before the peach tea. Did the filter give us a different answer? Check the names and counts first. Both rows match. The command line query also specified an order. Click the arrow on the stock column until it sorts in ascending order. Now the row with one pack comes first.

## Should five packs trigger a reorder?

Ask the person placing the order whether the jasmine tea should go on today’s list. If it should, change the filter to `库存 <= 5` and press Return again. The two original rows remain and the jasmine tea appears as a third row.

![An inclusive filter adds the jasmine tea with five units left](images/mysql-client-mac/five.jpg)

Clear the filter and all five products return. Filtering changed which rows you could see. It left the quantities in the table untouched.

Keep a row exactly at the threshold when testing your own report. With only one, three, eight and twelve packs in the sample, both queries would have produced the same list. The five-pack row is the one that tells you whether the report matches the shop’s rule.
