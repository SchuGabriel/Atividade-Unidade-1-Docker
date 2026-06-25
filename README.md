# 🏗️ Infraestrutura com Docker Compose (Entrega do Desafio)

## 🚀 Acesso à Aplicação
Após iniciar os containers, o jogo estará disponível na seguinte URL:
👉 **http://localhost** (Porta 80)

## 📐 Decisões de Design e Arquitetura

Para atender aos requisitos de resiliência, persistência e balanceamento de carga, a seguinte arquitetura foi implementada:

* **Serviços Isolados:** Separamos a aplicação em 3 serviços distintos no `docker-compose.yml`: Banco de Dados (`db`), Aplicação Python (`backend`) e Servidor Web/Interface (`frontend`).
* **Redes (Networks):** Todos os containers se comunicam através de uma rede bridge interna exclusiva chamada `game_network`, garantindo isolamento e segurança. O host resolve o nome dos serviços internamente (ex: o backend acessa o banco usando `host=db`).
* **Volumes Persistentes:** O banco de dados Postgres utiliza um volume nomeado (`postgres_data`). Isso garante que o progresso dos jogos, senhas e configurações não sejam perdidos caso o container do banco seja reiniciado ou destruído.
* **Balanceamento de Carga e Proxy Reverso:** O serviço do frontend utiliza o **NGINX**. Ele serve os arquivos estáticos do React (compilados via Node 18 no *multi-stage build*) e atua como proxy reverso para rotas `/api/`. O backend Python foi configurado com `deploy.replicas: 3`. Quando o NGINX repassa uma requisição para o alias `backend:5000`, o DNS interno do Docker faz o balanceamento de carga (Round-Robin) entre as 3 instâncias do Flask.
* **Resiliência:** Todos os serviços possuem a política `restart: always`. Em caso de falha de algum serviço (ou reinício do servidor), o Docker se encarregará de subir os containers automaticamente.

## 🛠️ Como Instalar e Rodar

1. Certifique-se de ter o **Docker** e o **Docker Compose** instalados na máquina.
2. Clone este repositório e acesse a pasta raiz.
3. Execute o comando abaixo para construir as imagens e subir os containers em segundo plano:
   ```bash
   docker-compose up --build -d