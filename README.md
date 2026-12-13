# Análise de Exportações do Porto de Santos

## Pergunta central
No Porto de Santos, entre 2015 e 2025, a variação do valor exportado dos
principais produtos foi explicada mais por mudanças de preço ou de quantidade?

## Escopo
- Fonte: Comex Stat (MDIC), base bruta de exportações
- Porto: Santos, URF 0817800 (a URF 0810600 foi excluída; ver Limitações)
- Período: 2015 a 2025 (anos fechados; 2026 fica de fora por estar incompleto)
- Produtos: 10 maiores por valor FOB em 2025
- Métricas: valor FOB (US$), peso líquido (kg) e preço médio por kg (FOB ÷ kg)

## Perguntas de apoio
1. Como evoluíram valor, volume e preço por kg ao longo dos anos?
2. Quais produtos têm preço mais estável e quais oscilam mais?
3. Em cada produto, a variação do valor veio de preço ou de quantidade?
4. Há anos em que preço e quantidade foram em direções opostas?
5. Existe um padrão por tipo de produto?

## Limitações conhecidas
- O FOB está em dólares correntes, sem ajuste de inflação
- A URF é um indicador do porto, não necessariamente o porto de embarque
- A análise mostra o que mudou, não prova a causa
- Há linhas com peso líquido zerado, que impedem o cálculo do preço por kg linha a linha. Por isso, o preço por kg é calculado de forma agregada (soma do FOB ÷ soma do peso). Essas linhas foram mantidas, pois representam apenas 0,0014% do valor FOB de Santos em 2025.
- A URF 0810600 (Santos) teve poucas linhas de exportação entre 2015 e 2018 e nenhuma a partir de 2019. Ela foi excluída por representar menos de 0,002% do valor FOB em cada ano.
- Todos os totais anuais da URF 0817800 foram conferidos com a consulta do site do Comex Stat e coincidem exatamente.

## Ferramentas
- **Python (pandas):** exploração e validação dos dados
- **PostgreSQL:** armazenamento e consultas SQL
- **DBeaver:** execução das consultas
- **Git e GitHub:** versionamento do código
- **Power BI:** dashboard (próxima etapa)

## Status
Dados de 2015 a 2025 carregados e validados no PostgreSQL. Próxima fase: análises em SQL.
