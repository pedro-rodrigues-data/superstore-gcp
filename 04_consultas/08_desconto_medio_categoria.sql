SELECT
  category,
  ROUND(AVG(discount), 3) AS desconto_medio
FROM `projetodados-517016.superstore_silver.vendas`
GROUP BY category
ORDER BY desconto_medio DESC;
