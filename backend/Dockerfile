FROM node:24-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY server.js ./

ENV NODE_ENV=production
ENV PORT=8000

EXPOSE 8000

USER node

CMD ["npm", "start"]
