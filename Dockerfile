# 1. Fase de Construção (Build Stage)
FROM node:20-alpine AS build

WORKDIR /app
COPY package*.json ./

# Instalação das dependências
RUN npm install

COPY . .

# Comando para construir a aplicação NestJS (se você usar TypeScript e precisar de uma saída em JavaScript)
# RUN npm run build

# 2. Fase de Produção (Production Stage)
FROM node:20-alpine AS production

# Define o diretório de trabalho
WORKDIR /app

# Copia apenas o que é necessário da fase de construção
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/package.json ./package.json

# Se você usou a fase de construção:
# COPY --from=build /app/dist ./dist

# Se você não usou a fase de construção (modo de desenvolvimento/transpilação em tempo real):
COPY . .

# Expõe a porta que o NestJS estará ouvindo (geralmente 3000)
EXPOSE 3000

# Comando para iniciar a aplicação
CMD ["npm", "run", "start:dev"]