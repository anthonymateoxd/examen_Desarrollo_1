# Usa imagen base oficial de Ubuntu
FROM nginx:alpine

# Crea los directorios para los sitios
RUN mkdir -p /var/www/html/app

# Copia TODO el contenido de la carpeta 003 al contenedor
COPY app/ /var/www/html/app/

# Copia la configuración personalizada de Nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Expón los puertos que se usarán
EXPOSE 80

# Comando para iniciar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]
