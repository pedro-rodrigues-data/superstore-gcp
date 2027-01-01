SELECT
  category,
  ROUND(SUM(total_vendas), 2) AS vendas,
  ROUND(SUM(total_lucro), 2)  AS lucro,
  ROUND(SUM(total_lucro) / SUM(total_vendas), 4) AS margem
FROM `projetodados-517016.superstore_gold.lucro_categoria_regiao`
GROUP BY category
ORDER BY lucro DESC;
