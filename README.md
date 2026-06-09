# Análise Estatística de Teste A/B com Databricks

## Visão Geral do Projeto

Este projeto analisa um teste A/B de marketing utilizando Python, Pandas, PySpark, Spark SQL e Databricks.

O objetivo é avaliar se uma campanha de anúncios aumentou a conversão dos usuários em comparação com um grupo controle.

## Resumo Visual do Projeto

![Resumo visual do projeto](images/ab_test_analysis_summary.png)

## Pergunta de Negócio

A campanha de anúncios aumentou a conversão dos usuários em comparação com o grupo controle?

## Dataset

O dataset utilizado é o **Marketing A/B Testing**, disponível no Kaggle.

Principais colunas:

- `user_id`: identificador único do usuário.
- `test_group`: grupo do experimento (`ad` ou `psa`).
- `converted`: indica se o usuário converteu ou não.
- `total_ads`: quantidade total de anúncios visualizados pelo usuário.
- `most_ads_day`: dia da semana com maior exposição a anúncios.
- `most_ads_hour`: hora do dia com maior exposição a anúncios.

## Ferramentas e Tecnologias

- Python
- Pandas
- Databricks
- PySpark
- Spark SQL
- Delta Lake
- Teste A/B Estatístico

## Etapas do Projeto

1. Carregamento do dataset no Databricks.
2. Análise exploratória inicial com Pandas.
3. Validação da qualidade dos dados: valores nulos, duplicados e distribuição dos grupos.
4. Cálculo da taxa de conversão por grupo.
5. Cálculo do uplift relativo.
6. Aplicação de teste estatístico para duas proporções.
7. Processamento e limpeza dos dados com PySpark.
8. Criação de uma tabela Gold com métricas de negócio.
9. Salvamento da tabela Gold em formato Delta.
10. Consulta dos resultados utilizando Spark SQL.

## Principais Resultados

| Métrica | Grupo Ad | Grupo PSA |
|---|---:|---:|
| Total de usuários | 564.577 | 23.524 |
| Conversões | 14.423 | 420 |
| Taxa de conversão | 2,55% | 1,79% |

## Uplift

O grupo exposto aos anúncios apresentou um uplift relativo de aproximadamente **43,09%** em comparação com o grupo controle.

## Conclusão Estatística

Foi aplicado um teste Z para duas proporções com o objetivo de comparar as taxas de conversão entre os grupos `ad` e `psa`.

O p-value obtido foi muito menor que 0,05, indicando que a diferença entre os grupos é estatisticamente significativa.

## Conclusão de Negócio

A campanha de anúncios apresentou impacto positivo e estatisticamente significativo na conversão dos usuários.

O grupo exposto aos anúncios teve uma taxa de conversão superior à do grupo controle.

## Estrutura do Repositório

```text
databricks-ab-test-statistical-analysis/
│
├── data/
│   └── raw/
│       └── marketing_AB.csv
│
├── docs/
│   └── ab_test_results_summary.md
│
├── notebooks/
│   └── 01_exploratory_analysis_local.ipynb
│
├── sql/
│   └── ab_test_uplift_analysis.sql
│
├── images/
│
└── README.md
```

## Resumo para Entrevistas

Neste projeto, utilizei Databricks e PySpark para processar um dataset real de teste A/B de marketing. Realizei a limpeza e validação dos dados, criei uma tabela Gold com métricas de conversão, salvei essa tabela em formato Delta e consultei os resultados com SQL.

Também apliquei um teste estatístico para duas proporções com o objetivo de verificar se a diferença nas taxas de conversão entre o grupo exposto aos anúncios e o grupo controle era estatisticamente significativa.

O resultado indicou que o grupo exposto aos anúncios apresentou uma taxa de conversão maior, com uplift relativo de aproximadamente 43,09%.