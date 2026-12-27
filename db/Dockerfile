# Database server image: MySQL 8.2 initialised with the application's schema and seed user
FROM mysql:8.2.0

ENV MYSQL_ROOT_PASSWORD=root \
    MYSQL_DATABASE=devopsterminal

COPY 01-theusers.sql /docker-entrypoint-initdb.d/01-theusers.sql

EXPOSE 3306
