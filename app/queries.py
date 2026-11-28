"""
Consultas da Parte II (Q1..Q10).

Cada consulta é um dict com:
  descricao : texto exibido no menu
  sql       : SQL com placeholders nomeados %(nome)s (quando há parâmetros)
  params    : lista de parêmetros onde cada um é uma tupla (nome, texto_do_prompt, tipo, valor_padrao)
"""

QUERIES = {
    "Q1": {
        "descricao": "Obras bem avaliadas, com diretor e balanço de prêmios",
        "sql": """
            SELECT v.titulo,
                   pe.nome AS diretor,
                   v.nota_media,
                   COUNT(DISTINCT pr.id_premio) AS indicacoes,
                   COUNT(DISTINCT pr.id_premio) FILTER (WHERE pr.vencedor) AS vitorias
            FROM vw_obra_estatisticas v
            JOIN participacao pa ON pa.id_obra = v.id_obra AND pa.funcao = 'DIRETOR'
            JOIN pessoa pe ON pe.id_pessoa = pa.id_pessoa
            LEFT JOIN premio pr ON pr.id_obra = v.id_obra
            WHERE v.qtd_resenhas >= %(min_resenhas)s
              AND v.nota_media >= %(nota_min)s
            GROUP BY v.id_obra, v.titulo, v.nota_media, pe.id_pessoa, pe.nome
            ORDER BY v.nota_media DESC, v.titulo
        """,
        "params": [
            ("min_resenhas", "Mínimo de resenhas", int, 2),
            ("nota_min", "Nota média mínima", float, 8),
        ],
    },
    "Q2": {
        "descricao": "Gêneros mais queridos (favoritações)",
        "sql": """
            SELECT v.genero,
                   COUNT(DISTINCT u.id_usuario) AS usuarios_distintos,
                   COUNT(*) AS total_favoritacoes,
                   ROUND(AVG(v.nota_media), 2) AS nota_media_favoritadas
            FROM vw_obra_estatisticas v
            JOIN favoritado f ON f.id_obra = v.id_obra
            JOIN usuario u ON u.id_usuario = f.id_usuario
            GROUP BY v.id_genero, v.genero
            HAVING COUNT(DISTINCT u.id_usuario) >= %(min_usuarios)s
            ORDER BY usuarios_distintos DESC, v.genero
        """,
        "params": [
            ("min_usuarios", "Mínimo de usuários distintos", int, 3),
        ],
    },
    "Q3": {
        "descricao": "Resenhas com nota acima da média da própria obra",
        "sql": """
            SELECT u.nome_usuario,
                   o.titulo,
                   r.nota,
                   (SELECT ROUND(AVG(r2.nota), 2)
                    FROM resenha r2
                    WHERE r2.id_obra = r.id_obra) AS media_da_obra
            FROM resenha r
            JOIN usuario u ON u.id_usuario = r.id_usuario
            JOIN obra o    ON o.id_obra    = r.id_obra
            WHERE r.nota > (SELECT AVG(r2.nota) FROM resenha r2 WHERE r2.id_obra = r.id_obra)
            ORDER BY o.titulo, r.nota DESC, u.nome_usuario
        """,
        "params": [],
    },
    "Q4": {
        "descricao": "Atores de obras com nota média acima da média geral",
        "sql": """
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
            ORDER BY o.titulo, pe.nome
        """,
        "params": [],
    },
    "Q5": {
        "descricao": "Usuários que favoritaram todas as obras vencedoras de um prêmio",
        "sql": """
            SELECT u.nome_usuario
            FROM usuario u
            WHERE NOT EXISTS (
                    SELECT 1
                    FROM premio p
                    WHERE p.nome = %(premio)s
                      AND p.vencedor
                      AND NOT EXISTS (
                            SELECT 1
                            FROM favoritado f
                            WHERE f.id_usuario = u.id_usuario
                              AND f.id_obra = p.id_obra))
            ORDER BY u.nome_usuario
        """,
        "params": [
            ("premio", "Nome do prêmio", str, "Oscar"),
        ],
    },
    "Q6": {
        "descricao": "Obras desejadas que ninguém resenhou ainda",
        "sql": """
            SELECT o.titulo,
                   g.nome AS genero,
                   COUNT(qv.id_usuario) AS usuarios_interessados
            FROM obra o
            JOIN genero g ON g.id_genero = o.id_genero
            JOIN quero_ver qv ON qv.id_obra = o.id_obra
            WHERE NOT EXISTS (SELECT 1 FROM resenha r WHERE r.id_obra = o.id_obra)
            GROUP BY o.id_obra, o.titulo, g.nome
            ORDER BY usuarios_interessados DESC, o.titulo
        """,
        "params": [],
    },
    "Q7": {
        "descricao": "Autores mais influentes (curtidas recebidas)",
        "sql": """
            SELECT u.nome_usuario,
                   COUNT(DISTINCT r.id_resenha) AS qtd_resenhas,
                   COUNT(c.id_usuario) AS curtidas_recebidas
            FROM usuario u
            JOIN resenha r ON r.id_usuario = u.id_usuario
            LEFT JOIN curtida c ON c.id_resenha = r.id_resenha
            GROUP BY u.id_usuario, u.nome_usuario
            HAVING COUNT(c.id_usuario) >= %(min_curtidas)s
            ORDER BY curtidas_recebidas DESC, u.nome_usuario
        """,
        "params": [
            ("min_curtidas", "Mínimo de curtidas recebidas", int, 4),
        ],
    },
    "Q8": {
        "descricao": "Desempenho de cada diretor",
        "sql": """
            SELECT pe.nome AS diretor,
                   COUNT(DISTINCT o.id_obra) AS obras_dirigidas,
                   COUNT(r.id_resenha) AS resenhas_recebidas,
                   ROUND(AVG(r.nota), 2) AS nota_media
            FROM pessoa pe
            JOIN participacao pa ON pa.id_pessoa = pe.id_pessoa AND pa.funcao = 'DIRETOR'
            JOIN obra o ON o.id_obra = pa.id_obra
            LEFT JOIN resenha r ON r.id_obra = o.id_obra
            GROUP BY pe.id_pessoa, pe.nome
            ORDER BY nota_media DESC NULLS LAST, pe.nome
        """,
        "params": [],
    },
    "Q9": {
        "descricao": "Diretores indicados a prêmios, mas sem nenhuma vitória",
        "sql": """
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
            ORDER BY pe.nome
        """,
        "params": [],
    },
    "Q10": {
        "descricao": "Recomendações de obras para um usuário",
        "sql": """
            SELECT v.titulo, v.genero, v.nota_media
            FROM vw_obra_estatisticas v
            WHERE v.id_genero IN (SELECT o.id_genero
                                  FROM favoritado f
                                  JOIN obra o ON o.id_obra = f.id_obra
                                  WHERE f.id_usuario = (SELECT id_usuario
                                                        FROM usuario
                                                        WHERE nome_usuario = %(usuario)s))
              AND NOT EXISTS (SELECT 1 FROM resenha r
                              WHERE r.id_obra = v.id_obra
                                AND r.id_usuario = (SELECT id_usuario
                                                    FROM usuario
                                                    WHERE nome_usuario = %(usuario)s))
              AND NOT EXISTS (SELECT 1 FROM favoritado f2
                              WHERE f2.id_obra = v.id_obra
                                AND f2.id_usuario = (SELECT id_usuario
                                                     FROM usuario
                                                     WHERE nome_usuario = %(usuario)s))
            ORDER BY v.nota_media DESC NULLS LAST, v.titulo
        """,
        "params": [
            ("usuario", "Nome de usuário", str, "ana.cinefila"),
        ],
    },
}