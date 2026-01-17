FROM php:8.2-apache

# Enable useful Apache modules
RUN a2enmod rewrite expires headers

# Copy site into Apache document root
COPY . /var/www/html/

# Expose default HTTP port
EXPOSE 80

# Apache (httpd) runs as PID 1 in the base image
CMD ["apache2-foreground"]
