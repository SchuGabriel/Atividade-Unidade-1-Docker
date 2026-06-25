FROM python:3.12-slim

WORKDIR /app

# Instala dependências do sistema necessárias para o banco de dados
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copia as dependências do projeto e instala
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia todo o resto do código do Python para dentro do container
COPY . .

EXPOSE 5000

ENV FLASK_APP=run.py

# Comando para iniciar o servidor Flask escutando conexões externas
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]