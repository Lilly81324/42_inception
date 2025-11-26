ALTER USER 'root'@'localhost' IDENTIFIED BY '!09_super_SECRET_root_PASSWORD_09!';
DELETE FROM mysql.user WHERE User = '';
DELETE FROM mysql.user WHERE User='root' AND Host NOT in ('localhost', '127.0.0.1', '::1');
DROP DATABASE IF EXISTS test;
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS inceptionDB;
CREATE USER IF NOT EXISTS user IDENTIFIED BY 'default_user_password';
GRANT ALL PRIVILEGES ON inceptionDB.* TO 'user';
