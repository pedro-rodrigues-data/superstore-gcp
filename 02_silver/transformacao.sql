-- Criação tabela silver 
-- Convertendo os tipos das colunas da bronze e gravando na silver.

SET @@location = 'southamerica-east1';

-- Criando o dataset da camada silver
CREATE SCHEMA IF NOT EXISTS `projetodados-517016.superstore_silver`
OPTIONS (location = 'southamerica-east1');

-- Criação de tabela
CREATE OR REPLACE TABLE `projetodados-517016.superstore_silver.vendas` AS
SELECT
-- Pegue | faça(Conversão pra INT64) | chama de(AS)
-- SAFE_CAST - vira número
  SAFE_CAST(row_id AS INT64) AS row_id,
  TRIM(order_id) AS order_id,

-- Datas: o arquivo usa o formato americano
-- SAFE.PARSE_DATE vira data
  SAFE.PARSE_DATE('%m/%d/%Y', order_date) AS order_date,
  SAFE.PARSE_DATE('%m/%d/%Y', ship_date)  AS ship_date,

-- Removendo espaços nas pontas
  TRIM(ship_mode) AS ship_mode,
  TRIM(customer_id) AS customer_id,
  TRIM(customer_name) AS customer_name,
  TRIM(segment) AS segment,
  TRIM(country) AS country,
  TRIM(city) AS city,
  TRIM(state) AS state,
  TRIM(postal_code) AS postal_code,   
  TRIM(region) AS region,
  TRIM(product_id) AS product_id,
  TRIM(category) AS category,
  TRIM(sub_category) AS sub_category,
  TRIM(product_name) AS product_name,

-- Valores numéricos
  SAFE_CAST(sales    AS NUMERIC) AS sales,
  SAFE_CAST(quantity AS INT64) AS quantity,
  SAFE_CAST(discount AS NUMERIC) AS discount,
  SAFE_CAST(profit   AS NUMERIC) AS profit,

-- Por boa prática, saber a versão do dado, quando foi gerado.
-- Auditoria: quando esta tabela foi gerada
  CURRENT_TIMESTAMP() AS processado_em
 
FROM `projetodados-517016.superstore_bronze.vendas`;
