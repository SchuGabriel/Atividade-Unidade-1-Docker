# Estágio 1: Compilar o React com Node 18
FROM node:18-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# Aponta o caminho das chamadas do React para o nosso Proxy do NGINX
ENV REACT_APP_BACKEND_URL=/api

RUN npm run build

# Estágio 2: Colocar o resultado leve dentro do NGINX
FROM nginx:1.25-alpine
COPY --from=builder /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]