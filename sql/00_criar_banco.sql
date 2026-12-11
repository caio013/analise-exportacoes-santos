-- ============================================================================
-- 1. CRIAÇÃO DA ESTRUTURA DA TABELA PRINCIPAL
-- ============================================================================
-- Define os tipos de dados otimizados para economizar espaço e garantir integridade
CREATE TABLE exportacoes (
    co_ano      SMALLINT,     -- Ano da operação (2 bytes)
    co_mes      SMALLINT,     -- Mês da operação (2 bytes)
    co_ncm      CHAR(8),      -- Código NCM fixo em 8 caracteres (preserva zeros à esquerda)
    co_unid     SMALLINT,     -- Código da unidade estatística
    co_pais     SMALLINT,     -- Código do país de destino
    sg_uf_ncm   VARCHAR(3),   -- Sigla do estado produtor/exportador
    co_via      SMALLINT,     -- Código do modal de transporte
    co_urf      INTEGER,      -- Código da Unidade da Receita Federal (ex: 817800 = Santos)
    qt_estat    BIGINT,       -- Quantidade estatística (suporta valores muito altos)
    kg_liquido  BIGINT,       -- Peso líquido em quilogramas
    vl_fob      BIGINT        -- Valor FOB em dólares americanos
);

-- ============================================================================
-- 2. VALIDAÇÃO E AUDITORIA DOS DADOS IMPORTADOS
-- ============================================================================
-- Visualiza uma amostra geral dos registros carregados
SELECT * FROM exportacoes;

-- Confere o total geral de linhas e a soma financeira global da tabela
SELECT COUNT(*), SUM(vl_fob) FROM exportacoes;

-- Confere o valor FOB total movimentado exclusivamente pelo Porto de Santos (URF 817800)
SELECT SUM(vl_fob) FROM exportacoes WHERE co_urf = 817800;

-- Consolida ano a ano o volume total de linhas e o faturamento exclusivo de Santos
SELECT co_ano, 
       COUNT(*) AS linhas,
       SUM(vl_fob) FILTER (WHERE co_urf = 817800) AS fob_santos
FROM exportacoes
GROUP BY co_ano
ORDER BY co_ano;

-- ============================================================================
-- 3. OTIMIZAÇÃO DE PERFORMANCE E MODELAGEM RELACIONAL
-- ============================================================================
-- Cria índices nas colunas mais filtradas para acelerar consultas e cruzamentos
CREATE INDEX idx_exp_ano     ON exportacoes (co_ano);
CREATE INDEX idx_exp_urf_ano ON exportacoes (co_urf, co_ano);
CREATE INDEX idx_exp_ncm     ON exportacoes (co_ncm);
CREATE INDEX idx_exp_pais    ON exportacoes (co_pais);

-- Atualiza as estatísticas internas do PostgreSQL para o otimizador usar os novos índices
ANALYZE exportacoes;

-- Define chaves primárias nas tabelas auxiliares (garante unicidade e acelera JOINs)
ALTER TABLE paises ADD PRIMARY KEY (co_pais);
ALTER TABLE ncm    ADD PRIMARY KEY (co_ncm);
ALTER TABLE urf    ADD PRIMARY KEY (co_urf);
ALTER TABLE via    ADD PRIMARY KEY (co_via);

-- ============================================================================
-- 4. CONSULTA ANALÍTICA (CRUZAMENTO DE TABELAS)
-- ============================================================================
-- Lista os 3 principais países compradores do Porto de Santos em 2025 por valor FOB
SELECT p.no_pais, 
       SUM(e.vl_fob) AS fob
FROM exportacoes e
JOIN paises p ON p.co_pais = e.co_pais
WHERE e.co_urf = 817800 
  AND e.co_ano = 2025
GROUP BY p.no_pais
ORDER BY fob DESC
LIMIT 3;

