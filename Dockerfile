############################
# Stage 1 — Build
############################
FROM node:20-alpine AS build

WORKDIR /app

# Copiar solo manifest primero para cache de dependencias
COPY package.json ./

# Copiar lockfile si existe (no falla si no está)
COPY yarn.lock* ./

# Instalar dependencias
RUN yarn install --frozen-lockfile || yarn install

# Copiar resto del código
COPY . .

# Build de la app
RUN yarn build


############################
# Stage 2 — Runtime (Nginx)
############################
FROM nginx:stable-alpine

# Instalar herramientas mínimas útiles para debug operativo
RUN apk add --no-cache \
    bash \
    curl \
    nano

# Copiar build
COPY --from=build /app/dist /usr/share/nginx/html

# Copiar archivo de versión si existe
COPY configVersion* /usr/share/nginx/html/

# Config nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf


# Convertir entrypoint.sh a formato LF y copiarlo
RUN apk add --no-cache dos2unix
COPY entrypoint.sh /entrypoint.sh.win
RUN dos2unix /entrypoint.sh.win && mv /entrypoint.sh.win /entrypoint.sh && chmod +x /entrypoint.sh

# Puerto
EXPOSE 80

# Control total del startup
ENTRYPOINT ["/entrypoint.sh"]