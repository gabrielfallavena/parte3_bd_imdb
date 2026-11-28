import psycopg
from db import conecta_banco, executa_consulta
from queries import QUERIES
from tabulate import tabulate

# Lê o valor padrão de cada tupla em queries.py e monta o dicionário {nome: padrao} que o execute precisa
def valores_padrao(chave):
    params = {nome: padrao for nome, _, _, padrao in QUERIES[chave]["params"]}
    return params

# Executa uma consulta e mostra o resultado, tratando erros do banco
def roda_consulta(conn, chave, params=None):

    # Busca a consulta em queries.py e printa o cabeçalho
    q = QUERIES[chave]
    print(f"\n=== {chave}: {q['descricao']} ===")

    if params:
        print(f"Parâmetros: {params}")
    try:
        # Executa a consulta e printa o resultado usando a função 'tabulate'
        colunas, linhas = executa_consulta(conn, q["sql"], params)
        print(tabulate(linhas, headers=colunas, tablefmt="psql", missingval="NULL"))
    except psycopg.Error as e:
        print(f"Erro ao executar a consulta: {e}")

# Pede o parametro da consulta (Enter = valor padrão) e devolve um dicionário {nome: valor}
def ler_parametros(specs):
    valores = {}

    # Para cada tupla de parametros (nome, prompt, tipo, padrao), pede um valor específico ou o padrão
    print("Informe os parâmetros (Enter usa o valor padrao entre colchetes):")
    for nome, prompt, tipo, padrao in specs:
        while True:
            entrada = input(f"  {prompt} [{padrao}]: ").strip()
            if entrada == "":
                valores[nome] = padrao
                break
            try:
                valores[nome] = tipo(entrada)
                break
            except ValueError:
                print(f"  Valor inválido (esperado: {tipo.__name__}). Tente de novo.")
    return valores

# Função para printar o menu, com todas opções de rodar consultas especificas, rodar todas consultas ou sair
def mostrar_menu(chaves):
    print("\n=== CONSULTAS ===")
    for i, chave in enumerate(chaves, start=1):
        q = QUERIES[chave]
        marca = "  (pede parâmetros)" if q["params"] else ""
        print(f"{i:>2}) {chave} - {q['descricao']}{marca}")
    print(" T) Executar todas (valores originais)")
    print(" 0) Sair")

# Lógica do programa
def main():
    try:
        conn = conecta_banco()
    except psycopg.Error as e:
        print(f"Não foi possível conectar ao banco: {e}")
        return
    print("Conectado ao banco com sucesso.")

    # Obtém as opções de consultas disponíveis em queries.py
    chaves = list(QUERIES)
    try:
        while True:
            mostrar_menu(chaves)
            opcao = input("Opção: ").strip().lower()

            if opcao == "0":
                break
            elif opcao == "t":
                for chave in chaves:
                    roda_consulta(conn, chave, valores_padrao(chave))
            elif opcao.isdigit() and 1 <= int(opcao) <= len(chaves):
                chave = chaves[int(opcao) - 1]
                specs = QUERIES[chave]["params"]
                params = ler_parametros(specs) if specs else None
                roda_consulta(conn, chave, params)
            else:
                print("Opção inválida.")
    except (KeyboardInterrupt, EOFError):
        print()
    finally:
        conn.close()
        print("Conexão encerrada.")


if __name__ == "__main__":
    main()