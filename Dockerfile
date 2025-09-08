FROM node:18-alpine

WORKDIR /app

# Copier uniquement le manifest d'abord pour bénéficier du cache Docker
COPY package.json ./

# Installer les dépendances (aucune ici mais robuste si on en ajoute plus tard)
RUN npm ci --omit=dev || npm install --omit=dev

# Copier le code applicatif
COPY server.js ./

EXPOSE 3003

CMD ["npm", "start"]


