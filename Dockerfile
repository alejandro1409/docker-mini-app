# Imagen base oficial de Docker Hub
FROM nginx:alpine

LABEL maintainer="Ezequiel Alejandro Romero <you@example.com>"

# Copiar el sitio estático al directorio que Nginx sirve por defecto
COPY ./public /usr/share/nginx/html

EXPOSE 80
