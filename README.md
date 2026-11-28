## Passos para iniciar

Tenha docker e docker-compose instalados, além do arquivo .env junto na pasta em que o compose se encontra. 
Suba o container usando:

"""
docker compose up -d
"""

Assim que o postgres estiver ativo, rode os comandos abaixo para executar o app

"""
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python app/main.py
"""