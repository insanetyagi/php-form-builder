FROM php:8.2-apache

# Enable Apache rewrite module
RUN a2enmod rewrite

# Install MySQL extensions required by the project
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Copy project files into Apache web root
COPY php-form-builder/ /var/www/html/

# Create exports folder for CSVs with proper permissions
RUN mkdir -p /var/www/exports \
    && chown -R www-data:www-data /var/www/exports \
    && chmod -R 775 /var/www/exports

# Set proper permissions for project files
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Allow Apache to access directory
RUN printf '<Directory /var/www/html>\n\
AllowOverride All\n\
Require all granted\n\
</Directory>\n' >> /etc/apache2/apache2.conf

# Expose web port
EXPOSE 80