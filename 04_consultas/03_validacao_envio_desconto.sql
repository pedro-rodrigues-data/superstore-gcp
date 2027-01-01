SELECT
  MIN(order_date) AS primeiro_pedido,
  MAX(order_date) AS ultimo_pedido,
  -- Um pedido não pode ser enviado antes de ser feito
  SUM(CASE WHEN ship_date < order_date THEN 1 ELSE 0 END) AS envio_antes_do_pedido,
  -- Desconto deve estar entre 0 e 1 
  MIN(discount) AS menor_desconto,
  MAX(discount) AS maior_desconto
FROM `projetodados-517016.superstore_silver.vendas`;
