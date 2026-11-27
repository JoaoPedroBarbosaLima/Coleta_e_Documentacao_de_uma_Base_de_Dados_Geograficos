CREATE EXTENSION postgis;

CREATE TABLE IF NOT EXISTS public.jmlogradouro
(
    id integer NOT NULL DEFAULT nextval('jmlogradouro_id_seq'::regclass),
    geom geometry(MultiLineString,4674),
    fid bigint,
    cd_setor character varying(16) COLLATE pg_catalog."default",
    cd_quadra character varying(3) COLLATE pg_catalog."default",
    cd_face character varying(3) COLLATE pg_catalog."default",
    nm_tip_log character varying(20) COLLATE pg_catalog."default",
    nm_tit_log character varying(30) COLLATE pg_catalog."default",
    nm_log character varying(60) COLLATE pg_catalog."default",
    tot_res bigint,
    tot_geral bigint,
    layer character varying COLLATE pg_catalog."default",
    path character varying COLLATE pg_catalog."default",
    CONSTRAINT jmlogradouro_pkey PRIMARY KEY (id)
);


CREATE TABLE IF NOT EXISTS public.jmmunicipio
(
    id integer NOT NULL DEFAULT nextval('jmmunicipio_id_seq'::regclass),
    geom geometry(MultiPolygon,4674),
    fid bigint,
    cd_mun character varying(7) COLLATE pg_catalog."default",
    nm_mun character varying(100) COLLATE pg_catalog."default",
    cd_rgi character varying(6) COLLATE pg_catalog."default",
    nm_rgi character varying(100) COLLATE pg_catalog."default",
    cd_rgint character varying(4) COLLATE pg_catalog."default",
    nm_rgint character varying(100) COLLATE pg_catalog."default",
    cd_uf character varying(2) COLLATE pg_catalog."default",
    nm_uf character varying(50) COLLATE pg_catalog."default",
    sigla_uf character varying(2) COLLATE pg_catalog."default",
    cd_regiao character varying(1) COLLATE pg_catalog."default",
    nm_regiao character varying(20) COLLATE pg_catalog."default",
    sigla_rg character varying(2) COLLATE pg_catalog."default",
    cd_concurb character varying(7) COLLATE pg_catalog."default",
    nm_concurb character varying(100) COLLATE pg_catalog."default",
    area_km2 double precision,
    CONSTRAINT jmmunicipio_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.jmponto
(
    id integer NOT NULL DEFAULT nextval('jmponto_id_seq'::regclass),
    geom geometry(Point,4674),
    fid bigint,
    cd_setor character varying(16) COLLATE pg_catalog."default",
    cd_quadra character varying(3) COLLATE pg_catalog."default",
    cd_face character varying(3) COLLATE pg_catalog."default",
    nm_tip_log character varying(20) COLLATE pg_catalog."default",
    nm_tit_log character varying(30) COLLATE pg_catalog."default",
    nm_log character varying(60) COLLATE pg_catalog."default",
    tot_res bigint,
    tot_geral bigint,
    layer character varying COLLATE pg_catalog."default",
    path character varying COLLATE pg_catalog."default",
    CONSTRAINT jmponto_pkey PRIMARY KEY (id)
);