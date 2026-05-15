# 🏗️ Olist Analytics Engineering Portfolio

Pipeline analítico completo construído com **dbt Core + DuckDB** sobre o dataset
brasileiro de e-commerce Olist — mais de 100 mil pedidos reais.

Projeto desenvolvido como portfólio de Analytics Engineering, demonstrando
modelagem em camadas, qualidade de dados e documentação automatizada.


## 🛠️ Stack Técnica

| Ferramenta | Versão | Função |
|------------|--------|--------|
| dbt Core | 1.11 | Transformação e modelagem |
| DuckDB | 1.10 | Banco analítico local |
| Python | 3.12 | Ambiente e dependências |
| Git | - | Versionamento |


## 🏛️ Arquitetura Medallion

Seeds (CSV)
↓
Bronze — dados crus com tipagem correta
↓
Silver — joins, regras de negócio, enriquecimento
↓
Gold   — métricas certificadas para decisão

| Camada | Models | Descrição |
|--------|--------|-----------|
| 🥉 Bronze | 5 | Tipagem, padronização de datas e valores |
| 🥈 Silver | 2 | Joins entre entidades, KPIs intermediários |
| 🥇 Gold | 3 | Métricas agregadas prontas para consumo |


## 📊 Métricas Geradas

- **Receita por estado** com taxa de entrega no prazo
- **Evolução mensal** de receita e volume de pedidos
- **Classificação de vendedores** por performance (Platinum / Gold / Silver / At Risk)
- **Tempo médio de aprovação** e entrega por pedido


## ✅ Qualidade de Dados

20 testes automatizados cobrindo:
- Unicidade de chaves primárias
- Campos obrigatórios (not null)
- Valores aceitos por domínio (order_status, seller_tier)

dbt test

Done. PASS=20 WARN=0 ERROR=0


## 🚀 Como Rodar Localmente

```bash
# 1. Clonar o repositório
git clone https://github.com/SEU_USUARIO/olist-analytics-engineering.git
cd olist-analytics-engineering

# 2. Criar e ativar ambiente virtual
python -m venv venv
venv\Scripts\activate  # Windows
source venv/bin/activate  # Mac/Linux

# 3. Instalar dependências
pip install dbt-duckdb

# 4. Carregar dados e rodar o pipeline
dbt seed
dbt run
dbt test

# 5. Visualizar documentação
dbt docs generate
dbt docs serve
```

## 📁 Estrutura do Projeto

meu_portfolio/
├── models/
│   ├── bronze/          # Camada Bronze (5 models)
│   ├── silver/          # Camada Silver (2 models)
│   └── gold/            # Camada Gold (3 models)
├── seeds/               # Datasets Olist (CSV)
├── tests/               # Testes customizados
├── dbt_project.yml      # Configuração do projeto
└── README.md

## 📬 Contato

Feito por **Hilder Costa Mesquitela** — conecte-se no [LinkedIn](https://www.linkedin.com/in/hildermesquitela/)