
# Imagen base del servidor web Nginx
FROM nginx:alpine

# Metadatos de la imagen
LABEL description="Portal AgendaTurnos - Proyecto DevOps Semana 8"
LABEL version="1.0.0"

# Eliminar los archivos predeterminados de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar los archivos de la aplicación web
COPY src/ /usr/share/nginx/html/

# Declarar el puerto interno del servidor web
EXPOSE 80

# Iniciar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]
