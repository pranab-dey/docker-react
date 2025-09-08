FROM node:alpine AS builder

WORKDIR /app

COPY package.json .

RUN npm install

COPY . . 

RUN npm run build


FROM nginx:stable-alpine

COPY --from=builder /usr/web/dist /usr/share/nginx/html










