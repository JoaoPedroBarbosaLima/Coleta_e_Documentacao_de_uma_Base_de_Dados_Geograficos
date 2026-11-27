# Base Geográfica de João Monlevade – MG

## 1. Descrição
Base geográfica urbana de João Monlevade,
com faces de logradouros, limite municipal
e pontos derivados dos logradouros.

## 2. Fontes
- Órgão: IBGE
- Produto: Censo Demográfico 2022
- Camada: Faces de Logradouros
- Município: João Monlevade – MG
- Código IBGE: 3136207
- Data de coleta: 27/11/2026
- URL: https://www.ibge.gov.br/geociencias/downloads-geociencias.html
- Licença: IBGE — CNEFE / Censo Demográfico / Malhas Territoriais

## 3. Sistema de referência
SRID: EPSG:4674
Datum: SIRGAS 2000

## 4. Tratamentos realizados
- Seleção dos dados de João Monlevade
- Importação para o QGIS
- Geração da camada de pontos
- Exportação para GeoPackage
- Importação para PostGIS
- Validação das geometrias

## 5. Tabelas-

## 5.1 Descrição dos Atributos — Camada `JM_Ponto`

Tabela referente aos centróides das faces de logradouros do município de João Monlevade (total de 4.699 feições), onde cada ponto representa um segmento de via em uma quadra específica.

| Campo | Tipo de Dado | Origem | Descrição Técnica | Exemplo |
| :--- | :--- | :--- | :--- | :--- |
| `fid` | Numérico (Inteiro) | Sistema (GeoPackage) | Identificador único sequencial (*Feature ID*) gerado automaticamente pelo banco espacial GeoPackage como chave primária. | `1` |
| `CD_SETOR` | Texto (*String*) | IBGE | Código geocodificado de 15 dígitos que identifica exclusivamente o Setor Censitário ao qual o logradouro pertence (iniciado por `3136207`, código de João Monlevade). | `3136207050000...` |
| `CD_QUADRA` | Texto (*String*) | IBGE | Código numérico de 3 dígitos que identifica a quadra dentro do respectivo setor censitário. | `001` |
| `CD_FACE` | Texto (*String*) | IBGE | Código numérico de 3 dígitos que identifica o lado (face) específico da quadra onde o segmento de logradouro está localizado. | `001` |
| `NM_TIP_LOG` | Texto (*String*) | IBGE | Tipo do logradouro conforme cadastro oficial (ex.: Rua, Avenida, Travessa, Praça, Rodovia). | `RUA`, `AVENIDA` |
| `NM_TIT_LOG` | Texto (*String*) | IBGE | Título ou patente associada ao nome do logradouro, quando aplicável (ex.: São, Santo, Doutor, Coronel). Assume valor `NULL` quando inexistente. | `SAO` |
| `NM_LOG` | Texto (*String*) | IBGE | Nome principal do logradouro (via pública), sem o tipo nem o título. | `ANDRADE` |
| `TOT_RES` | Numérico (Inteiro) | IBGE | Quantidade total de endereços exclusivamente residenciais (domicílios particulares) contabilizados naquela face de quadra. | `35` |
| `TOT_GERAL` | Numérico (Inteiro) | IBGE | Quantidade total de endereços cadastrados naquela face de quadra, somando domicílios residenciais, estabelecimentos comerciais, institucionais, religiosos e edificações em construção. | `49` |
| `layer` | Texto (*String*) | Processamento (QGIS) | Nome da camada ou arquivo vetorial de origem de onde a feição foi extraída durante o processamento no QGIS (metadado de linhagem). | `3136207_faces_...` |
| `path` | Texto (*String*) | Processamento (QGIS) | Caminho absoluto no sistema de arquivos local onde o arquivo vetorial de origem estava armazenado no momento da consolidação da camada. | `F:/Projetos/...` |

### Observações Técnicas
* **Chave Composta Oficial (IBGE):** A identificação única de uma face de logradouro no padrão do CNEFE é formada pela concatenação dos campos `CD_SETOR` + `CD_QUADRA` + `CD_FACE` (totalizando 21 caracteres).
* **Metadados de Linhagem (`layer` e `path`):** Atributos gerados automaticamente pelas ferramentas de geoprocessamento do QGIS durante a extração/empacotamento das camadas.



## 5.2 Descrição dos Atributos — Camada `face_de_logradouro_JM`

Tabela referente aos segmentos lineares das faces de logradouros do município de João Monlevade (total de 4.699 feições), representando a geometria vetorial (`MultiLineString`) de cada trecho de via por lado de quadra. Possui o mesmo esquema de atributos da camada de centróides (`JM_Ponto`).

| Campo | Tipo de Dado | Origem | Descrição Técnica | Exemplo |
| :--- | :--- | :--- | :--- | :--- |
| `fid` | Numérico (Inteiro) | Sistema (GeoPackage) | Identificador único sequencial (*Feature ID*) gerado automaticamente pelo banco espacial GeoPackage como chave primária. | `1` |
| `CD_SETOR` | Texto (*String*) | IBGE | Código geocodificado de 15 dígitos que identifica exclusivamente o Setor Censitário ao qual o trecho de logradouro pertence (iniciado por `3136207`, código de João Monlevade). | `3136207050000...` |
| `CD_QUADRA` | Texto (*String*) | IBGE | Código numérico de 3 dígitos que identifica a quadra dentro do respectivo setor censitário. | `001` |
| `CD_FACE` | Texto (*String*) | IBGE | Código numérico de 3 dígitos que identifica o lado (face) específico da quadra representado pelo segmento de linha. | `001` |
| `NM_TIP_LOG` | Texto (*String*) | IBGE | Tipo do logradouro conforme cadastro oficial (ex.: Rua, Avenida, Travessa, Praça, Rodovia). | `RUA`, `AVENIDA` |
| `NM_TIT_LOG` | Texto (*String*) | IBGE | Título ou patente associada ao nome do logradouro, quando aplicável (ex.: São, Santo, Doutor, Coronel). Assume valor `NULL` quando inexistente. | `NULL` |
| `NM_LOG` | Texto (*String*) | IBGE | Nome principal do logradouro (via pública), sem o tipo nem o título. | `ANDRADE`, `FERNAO DIAS` |
| `TOT_RES` | Numérico (Inteiro) | IBGE | Quantidade total de endereços exclusivamente residenciais (domicílios particulares) contabilizados naquela face de quadra. | `35` |
| `TOT_GERAL` | Numérico (Inteiro) | IBGE | Quantidade total de endereços cadastrados naquela face de quadra, somando domicílios residenciais, estabelecimentos comerciais, institucionais, religiosos e edificações em construção. | `49` |
| `layer` | Texto (*String*) | Processamento (QGIS) | Nome da camada ou arquivo vetorial de origem de onde a feição foi extraída durante o processamento no QGIS (metadado de linhagem). | `3136207_faces_...` |
| `path` | Texto (*String*) | Processamento (QGIS) | Caminho absoluto no sistema de arquivos local onde o arquivo vetorial de origem estava armazenado no momento da consolidação da camada. | `F:/Projetos/...` |

### Relacionamento Espacial e Tabular
* **Correspondência 1:1 com `JM_Ponto`:** Cada linha (`MultiLineString`) desta camada corresponde exatamente a um ponto (`Point`) na camada `JM_Ponto` (centróide da face), compartilhando a mesma chave composta natural (`CD_SETOR` + `CD_QUADRA` + `CD_FACE`).

## 5.3 Descrição dos Atributos — Camada `JM_Municipio_2025`

Tabela referente ao limite político-administrativo oficial do município de João Monlevade (total de 1 feição poligonal do tipo `MultiPolygon`), extraída da Malha Municipal Digital do IBGE.

| Campo | Tipo de Dado | Origem | Descrição Técnica | Exemplo |
| :--- | :--- | :--- | :--- | :--- |
| `fid` | Numérico (Inteiro) | Sistema (GeoPackage) | Identificador único sequencial (*Feature ID*) gerado automaticamente pelo banco espacial GeoPackage como chave primária. | `1` |
| `CD_MUN` | Texto (*String*) | IBGE | Código geocodificado oficial de 7 dígitos que identifica exclusivamente o município no Brasil. | `3136207` |
| `NM_MUN` | Texto (*String*) | IBGE | Nome oficial do município. | `João Monlevade` |
| `CD_RGI` | Texto (*String*) | IBGE | Código de 6 dígitos da Região Geográfica Imediata à qual o município pertence. | `310026` |
| `NM_RGI` | Texto (*String*) | IBGE | Nome da Região Geográfica Imediata (agrupamento de municípios que têm um centro urbano local como referência). | `João Monlevade` |
| `CD_RGINT` | Texto (*String*) | IBGE | Código de 4 dígitos da Região Geográfica Intermediária à qual o município pertence. | `3105` |
| `NM_RGINT` | Texto (*String*) | IBGE | Nome da Região Geográfica Intermediária (escala regional articulada por um polo urbano maior). | `Ipatinga` |
| `CD_UF` | Texto (*String*) | IBGE | Código geocodificado de 2 dígitos da Unidade da Federação (Estado). | `31` |
| `NM_UF` | Texto (*String*) | IBGE | Nome completo da Unidade da Federação. | `Minas Gerais` |
| `SIGLA_UF` | Texto (*String*) | IBGE | Sigla oficial de 2 letras da Unidade da Federação. | `MG` |
| `CD_REGIAO` | Texto (*String*) | IBGE | Código numérico de 1 dígito da Grande Região geográfica brasileira. | `3` |
| `NM_REGIAO` | Texto (*String*) | IBGE | Nome da Grande Região geográfica brasileira. | `Sudeste` |
| `SIGLA_RG` | Texto (*String*) | IBGE | Sigla oficial de 2 letras da Grande Região geográfica. | `SE` |
| `CD_CONCURB` | Texto (*String*) | IBGE | Código da Concentração Urbana (arranjo populacional de grande porte), quando aplicável. Assume valor `NULL` quando o município não integra uma concentração urbana classificada. | `NULL` |
| `NM_CONCURB` | Texto (*String*) | IBGE | Nome da Concentração Urbana, quando aplicável. Assume valor `NULL` quando inexistente. | `NULL` |
| `AREA_KM2` | Numérico (Decimal) | IBGE | Área territorial total oficial do município expressa em quilômetros quadrados ($\text{km}^2$), calculada pelo IBGE. | `98,231` |

### Relacionamento Espacial e Tabular
* **Relacionamento Hierárquico (1:N):** O polígono único desta camada (`CD_MUN = '3136207'`) contém espacialmente todas as 4.699 feições das camadas `JM_Ponto` e `face_de_logradouro_JM`, cujo código de setor censitário (`CD_SETOR`) inicia-se pelos mesmos 7 dígitos do código municipal (`3136207`).