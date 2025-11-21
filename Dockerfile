FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production || npm ci

COPY backend ./backend
COPY fronted ./fronted

ENV NODE_ENV=production
EXPOSE 3000

CMD ["node", "backend/server.js"]
