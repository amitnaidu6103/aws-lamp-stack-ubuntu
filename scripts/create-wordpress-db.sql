-- Replace the password before executing. Run locally as an administrative MySQL user.
CREATE DATABASE wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'wordpress_app'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_LONG_RANDOM_SECRET';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wordpress_app'@'localhost';
FLUSH PRIVILEGES;
