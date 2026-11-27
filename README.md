# Base Geográfica de João Monlevade – MG

## Descrição do Projeto

Este projeto tem como objetivo desenvolver uma base de dados geográfica do município de João Monlevade, localizado no estado de Minas Gerais, utilizando dados públicos disponibilizados pelo Instituto Brasileiro de Geografia e Estatística (IBGE), por meio do portal [IBGE – Downloads de Geociências](https://www.ibge.gov.br/geociencias/downloads-geociencias.html).

A base foi construída a partir dos dados da **Base de Faces de Logradouros do Censo Demográfico 2022**, selecionando os arquivos correspondentes ao município de João Monlevade. Esses dados representam espacialmente as faces dos logradouros e possuem atributos relacionados à identificação dos setores censitários, quadras, faces e nomes dos logradouros. <Cite refs={["turn240745search2","turn240745search4"]}/>

O processamento e a organização dos dados foram realizados utilizando o QGIS, incluindo a seleção das informações municipais, a criação de uma camada de pontos derivados das faces de logradouros e a preparação das camadas para armazenamento em banco de dados espacial.

Posteriormente, os dados foram importados para o PostgreSQL com a extensão PostGIS, permitindo o armazenamento, a organização e a realização de consultas espaciais.

O projeto é composto por três tabelas espaciais: faces de logradouros, municípios e pontos de logradouros. A estrutura permite trabalhar com diferentes tipos de geometria e realizar análises espaciais relacionadas à organização territorial e à distribuição dos logradouros de João Monlevade.

A iniciativa tem como finalidade aplicar os conceitos de coleta, tratamento, modelagem, armazenamento e documentação de dados geográficos, utilizando ferramentas de Sistemas de Informação Geográfica (SIG) e bancos de dados espaciais.