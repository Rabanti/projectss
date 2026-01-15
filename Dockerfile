# Etape 1 : récuperer l'image php-fpm
FROM php:8.2-fpm as php-fpm  


# Definir le repertoire de travail (commande linux)
# mkdir -r /var/www/html && cd (ce qu'il fait)
WORKDIR /var/www/html


# Me permet de copier le fichier et de le coller dans html qui est le container
COPY index.php .  

# Etape 2 : nginx avec le tag
FROM nginx:1.29-perl

# copier la configuration Nginx 
COPY ./config/default.conf /etc/nginx/conf.d/default.conf

COPY --from=php-fpm /var/www/html /var/www/html 

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]