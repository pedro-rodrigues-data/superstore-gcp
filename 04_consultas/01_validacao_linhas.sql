SELECT COUNT(*) AS linhas
FROM `projetodados-517016.superstore_bronze.vendas`;
SELECT *
FROM `projetodados-517016.superstore_bronze.vendas`
ORDER BY SAFE_CAST(row_id AS INT64)
LIMIT 20;
