FROM node:lts-alpine AS builder

WORKDIR /app

COPY package*.json .
RUN npm install

COPY . .
RUN npm run build

###############################################################
FROM node:lts-alpine

WORKDIR /app

COPY package*.json .
RUN npm install --only=production

COPY --from=builder /app/dist ./dist

CMD ["node", "dist/main"]