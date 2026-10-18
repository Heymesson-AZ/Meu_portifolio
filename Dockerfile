# ==========================================
# Estágio 1: Base e Desenvolvimento (Dev)
# ==========================================
FROM node:24-alpine AS dev

WORKDIR /app

# Copia apenas os arquivos de dependências primeiro (aproveita o cache do Docker)
COPY package*.json ./

# Instala as dependências de forma limpa e padronizada
RUN npm ci

# Copia o restante dos arquivos do projeto
COPY . .

EXPOSE 5173

# Comando padrão para rodar em modo de desenvolvimento
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

# ==========================================
# Estágio 2: Build da Aplicação
# ==========================================
FROM dev AS build

RUN npm run build

# ==========================================
# Estágio 3: Produção com Nginx (Leve e Rápido)
# ==========================================
FROM nginx:alpine AS prod

# Copia a configuração customizada do Nginx (suporte a React Router)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia os arquivos gerados no build para a pasta pública do Nginx
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

