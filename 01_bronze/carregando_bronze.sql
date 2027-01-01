-- Criando o dataset bronze e carregando o CSV como veio (tudo texto).
-- Dataset não exite, foi usado o set @@location pra não usar a região padrão - US
SET @@location = 'southamerica-east1';

CREATE SCHEMA IF NOT EXISTS `projetodados-517016.superstore_bronze`
OPTIONS (location = 'southamerica-east1');

-- Carregando o CSV para a tabela bronze.vendas
-- Tudo String pra não ter problema com o Date, foi resolvido na silver
LOAD DATA OVERWRITE `projetodados-517016.superstore_bronze.vendas` (
  row_id  STRING,
  order_id STRING,
  order_date STRING,
  ship_date STRING,
  ship_mode STRING,
  customer_id STRING,
  customer_name STRING,
  segment  STRING,
  country STRING,
  city STRING,
  state STRING,
  postal_code STRING,
  region STRING,
  product_id STRING,
  category STRING,
  sub_category STRING,
  product_name STRING,
  sales STRING,
  quantity STRING,
  discount STRING,
  profit STRING
)
FROM FILES (
  format = 'CSV',
  uris = ['gs://projetodados-517016-superstore-raw/superstore/ingestion_date=2026-12-15/superstore.csv'],
  skip_leading_rows = 1,       
  encoding = 'ISO-8859-1'       
);
