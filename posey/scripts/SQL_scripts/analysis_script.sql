/* 1. Find a list of order IDs where either gloss_qty or poster_qty is greater
than 4000. Only include the id field in the resulting table. */

SELECT id 
FROM orders
WHERE gloss_qty > 4000  OR Poster_qty > 4000;

/* 2. Write a query that returns a list of orders where the standard_qty is 
zero and either the gloss_qty or poster_qty is over 1000. */

SELECT * 
FROM orders
WHERE standard_qty = 0 
  AND (gloss_qty >1000 or poster_qty >1000);

/* 3. Find all the company names that start with a 'C' or 'W', and where 
the primary contact contains 'ana' or 'Ana', but does not contain 'eana'. */

SELECT name
FROM accounts
WHERE (name like 'C%' OR name like 'W%')
 AND (primary_poc ILIKE '%Ana%' OR primary_poc ILIKE '%ana%' )
 AND (primary_poc NOT ILIKE '%eana%');

/* 4. Provide a table that shows the region for each sales rep along with their associated accounts.
Your final table should include three columns: the region name, the sales rep name, 
and the account name.
Sort the accounts alphabetically (A-Z) by account name. */

SELECT r.name AS region_name,
       s.name AS sales_rep_name,
	   a.name As account_name
FROM region r
  JOIN sales_reps s  ON r.id = s.region_id
  JOIN accounts a ON s.id = sales_rep_id
  ORDER BY a.name ASC;
