SELECT
  (SELECT ROUND(SUM(profit), 2)      FROM `projetodados-517016.superstore_silver.vendas`) AS lucro_silver,
  (SELECT ROUND(SUM(total_lucro), 2) FROM `projetodados-517016.superstore_gold.lucro_categoria_regiao`) AS lucro_gold_1,
  (SELECT ROUND(SUM(total_lucro), 2) FROM `projetodados-517016.superstore_gold.impacto_desconto`) AS lucro_gold_2;
