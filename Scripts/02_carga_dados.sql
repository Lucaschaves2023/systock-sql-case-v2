INSERT INTO public.entradas_mercadoria
(ordem_compra, data_entrada, nro_nfe, item, produto_id, descricao_produto, qtde_recebida, filial_id, custo_unitario)
VALUES(0, '', '', 0, '0'::character varying, '', 0, 0, 0);
INSERT INTO public.fornecedor
(idfornecedor, razao_social)
VALUES(0, '');
INSERT INTO public.pedido_compra
(pedido_id, data_pedido, item, produto_id, descricao_produto, ordem_compra, qtde_pedida, filial_id, data_entrega, qtde_entregue, qtde_pendente, preco_compra, fornecedor_id)
VALUES(0, '', 0, '0'::character varying, '', 0, 0, 0, '', 0, 0, 0, 0);
INSERT INTO public.produtos_filial
(filial_id, produto_id, descricao, estoque, preco_unitario, preco_compra, preco_venda, idfornecedor)
VALUES(0, '', '', 0, 0, 0, 0, 0);