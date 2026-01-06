-- write your queries here
-- Query 1
SELECT
  o.id,
  o.first_name,
  o.last_name,
  v.id,
  v.make,
  v.model,
  v.year,
  v.price,
  v.owner_id
FROM owners o
LEFT JOIN vehicles v
  ON o.id = v.owner_id
ORDER BY o.id;

-- Query 2
SELECT
  o.first_name,
  o.last_name,
  COUNT(v.id) AS count
FROM owners o
JOIN vehicles v
  ON o.id = v.owner_id
GROUP BY o.first_name, o.last_name
ORDER BY o.first_name ASC;

-- Query 3
SELECT
  o.first_name,
  o.last_name,
  CAST(AVG(v.price) AS INTEGER) AS average_price,
  COUNT(v.id) AS count
FROM owners o
JOIN vehicles v
  ON o.id = v.owner_id
GROUP BY o.first_name, o.last_name
HAVING COUNT(v.id) > 1
   AND AVG(v.price) > 10000
ORDER BY o.first_name DESC;
