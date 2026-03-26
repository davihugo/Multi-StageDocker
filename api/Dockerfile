# Backend simples — sem multi-stage, pois já é Node em produção
# (contraste didático com o Dockerfile do frontend)
FROM node:20-alpine

WORKDIR /app

COPY package.json ./
RUN npm install --omit=dev

COPY server.js ./

# Porta interna do Express
EXPOSE 3000

CMD ["node", "server.js"]
