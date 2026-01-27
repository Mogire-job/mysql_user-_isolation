-- Migration user for Auth service
CREATE USER 'auth_migrate'@'10.0.1.100'
IDENTIFIED BY '${AUTH_MIGRATE_PASSWORD}'
REQUIRE SSL;

GRANT ALL ON auth_db.* TO 'auth_migrate'@'10.0.1.100';
GRANT CREATE TEMPORARY TABLES ON auth_db.* TO 'auth_migrate'@'10.0.1.100';

-- Disable user when not deploying
ALTER USER 'auth_migrate'@'10.0.1.100' ACCOUNT LOCK;
