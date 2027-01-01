-- Caso o SAFE_CAST ou PARSE_DATE não conseguisse corveter um valor, retornaria NULL
-- Aqui retornou 0
SELECT
  SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS order_date_nulos,
  SUM(CASE WHEN ship_date  IS NULL THEN 1 ELSE 0 END) AS ship_date_nulos,
  SUM(CASE WHEN sales      IS NULL THEN 1 ELSE 0 END) AS sales_nulos,
  SUM(CASE WHEN quantity   IS NULL THEN 1 ELSE 0 END) AS quantity_nulos,
  SUM(CASE WHEN discount   IS NULL THEN 1 ELSE 0 END) AS discount_nulos,
  SUM(CASE WHEN profit     IS NULL THEN 1 ELSE 0 END) AS profit_nulos
FROM `projetodados-517016.superstore_silver.vendas`;
