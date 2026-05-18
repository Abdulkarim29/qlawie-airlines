FROM php:8.2-apache

# Install PHP extensions for MySQL
RUN docker-php-ext-install pdo pdo_mysql mysqli

# Install Node.js for Tailwind CSS builds
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs

WORKDIR /var/www/html

# Install npm dependencies and build Tailwind CSS
COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# Clean up Node after build
RUN rm -rf node_modules

EXPOSE 80