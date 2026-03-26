# ─────────────────────────────────────────────────────────────────
# ESTÁGIO 1 — builder
# Usa Node 20 para instalar dependências e compilar o projeto Vite.
# Esta imagem NÃO vai para produção; só serve para gerar /app/dist.
# ─────────────────────────────────────────────────────────────────
FROM node:20 AS builder

WORKDIR /app

# Copia apenas os arquivos de dependências primeiro (melhor cache):
COPY package.json package-lock.json* ./

RUN npm install

# Agora copia o restante do código-fonte
COPY . .

# Gera os arquivos estáticos otimizados em /app/dist
RUN npm run build

# ─────────────────────────────────────────────────────────────────
# ESTÁGIO 2 — production
# Usa nginx:alpine (~25 MB). Copia apenas o /dist do estágio anterior.
# Node, npm e código-fonte NÃO existem nesta imagem final.
# ─────────────────────────────────────────────────────────────────
FROM nginx:alpine AS production

# Substitui a configuração padrão do nginx pela minha (SPA-friendly)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia os arquivos gerados pelo Vite direto do estágio builder
COPY --from=builder /app/dist /usr/share/nginx/html

# nginx escuta na porta 80 por padrão
EXPOSE 80

# Inicia o nginx em foreground (necessário para o container não encerrar)
CMD ["nginx", "-g", "daemon off;"]