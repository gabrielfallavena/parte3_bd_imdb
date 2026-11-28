-- ==========================================================
-- Sistema de Resenhas de Filmes e Series (estilo IMDB)
-- Fundamentos de Banco de Dados - Trabalho Pratico, Parte I
-- SGBD: PostgreSQL
-- ==========================================================

CREATE TABLE usuario (
    id_usuario      SERIAL       PRIMARY KEY,
    nome_usuario    VARCHAR(30)  NOT NULL UNIQUE,
    email           VARCHAR(100) NOT NULL UNIQUE,
    data_cadastro   DATE         NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE genero (
    id_genero  SERIAL      PRIMARY KEY,
    nome       VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE obra (
    id_obra         SERIAL       PRIMARY KEY,
    titulo          VARCHAR(150) NOT NULL,
    tipo            VARCHAR(5)   NOT NULL CHECK (tipo IN ('FILME', 'SERIE')),
    id_genero       INTEGER      NOT NULL REFERENCES genero (id_genero) ON DELETE RESTRICT,
    ano_lancamento  SMALLINT     NOT NULL CHECK (ano_lancamento >= 1888),
    duracao_min     SMALLINT     CHECK (duracao_min > 0),
    sinopse         TEXT,
    UNIQUE (titulo, tipo, ano_lancamento),
    CHECK (tipo = 'FILME' OR duracao_min IS NULL)
);

CREATE TABLE pessoa (
    id_pessoa       SERIAL       PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    pais_origem     VARCHAR(60)
);

CREATE TABLE participacao (
    id_obra     INTEGER      NOT NULL REFERENCES obra (id_obra)     ON DELETE CASCADE,
    id_pessoa   INTEGER      NOT NULL REFERENCES pessoa (id_pessoa) ON DELETE CASCADE,
    funcao      VARCHAR(12)  NOT NULL CHECK (funcao IN ('DIRETOR', 'ROTEIRISTA', 'ATOR')),
    personagem  VARCHAR(100),
    PRIMARY KEY (id_obra, id_pessoa, funcao),
    CHECK (funcao = 'ATOR' OR personagem IS NULL)
);

CREATE TABLE resenha (
    id_resenha        SERIAL    PRIMARY KEY,
    id_usuario        INTEGER   NOT NULL REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    id_obra           INTEGER   NOT NULL REFERENCES obra (id_obra)       ON DELETE CASCADE,
    nota              SMALLINT  NOT NULL CHECK (nota BETWEEN 1 AND 10),
    texto             TEXT,
    data_publicacao   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_usuario, id_obra)
);

CREATE TABLE curtida (
    id_usuario    INTEGER   NOT NULL REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    id_resenha    INTEGER   NOT NULL REFERENCES resenha (id_resenha) ON DELETE CASCADE,
    data_curtida  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_usuario, id_resenha)
);

CREATE TABLE quero_ver (
    id_usuario   INTEGER NOT NULL REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    id_obra      INTEGER NOT NULL REFERENCES obra (id_obra)       ON DELETE CASCADE,
    data_adicao  DATE    NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_usuario, id_obra)
);

CREATE TABLE favoritado (
    id_usuario     INTEGER NOT NULL REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    id_obra        INTEGER NOT NULL REFERENCES obra (id_obra)       ON DELETE CASCADE,
    data_favorito  DATE    NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_usuario, id_obra)
);

CREATE TABLE premio (
    id_premio     SERIAL       PRIMARY KEY,
    id_obra       INTEGER      NOT NULL REFERENCES obra (id_obra) ON DELETE CASCADE,
    nome          VARCHAR(80)  NOT NULL,
    categoria     VARCHAR(80)  NOT NULL,
    ano_cerimonia SMALLINT     NOT NULL CHECK (ano_cerimonia >= 1888),
    vencedor      BOOLEAN      NOT NULL DEFAULT FALSE,
    UNIQUE (id_obra, nome, categoria, ano_cerimonia)
);
