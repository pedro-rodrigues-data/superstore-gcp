-- Criando as tabelas que respondem a pergunta norteadora

SET @@location = 'southamerica-east1';

-- Criando o dataset da camada gold
CREATE SCHEMA IF NOT EXISTS `projetodados-517016.superstore_gold`
OPTIONS (location = 'southamerica-east1');

-- Tabela 1: lucro por categoria e região
-- Responde: quais categorias e regiões dão mais lucro?
CREATE OR REPLACE TABLE `projetodados-517016.superstore_gold.lucro_categoria_regiao` AS
SELECT
  category,
  region,
  -- Conta(count) os pedidos diferentes e com o DISTINCT conta apenas uma vez 
  COUNT(DISTINCT order_id)  AS qtd_pedidos,
  ROUND(SUM(sales), 2)      AS total_vendas,
  ROUND(SUM(profit), 2)     AS total_lucro,

  -- SAFE_DIVIDE evita erro caso alguma soma de vendas seja zero.
  -- Calculo margem de lucro, SAFE_DIVIDE(SUM(profit), SUM(sales)) = lucro / vendas
  ROUND(SAFE_DIVIDE(SUM(profit), SUM(sales)), 4) AS margem_lucro
FROM `projetodados-517016.superstore_silver.vendas`
GROUP BY category, region;

-- Tabela 2: impacto do desconto no lucro
-- Responde: os descontos estão prejudicando o lucro?
-- WITH, tabela temporária criada apenas durante a execução de uma única consulta.
CREATE OR REPLACE TABLE `projetodados-517016.superstore_gold.impacto_desconto` AS
WITH vendas_com_faixa AS (
  SELECT
    sales,
    profit,
    -- Case when, lógica condicional
    -- No dataset tem diversos descontos, foi agrupado pra fazer sentido
    -- 1.sem desconto, 2.% pequeno desconto, 3.% média desconto, 4.% grande desconto
    CASE
      WHEN discount = 0     THEN '1. Sem desconto'
      WHEN discount <= 0.2  THEN '2. Até 20%'
      WHEN discount <= 0.4  THEN '3. De 21% a 40%'
      ELSE                       '4. Acima de 40%'
    END AS faixa_desconto
  FROM `projetodados-517016.superstore_silver.vendas`
)
-- Calculo de quantos itens vendera, quanto vendeu, lucro, margem e prejuizo
SELECT
  faixa_desconto,
  COUNT(*) AS qtd_itens_vendidos,
  ROUND(SUM(sales), 2)  AS total_vendas,
  ROUND(SUM(profit), 2) AS total_lucro,
  ROUND(SAFE_DIVIDE(SUM(profit), SUM(sales)), 4) AS margem_lucro,
  -- Quantos itens deram prejuízo (lucro negativo) nessa faixa
  SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS itens_com_prejuizo
FROM vendas_com_faixa
GROUP BY faixa_desconto;
