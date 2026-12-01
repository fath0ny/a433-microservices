# Tahap 1: kompilasi source Vue menjadi file statis
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
ARG VUE_APP_BACKEND=/api
ENV VUE_APP_BACKEND=${VUE_APP_BACKEND}
RUN npm run build

# Tahap 2: sajikan hasil build dengan nginx, bukan dev server
FROM nginx:1.27-alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80