# Case Técnico SQL — Systock (Versão Atualizada)

Repositório contendo a modelagem, carga de dados tratada da planilha `base_teste_systock.xlsx`, implementação da trigger para geração automática de fornecedores e backup completo do banco de dados PostgreSQL (`systock_case`).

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