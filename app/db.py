import os
import psycopg
from dotenv import load_dotenv

# Abre a conexão com o banco usando variáveis de ambiente em '.env'
def conecta_banco():
    load_dotenv()
    return psycopg.connect(connect_timeout=5)

 # Executa uma consulta e devolve (colunas, linhas)
def executa_consulta(conn, sql, params):
    try:
        with conn.cursor() as cur:
            # Executa a consulta 'sql' com os 'params' passados (params pode ser 'None' caso eles não sejam passados)
            cur.execute(sql, params)
            colunas = [c.name for c in cur.description]
            linhas = cur.fetchall()
        return colunas, linhas
    except psycopg.Error:
        # Evita deixar a transação em estado abortado após um erro.
        conn.rollback()
        raise