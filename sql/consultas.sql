-- 1. CONTAGEM DE REGISTROS POR TABELA
SELECT 'jmlogradouro' AS tabela, COUNT(*) AS total
FROM public.jmlogradouro
UNION ALL
SELECT 'jmmunicipio', COUNT(*)
FROM public.jmmunicipio
UNION ALL
SELECT 'jmponto', COUNT(*)
FROM public.jmponto;

-- 2. METADADOS DAS GEOMETRIAS: coluna, tipo e SRID
SELECT
    f_table_name AS tabela,
    f_geometry_column AS coluna_geom,
    type AS tipo_geometria,
    srid
FROM geometry_columns
WHERE f_table_schema = 'public'
  AND f_table_name IN ('jmlogradouro', 'jmmunicipio', 'jmponto')
ORDER BY f_table_name;

-- 3. VALIDAÇÃO DAS GEOMETRIAS: LOGRADOUROS
SELECT
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE geom IS NULL) AS geometrias_nulas,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND ST_IsEmpty(geom)
    ) AS geometrias_vazias,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND NOT ST_IsValid(geom)
    ) AS geometrias_invalidas
FROM public.jmlogradouro;

-- 4. VALIDAÇÃO DAS GEOMETRIAS: PONTOS
SELECT
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE geom IS NULL) AS geometrias_nulas,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND ST_IsEmpty(geom)
    ) AS geometrias_vazias,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND NOT ST_IsValid(geom)
    ) AS geometrias_invalidas
FROM public.jmponto;

-- 5. VALIDAÇÃO DAS GEOMETRIAS: MUNICÍPIO
SELECT
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE geom IS NULL) AS geometrias_nulas,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND ST_IsEmpty(geom)
    ) AS geometrias_vazias,
    COUNT(*) FILTER (
        WHERE geom IS NOT NULL AND NOT ST_IsValid(geom)
    ) AS geometrias_invalidas
FROM public.jmmunicipio;

-- 6. FACES DE LOGRADOUROS FORA DO LIMITE MUNICIPAL
SELECT COUNT(*) AS faces_fora_do_municipio
FROM public.jmlogradouro AS f
CROSS JOIN public.jmmunicipio AS m
WHERE NOT ST_Covers(m.geom, f.geom);

-- 7. VERIFICAÇÃO DOS ÍNDICES ESPACIAIS GiST
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
  AND indexdef ILIKE '%USING gist%'
ORDER BY tablename, indexname;

-- 8. SRID EFETIVAMENTE PRESENTE NAS GEOMETRIAS
SELECT 'jmlogradouro' AS tabela, ST_SRID(geom) AS srid, COUNT(*) AS quantidade
FROM public.jmlogradouro
GROUP BY ST_SRID(geom)
UNION ALL
SELECT 'jmmunicipio', ST_SRID(geom), COUNT(*)
FROM public.jmmunicipio
GROUP BY ST_SRID(geom)
UNION ALL
SELECT 'jmponto', ST_SRID(geom), COUNT(*)
FROM public.jmponto
GROUP BY ST_SRID(geom);