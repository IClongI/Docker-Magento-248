CREATE USER 'm2demo'@'%' IDENTIFIED BY 'magento';
GRANT ALL ON m2demo_db.* TO 'm2demo'@'%';

CREATE DATABASE m2demo_db;
