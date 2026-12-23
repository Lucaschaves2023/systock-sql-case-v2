# Case Técnico SQL — Systock (Analista de Integração de Dados)

Repositório contendo a modelagem corrigida, carga de dados tratada da planilha `base_teste_systock.xlsx`, consultas SQL, implementação da trigger de fornecedores, estratégia de validação com o cliente e backup completo do banco PostgreSQL (`systock_case`).

---

## Estrutura do Repositório

```text
case-systock-v2/
├── README.md
├── backup_systock.sql
└── Scripts/
    ├── 01_create_tables.sql
    ├── 02_carga_dados.sql
    └── 03_trigger_fornecedor.sql
```

### Como Restaurar o Banco

* **Via Backup completo (`backup_systock.sql`):**
  ```bash
  createdb -U postgres systock_case
  psql -U postgres -d systock_case -f backup_systock.sql
  ```
* **Via Scripts individuais:** execute na ordem `01_create_tables.sql` → `02_carga_dados.sql` → `03_trigger_fornecedor.sql`.

---

## Parte 1 – Documentação do Processo de Importação

* **Ferramentas utilizadas:** PostgreSQL 17.12 e DBeaver para criação do schema, importação, tratamento dos dados e geração do dump (`pg_dump`).
* **Estrutura da planilha (`base_teste_systock.xlsx`):** 5 abas mapeadas para as tabelas:
  * `fornecedor` (`idfornecedor` int4, `razao_social` varchar) — 20 registros.
  * `produtos_filial` (`filial_id` int4, `produto_id` varchar, `descricao` varchar, `estoque` float8, `preco_unitario` float8, `preco_compra` float8, `preco_venda` float8, `idfornecedor` int4) — 20 registros.
  * `venda` (`venda_id` int8, `data_emissao` date, `horariomov` varchar, `produto_id` varchar, `qtde_vendida` float8, `valor_unitario` numeric(12,4), `filial_id` int8, `item` int4, `unidade_medida` varchar) — 33 registros.
  * `entradas_mercadoria` (`ordem_compra` float8, `data_entrada` date, `nro_nfe` varchar, `item` float8, `produto_id` varchar, `descricao_produto` varchar, `qtde_recebida` float8, `filial_id` int4, `custo_unitario` numeric(12,4)) — 20 registros.
  * `pedido_compra` (`pedido_id` float8, `data_pedido` date, `item` float8, `produto_id` varchar, `descricao_produto` varchar, `ordem_compra` float8, `qtde_pedida` float8, `filial_id` int4, `data_entrega` date, `qtde_entregue` float8, `qtde_pendente` float8, `preco_compra` float8, `fornecedor_id` int4) — 29 registros.
* **Ajustes no DDL (correção dos erros intencionais do enunciado):**
  * `entradas_mercadoria`: adicionada a coluna `ordem_compra` (exigida na chave primária e no vínculo com `pedido_compra`).
  * `produtos_filial`: corrigidos os nomes `decricao` → `descricao`, `idfonecedor` → `idfornecedor`, `idproduto` → `produto_id`, adicionada a vírgula antes da `CONSTRAINT` e criada a chave estrangeira `fk_produtos_fornecedor`.
  * `fornecedor`: corrigido `idforncedor` → `idfornecedor`, alterado o tipo de `varchar(25)` para `int4` para compatibilidade com a FK, e removida a coluna inexistente `idproduto` da chave primária.
* **Tratamentos aplicados na carga:**
  * Padronização de datas para o formato ISO (`YYYY-MM-DD`) e separadores decimais para ponto (`.`).
  * Limpeza de colunas duplicadas/residuais nas linhas 21 a 29 da aba `pedido_compra` e cálculo consistente da coluna `qtde_pendente` (`qtde_pedida - qtde_entregue`).
  * Sincronização da sequence `seq_idfornecedor` para o valor `20` após a carga inicial.

---

## Parte 2 – Consultas SQL Básicas

### 1. Consumo por produto no mês de Fevereiro de 2025 (quantidade e valor em R$)

```sql
SELECT
    v.produto_id,
    COALESCE(p.descricao, 'Produto não cadastrado') AS descricao_produto,
    SUM(v.qtde_vendida) AS total_qtde_vendida,
    ROUND(SUM(v.qtde_vendida * v.valor_unitario)::numeric, 2) AS total_valor_reais
FROM public.venda v
LEFT JOIN public.produtos_filial p
    ON p.produto_id = v.produto_id
   AND p.filial_id = v.filial_id
WHERE v.data_emissao >= '2025-02-01'
  AND v.data_emissao <  '2025-03-01'
GROUP BY v.produto_id, p.descricao
ORDER BY total_valor_reais DESC;
```

### 2. Produtos com requisição pendente (requisitados e não recebidos)

```sql
SELECT
    pc.pedido_id,
    pc.ordem_compra,
    pc.produto_id,
    pc.descricao_produto,
    pc.qtde_pedida,
    pc.qtde_entregue,
    pc.qtde_pendente,
    pc.data_pedido
FROM public.pedido_compra pc
LEFT JOIN public.entradas_mercadoria em
    ON em.ordem_compra = pc.ordem_compra
   AND em.produto_id   = pc.produto_id
   AND em.item         = pc.item
WHERE pc.qtde_pendente > 0
   OR em.ordem_compra IS NULL
ORDER BY pc.data_pedido, pc.pedido_id;
```

---

## Parte 3 – Transformações de Dados e Trigger

### 1. Consulta com concatenação, data `DD/MM/YYYY` e filtro (> 10 requisições)

```sql
SELECT
    pc.produto_id || ' - ' || COALESCE(pc.descricao_produto, p.descricao) AS "Produto",
    pc.qtde_pedida AS "Qtde Requisitada",
    TO_CHAR(pc.data_pedido, 'DD/MM/YYYY') AS "Data Solicitação"
FROM public.pedido_compra pc
LEFT JOIN public.produtos_filial p
    ON p.produto_id = pc.produto_id
   AND p.filial_id  = pc.filial_id
WHERE pc.qtde_pedida > 10
ORDER BY pc.data_pedido, pc.pedido_id;
```

### 2. Trigger de geração automática de `idfornecedor`

Implementada em `Scripts/03_trigger_fornecedor.sql` (`trg_gera_idfornecedor` + função `fn_gera_idfornecedor_produto`). Ao inserir um produto em `produtos_filial` com `idfornecedor IS NULL`, a trigger gera automaticamente o próximo ID numérico via `seq_idfornecedor`, cadastra o fornecedor correspondente em `public.fornecedor` e vincula o ID ao produto antes de gravar, mantendo a integridade referencial.

---

## Parte 4 – Estratégia de Validação com o Cliente (Fevereiro/2025)

### 1. Principais pontos a validar na reunião
* **Faturamento e volume de vendas:** confirmar se a quantidade total vendida e o faturamento bruto de fevereiro/2025 batem com o relatório gerencial do ERP do cliente.
* **Integridade de cadastro (produtos vendidos sem cadastro):** validar os itens `P21` a `P28` que aparecem em `venda`, mas não constam em `produtos_filial` (e vendas nas filiais 2 e 3).
* **Pedidos de compra x Entradas de mercadoria:** checar pedidos com `ordem_compra = 0` ou `qtde_pendente > 0` e confirmar se representam compras realmente em aberto ou falhas de integração.
* **Coerência de preços e datas:** sinalizar casos pontuais encontrados na base, como `data_entrega` anterior à `data_pedido` em alguns pedidos e produtos com `preco_venda` menor que `preco_compra`.

### 2. Técnicas para garantir exatidão e confiança
* **Batimento de totais (Reconciliação):** comparar somatórios macro (qtde, R$ total e contagem de registros) entre o ERP do cliente e o Systock.
* **Amostragem direcionada:** selecionar 3 a 5 notas fiscais (`nro_nfe`) e vendas específicas de fevereiro/2025 para conferir item a item ao vivo com o cliente.
* **Checklist de anomalias:** apresentar proativamente as divergências cadastrais encontradas antes que impactem a operação, definindo junto ao cliente a regra de tratamento.

### 3. Consultas SQL de apoio para a reunião

```sql
-- Resumo executivo de vendas em Fevereiro/2025 por filial
SELECT
    filial_id,
    COUNT(*) AS total_itens_vendidos,
    SUM(qtde_vendida) AS soma_qtde,
    ROUND(SUM(qtde_vendida * valor_unitario)::numeric, 2) AS faturamento_total
FROM public.venda
WHERE data_emissao >= '2025-02-01'
  AND data_emissao <  '2025-03-01'
GROUP BY filial_id
ORDER BY filial_id;

-- Auditoria: produtos vendidos em Fevereiro/2025 sem cadastro em produtos_filial
SELECT DISTINCT v.filial_id, v.produto_id
FROM public.venda v
LEFT JOIN public.produtos_filial p
    ON p.produto_id = v.produto_id
   AND p.filial_id  = v.filial_id
WHERE v.data_emissao >= '2025-02-01'
  AND v.data_emissao <  '2025-03-01'
  AND p.produto_id IS NULL
ORDER BY v.filial_id, v.produto_id;
```
