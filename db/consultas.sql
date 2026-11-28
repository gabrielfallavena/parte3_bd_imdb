-- ==========================================================
-- Dados de teste - Sistema de Resenhas de Filmes e Series
-- Executar depois de tabelas.sql
-- Contem casos de borda propositais
--   * genero sem obras (Terror)
--   * obras sem resenha (ids 9 e 10)
--   * usuario sem nenhuma atividade (felipe)
--   * resenha sem texto (so nota)
--   * pessoa sem participacao (id 15)
--   * pessoa com varias funcoes na mesma obra (diretor + roteirista)
--   * obras com 1 unica resenha (ids 6 e 8)
-- ==========================================================

-- ---------- genero ----------
INSERT INTO genero (id_genero, nome) VALUES
  (1, 'Drama'),
  (2, 'Comédia'),
  (3, 'Ficção Científica'),
  (4, 'Crime'),
  (5, 'Terror');            -- sem obras

-- ---------- usuario ----------
INSERT INTO usuario (id_usuario, nome_usuario, email, data_cadastro) VALUES
  (1, 'ana.cinefila', 'ana@exemplo.com',    '2026-01-10'),
  (2, 'bruno',        'bruno@exemplo.com',  '2026-01-15'),
  (3, 'carla',        'carla@exemplo.com',  '2026-02-01'),
  (4, 'diego',        'diego@exemplo.com',  '2026-02-20'),
  (5, 'elisa',        'elisa@exemplo.com',  '2026-03-05'),
  (6, 'felipe',       'felipe@exemplo.com', '2026-03-10');  -- sem atividade de resenha/curtida

-- ---------- obra ----------
INSERT INTO obra (id_obra, titulo, tipo, id_genero, ano_lancamento, duracao_min, sinopse) VALUES
  (1,  'Cidade de Deus',           'FILME', 4, 2002, 130, 'A vida na favela carioca entre o tráfico e a esperança.'),
  (2,  'Central do Brasil',        'FILME', 1, 1998, 110, 'Uma ex-professora ajuda um menino a procurar o pai.'),
  (3,  'Parasita',                 'FILME', 1, 2019, 132, 'Uma família pobre infiltra-se na casa de uma família rica.'),
  (4,  'Interestelar',             'FILME', 3, 2014, 169, 'Exploradores viajam por um buraco de minhoca.'),
  (5,  'Breaking Bad',             'SERIE', 4, 2008, NULL, 'Um professor de química vira fabricante de drogas.'),
  (6,  'Dark',                     'SERIE', 3, 2017, NULL, 'Desaparecimentos revelam segredos entre gerações.'),
  (7,  'O Auto da Compadecida',    'FILME', 2, 2000, 104, 'As aventuras de João Grilo e Chicó no sertão.'),
  (8,  'Cinema Paradiso',          'FILME', 1, 1988, 155, 'Um cineasta relembra sua infância no cinema da vila.'),
  (9,  'Filme Sem Resenha',        'FILME', 2, 2021,  95, 'Comédia ainda não resenhada por ninguém.'),
  (10, 'Ainda Estou Aqui',         'FILME', 1, 2024, 137, 'Uma mulher luta para reconstruir a família após um desaparecimento.');

-- ---------- pessoa ----------
INSERT INTO pessoa (id_pessoa, nome, data_nascimento, pais_origem) VALUES
  (1,  'Fernando Meirelles',     '1955-11-09', 'Brasil'),
  (2,  'Fernanda Montenegro',    '1929-10-16', 'Brasil'),
  (3,  'Walter Salles',          '1956-04-12', 'Brasil'),
  (4,  'Bong Joon-ho',           '1969-09-14', 'Coreia do Sul'),
  (5,  'Song Kang-ho',           '1967-01-17', 'Coreia do Sul'),
  (6,  'Christopher Nolan',      '1970-07-30', 'Reino Unido'),
  (7,  'Matthew McConaughey',    '1969-11-04', 'Estados Unidos'),
  (8,  'Vince Gilligan',         '1967-02-10', 'Estados Unidos'),
  (9,  'Bryan Cranston',         '1956-03-07', 'Estados Unidos'),
  (10, 'Guel Arraes',            '1953-12-12', 'Brasil'),
  (11, 'Matheus Nachtergaele',   '1968-02-03', 'Brasil'),
  (12, 'Selton Mello',           '1972-12-30', 'Brasil'),
  (13, 'Giuseppe Tornatore',     '1956-05-27', 'Itália'),
  (14, 'Alexandre Rodrigues',    '1983-05-27', 'Brasil'),
  (15, 'Pessoa Sem Obra',        NULL,         NULL),          -- sem participacao
  (16, 'Baran bo Odar',          '1978-01-01', 'Alemanha');

-- ---------- participacao ----------
INSERT INTO participacao (id_obra, id_pessoa, funcao, personagem) VALUES
  -- Cidade de Deus
  (1, 1,  'DIRETOR',    NULL),
  (1, 14, 'ATOR',       'Buscapé'),
  (1, 11, 'ATOR',       'Sandro Cenoura'),
  (1, 12, 'ATOR',       'Mané Galinha'),
  -- Central do Brasil
  (2, 3,  'DIRETOR',    NULL),
  (2, 2,  'ATOR',       'Dora'),
  -- Parasita (Bong: diretor E roteirista)
  (3, 4,  'DIRETOR',    NULL),
  (3, 4,  'ROTEIRISTA', NULL),
  (3, 5,  'ATOR',       'Ki-taek'),
  -- Interestelar
  (4, 6,  'DIRETOR',    NULL),
  (4, 6,  'ROTEIRISTA', NULL),
  (4, 7,  'ATOR',       'Cooper'),
  -- Breaking Bad
  (5, 8,  'DIRETOR',    NULL),
  (5, 8,  'ROTEIRISTA', NULL),
  (5, 9,  'ATOR',       'Walter White'),
  -- Dark (sem elenco cadastrado)
  (6, 16, 'DIRETOR',    NULL),
  -- O Auto da Compadecida
  (7, 10, 'DIRETOR',    NULL),
  (7, 11, 'ATOR',       'João Grilo'),
  (7, 12, 'ATOR',       'Chicó'),
  -- Cinema Paradiso
  (8, 13, 'DIRETOR',    NULL),
  (8, 13, 'ROTEIRISTA', NULL),
  -- Filme Sem Resenha
  (9, 10, 'DIRETOR',    NULL),
  (9, 12, 'ATOR',       'Protagonista'),
  -- Ainda Estou Aqui
  (10, 3, 'DIRETOR',    NULL),
  (10, 2, 'ATOR',       'Eunice (idosa)');

-- ---------- resenha ----------
INSERT INTO resenha (id_resenha, id_usuario, id_obra, nota, texto, data_publicacao) VALUES
  (1,  1, 1, 10, 'Obra-prima do cinema brasileiro.',      '2026-02-01 10:00'),
  (2,  1, 2,  9, 'Emocionante do início ao fim.',         '2026-02-02 11:00'),
  (3,  1, 3,  9, 'Crítica social afiada.',                '2026-02-03 12:00'),
  (4,  1, 4,  8, 'Visualmente impressionante.',           '2026-02-04 13:00'),
  (5,  1, 5, 10, 'Melhor série já feita.',                '2026-02-05 14:00'),
  (6,  2, 1,  9, 'Direção ousada.',                       '2026-02-10 10:00'),
  (7,  2, 3, 10, 'Perfeito.',                             '2026-02-11 10:00'),
  (8,  2, 4,  7, 'Bom, mas longo demais.',                '2026-02-12 10:00'),
  (9,  2, 7,  8, 'Divertidíssimo.',                       '2026-02-13 10:00'),
  (10, 3, 1,  8, 'Muito bom.',                            '2026-03-01 09:00'),
  (11, 3, 2, 10, 'Atuação inesquecível.',                 '2026-03-02 09:00'),
  (12, 3, 3,  8, 'Ótimo roteiro.',                        '2026-03-03 09:00'),
  (13, 3, 6,  9, 'Complexa e envolvente.',                '2026-03-04 09:00'),
  (14, 3, 8,  9, 'Um clássico sensível.',                 '2026-03-05 09:00'),
  (15, 4, 1,  6, 'Achei superestimado.',                  '2026-03-10 20:00'),
  (16, 4, 4,  5, 'Confuso.',                              '2026-03-11 20:00'),
  (17, 4, 5,  9, 'Excelente roteiro.',                    '2026-03-12 20:00'),
  (18, 4, 7,  7, 'Engraçado.',                            '2026-03-13 20:00'),
  (19, 5, 3,  7, NULL,                                    '2026-03-20 15:00'),   -- so nota
  (20, 5, 5,  8, 'Muito bom.',                            '2026-03-21 15:00'),
  (21, 5, 2,  6, 'Lento.',                                '2026-03-22 15:00');

-- ---------- curtida ----------
INSERT INTO curtida (id_usuario, id_resenha) VALUES
  (2,1),(2,2),(2,5),
  (3,1),(3,3),(3,5),(3,6),
  (4,1),(4,5),(4,7),(4,10),
  (5,1),(5,5),(5,6),(5,14),
  (1,6),(1,7),(1,10),(1,14),(1,17);

-- ---------- quero_ver ----------
INSERT INTO quero_ver (id_usuario, id_obra) VALUES
  (1,6),(1,9),
  (2,2),(2,7),(2,9),
  (3,9),
  (4,10),(4,8),
  (5,4),
  (6,6),(6,9),(6,10);

-- ---------- favoritado ----------
INSERT INTO favoritado (id_usuario, id_obra) VALUES
  (1,1),(1,2),(1,3),(1,5),
  (2,3),(2,1),(2,4),(2,8),
  (3,2),(3,3),(3,8),(3,6),(3,4),
  (4,1),(4,5),
  (5,3);

-- ---------- premio ----------
INSERT INTO premio (id_obra, nome, categoria, ano_cerimonia, vencedor) VALUES
  (1, 'Oscar', 'Melhor Direção',            2004, FALSE),
  (1, 'Oscar', 'Melhor Roteiro Adaptado',   2004, FALSE),
  (1, 'Oscar', 'Melhor Fotografia',         2004, FALSE),
  (1, 'Oscar', 'Melhor Montagem',           2004, FALSE),
  (2, 'Oscar', 'Melhor Filme Estrangeiro',  1999, FALSE),
  (2, 'Oscar', 'Melhor Atriz',              1999, FALSE),
  (2, 'Globo de Ouro', 'Melhor Filme Estrangeiro', 1999, TRUE),
  (3, 'Oscar', 'Melhor Filme',              2020, TRUE),
  (3, 'Oscar', 'Melhor Direção',            2020, TRUE),
  (3, 'Oscar', 'Melhor Roteiro Original',   2020, TRUE),
  (4, 'Oscar', 'Melhores Efeitos Visuais',  2015, TRUE),
  (4, 'Oscar', 'Melhor Trilha Sonora',      2015, FALSE),
  (5, 'Emmy',  'Melhor Série Dramática',    2012, FALSE),
  (5, 'Emmy',  'Melhor Série Dramática',    2013, TRUE),
  (5, 'Emmy',  'Melhor Série Dramática',    2014, TRUE),
  (7, 'Grande Prêmio do Cinema Brasileiro', 'Melhor Filme', 2001, FALSE),
  (8, 'Oscar', 'Melhor Filme Estrangeiro',  1990, TRUE);

-- ---------- ajusta as sequences (ids foram inseridos manualmente) ----------
SELECT setval(pg_get_serial_sequence('usuario','id_usuario'), (SELECT MAX(id_usuario) FROM usuario));
SELECT setval(pg_get_serial_sequence('genero','id_genero'),   (SELECT MAX(id_genero)  FROM genero));
SELECT setval(pg_get_serial_sequence('obra','id_obra'),       (SELECT MAX(id_obra)    FROM obra));
SELECT setval(pg_get_serial_sequence('pessoa','id_pessoa'),   (SELECT MAX(id_pessoa)  FROM pessoa));
SELECT setval(pg_get_serial_sequence('resenha','id_resenha'), (SELECT MAX(id_resenha) FROM resenha));
SELECT setval(pg_get_serial_sequence('premio','id_premio'),   (SELECT MAX(id_premio)  FROM premio));

-- ==========================================================
-- Sistema de Resenhas de Filmes e Series
-- A partir daqui temos as consultas desenvolvidas. Devem ser executadas após a inserção dos dados teste
-- ==========================================================

-- ==========================================================
-- Visão:
-- Estatisticas de cada obra: genero, quantidade de resenhas e nota media.
-- Evita repetir o JOIN + agregacao em toda consulta que precisa da nota media de uma obra e do genero.
-- ==========================================================
CREATE OR REPLACE VIEW vw_obra_estatisticas AS
SELECT o.id_obra,
       o.titulo,
       o.tipo,
       o.ano_lancamento,
       g.id_genero,
       g.nome AS genero,
       COUNT(r.id_resenha) AS qtd_resenhas,
       ROUND(AVG(r.nota), 2) AS nota_media
FROM obra o
JOIN genero g ON g.id_genero = o.id_genero
LEFT JOIN resenha r ON r.id_obra = o.id_obra -- obras sem resenha aparecem com qtd_resenhas = 0 e nota_media NULL
GROUP BY o.id_obra, g.id_genero;

-- ==========================================================
-- Q1 [VISAO + GROUP BY] (view, participacao, pessoa, premio)
-- Obras bem avaliadas (nota media >= 8, com ao menos 2 resenhas), com
-- seu diretor e o balanco de premios (indicacoes e vitorias).
-- COUNT(DISTINCT) evita contagem duplicada caso haja mais de um diretor na obra.
-- ==========================================================
SELECT v.titulo,
       pe.nome AS diretor,
       v.nota_media,
       COUNT(DISTINCT pr.id_premio) AS indicacoes,
       COUNT(DISTINCT pr.id_premio) FILTER (WHERE pr.vencedor) AS vitorias
FROM vw_obra_estatisticas v
JOIN participacao pa ON pa.id_obra = v.id_obra AND pa.funcao = 'DIRETOR'
JOIN pessoa pe ON pe.id_pessoa = pa.id_pessoa
LEFT JOIN premio pr ON pr.id_obra = v.id_obra
WHERE v.qtd_resenhas >= 2
  AND v.nota_media >= 8
GROUP BY v.id_obra, v.titulo, v.nota_media, pe.id_pessoa, pe.nome
ORDER BY v.nota_media DESC, v.titulo;

-- RESULTADO ESPERADO (4 linhas):
--  Breaking Bad     | Vince Gilligan     | 9.00 | 3 | 2
--  Parasita         | Bong Joon-ho       | 8.50 | 3 | 3
--  Central do Brasil| Walter Salles      | 8.33 | 3 | 1
--  Cidade de Deus   | Fernando Meirelles | 8.25 | 4 | 0

-- ==========================================================
-- Q2 [VISAO + GROUP BY + HAVING] (view, favoritado, usuario)
-- Generos mais queridos: quantos usuarios distintos favoritaram obras
-- do genero, quantas favoritacoes no total e a nota media das obras
-- favoritadas. Mantem apenas generos com 3 ou mais usuarios distintos.
-- ==========================================================
SELECT v.genero,
       COUNT(DISTINCT u.id_usuario) AS usuarios_distintos,
       COUNT(*) AS total_favoritacoes,
       ROUND(AVG(v.nota_media), 2) AS nota_media_favoritadas
FROM vw_obra_estatisticas v
JOIN favoritado f ON f.id_obra = v.id_obra
JOIN usuario u ON u.id_usuario = f.id_usuario
GROUP BY v.id_genero, v.genero
HAVING COUNT(DISTINCT u.id_usuario) >= 3
ORDER BY usuarios_distintos DESC, v.genero;

-- RESULTADO ESPERADO (2 linhas, valores de media aproximados):
--  Drama | 4 | 8 | ~8.58
--  Crime | 3 | 5 | ~8.55

-- ==========================================================
-- Q3 [SUBCONSULTA nao aplicavel com JOINs] (resenha, usuario, obra)
-- Resenhas "generosas": notas acima da media das notas daquela mesma
-- obra. Cada linha e comparada com um agregado (AVG) do seu proprio grupo.
-- ==========================================================
SELECT u.nome_usuario,
       o.titulo,
       r.nota,
       (SELECT ROUND(AVG(r2.nota), 2) FROM resenha r2 WHERE r2.id_obra = r.id_obra) AS media_da_obra
FROM resenha r
JOIN usuario u ON u.id_usuario = r.id_usuario
JOIN obra o    ON o.id_obra    = r.id_obra
WHERE r.nota > (SELECT AVG(r2.nota) FROM resenha r2 WHERE r2.id_obra = r.id_obra)
ORDER BY o.titulo, r.nota DESC, u.nome_usuario;
 
-- RESULTADO ESPERADO (10 linhas):
--  Breaking Bad          | ana.cinefila | 10 | 9.00
--  Central do Brasil     | carla        | 10 | 8.33
--  Central do Brasil     | ana.cinefila |  9 | 8.33
--  Cidade de Deus        | ana.cinefila | 10 | 8.25
--  Cidade de Deus        | bruno        |  9 | 8.25
--  Interestelar          | ana.cinefila |  8 | 6.67
--  Interestelar          | bruno        |  7 | 6.67
--  O Auto da Compadecida | bruno        |  8 | 7.50
--  Parasita              | bruno        | 10 | 8.50
--  Parasita              | ana.cinefila |  9 | 8.50

-- ==========================================================
-- Q4 [SUBCONSULTA com IN + HAVING + subconsulta escalar] (pessoa, participacao, obra, resenha)
-- Atores e seus respectivos personagens de obras cuja nota media supera 
-- a media geral de todas as resenhas da plataforma.
-- ==========================================================
SELECT DISTINCT pe.nome AS ator,
                pa.personagem,
                o.titulo
FROM pessoa pe
JOIN participacao pa ON pa.id_pessoa = pe.id_pessoa AND pa.funcao = 'ATOR'
JOIN obra o ON o.id_obra = pa.id_obra
WHERE o.id_obra IN (SELECT r.id_obra
                    FROM resenha r
                    GROUP BY r.id_obra
                    HAVING AVG(r.nota) > (SELECT AVG(nota) FROM resenha))
ORDER BY o.titulo, pe.nome;

-- RESULTADO ESPERADO (6 linhas):
--  Alexandre Rodrigues  | Buscapé         | Cidade de Deus
--  Matheus Nachtergaele | Sandro Cenoura  | Cidade de Deus
--  Selton Mello         | Mané Galinha    | Cidade de Deus
--  Fernanda Montenegro  | Dora            | Central do Brasil
--  Bryan Cranston       | Walter White    | Breaking Bad
--  Song Kang-ho         | Ki-taek         | Parasita

-- ==========================================================
-- Q5 [TODOS / NENHUM - dupla negacao] (usuario, premio, favoritado)
-- Cinefilos: Usuarios que favoritaram todas as obras que ja venceram algum Oscar.
-- "Nao existe obra vencedora do Oscar que o usuario nao tenha favoritado"
-- ==========================================================
SELECT u.nome_usuario
FROM usuario u
WHERE NOT EXISTS (
        SELECT 1
        FROM premio p
        WHERE p.nome = 'Oscar'
          AND p.vencedor
          AND NOT EXISTS (
                SELECT 1
                FROM favoritado f
                WHERE f.id_usuario = u.id_usuario
                  AND f.id_obra = p.id_obra))
ORDER BY u.nome_usuario;

-- RESULTADO ESPERADO (2 linhas): bruno, carla

-- ==========================================================
-- Q6 [SUBCONSULTA NOT EXISTS + GROUP BY] (obra, genero, quero_ver, resenha)
-- Obras desejadas pelos usuarios (estao na lista "quero ver") que ninguem
-- resenhou ainda, alem do numero de interessados.
-- ==========================================================
SELECT o.titulo,
       g.nome AS genero,
       COUNT(qv.id_usuario) AS usuarios_interessados
FROM obra o
JOIN genero g ON g.id_genero = o.id_genero
JOIN quero_ver qv ON qv.id_obra = o.id_obra
WHERE NOT EXISTS (
            SELECT 1 
            FROM resenha r 
            WHERE r.id_obra = o.id_obra)
GROUP BY o.id_obra, o.titulo, g.nome
ORDER BY usuarios_interessados DESC, o.titulo;

-- RESULTADO ESPERADO (2 linhas):
--  Filme Sem Resenha | Comédia | 4   (ana, bruno, carla, felipe)
--  Ainda Estou Aqui  | Drama   | 2   (diego, felipe)

-- ==========================================================
-- Q7 [GROUP BY + HAVING] (usuario, resenha, curtida)
-- Autores mais influentes: usuarios com pelo menos 4 curtidas
-- recebidas nas suas resenhas (LEFT JOIN conta resenhas sem curtida).
-- ==========================================================
SELECT u.nome_usuario,
       COUNT(DISTINCT r.id_resenha) AS qtd_resenhas,
       COUNT(c.id_usuario) AS curtidas_recebidas
FROM usuario u
JOIN resenha r ON r.id_usuario = u.id_usuario
LEFT JOIN curtida c ON c.id_resenha = r.id_resenha
GROUP BY u.id_usuario, u.nome_usuario
HAVING COUNT(c.id_usuario) >= 4
ORDER BY curtidas_recebidas DESC, u.nome_usuario;

-- RESULTADO ESPERADO (3 linhas):
--  ana.cinefila | 5 | 10
--  bruno        | 4 |  5
--  carla        | 5 |  4

-- ==========================================================
-- Q8 [GROUP BY] (pessoa, participacao, obra, resenha)
-- Desempenho de cada diretor: obras dirigidas, resenhas recebidas e nota media das resenhas
-- LEFT JOIN em resenha mantem diretores de obras sem resenha.
-- ==========================================================
SELECT pe.nome AS diretor,
       COUNT(DISTINCT o.id_obra) AS obras_dirigidas,
       COUNT(r.id_resenha) AS resenhas_recebidas,
       ROUND(AVG(r.nota), 2) AS nota_media
FROM pessoa pe
JOIN participacao pa ON pa.id_pessoa = pe.id_pessoa AND pa.funcao = 'DIRETOR'
JOIN obra o ON o.id_obra = pa.id_obra
LEFT JOIN resenha r ON r.id_obra = o.id_obra
GROUP BY pe.id_pessoa, pe.nome
ORDER BY nota_media DESC NULLS LAST, pe.nome;

-- RESULTADO ESPERADO (8 linhas):
--  Baran bo Odar      | 1 | 1 | 9.00
--  Giuseppe Tornatore | 1 | 1 | 9.00
--  Vince Gilligan     | 1 | 3 | 9.00
--  Bong Joon-ho       | 1 | 4 | 8.50
--  Walter Salles      | 2 | 3 | 8.33
--  Fernando Meirelles | 1 | 4 | 8.25
--  Guel Arraes        | 2 | 2 | 7.50
--  Christopher Nolan  | 1 | 3 | 6.67

-- ==========================================================
-- Q9 [TODOS / NENHUM - diferenca de conjuntos] (pessoa, participacao, premio)
-- Diretores com obras indicadas a premio, mas nenhuma delas vencedora:
-- (diretores de obras indicadas) EXCEPT (diretores de obras vencedoras).
-- Util para identificar profissionais reconhecidos mas ainda sem vitoria.
-- ==========================================================
SELECT pe.nome AS diretor_indicado_sem_vitoria
FROM pessoa pe
WHERE pe.id_pessoa IN (
        SELECT pa.id_pessoa
        FROM participacao pa
        JOIN premio pr ON pr.id_obra = pa.id_obra
        WHERE pa.funcao = 'DIRETOR'
      EXCEPT
        SELECT pa.id_pessoa
        FROM participacao pa
        JOIN premio pr ON pr.id_obra = pa.id_obra
        WHERE pa.funcao = 'DIRETOR'
          AND pr.vencedor)
ORDER BY pe.nome;
 
-- RESULTADO ESPERADO (2 linhas):
--  Fernando Meirelles  (Cidade de Deus: 4 indicacoes, 0 vitorias)
--  Guel Arraes         (O Auto da Compadecida: 1 indicacao, 0 vitorias)

-- ==========================================================
-- Q10 [VISAO + SUBCONSULTAS] (view, usuario, favoritado, obra, resenha)
-- Recomendacao para o usuario 'ana.cinefila': obras dos generos que ela
-- favoritou, que ela ainda nao resenhou nem favoritou, das melhores
-- notas para as piores (obras sem nota ficam por ultimo).
-- ==========================================================
SELECT v.titulo, v.genero, v.nota_media
FROM vw_obra_estatisticas v
WHERE v.id_genero IN (SELECT o.id_genero
                      FROM favoritado f
                      JOIN obra o ON o.id_obra = f.id_obra
                      WHERE f.id_usuario = (SELECT id_usuario
                                            FROM usuario
                                            WHERE nome_usuario = 'ana.cinefila'))
  AND NOT EXISTS (SELECT 1 FROM resenha r
                  WHERE r.id_obra = v.id_obra
                    AND r.id_usuario = (SELECT id_usuario FROM usuario WHERE nome_usuario = 'ana.cinefila'))
  AND NOT EXISTS (SELECT 1 FROM favoritado f2
                  WHERE f2.id_obra = v.id_obra
                    AND f2.id_usuario = (SELECT id_usuario FROM usuario WHERE nome_usuario = 'ana.cinefila'))
ORDER BY v.nota_media DESC NULLS LAST, v.titulo;

-- RESULTADO ESPERADO (2 linhas):
--  Cinema Paradiso   | Drama | 9.00
--  Ainda Estou Aqui  | Drama | NULL
