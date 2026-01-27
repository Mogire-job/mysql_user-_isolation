-- Read-only user
CREATE USER 'auth_ro'@'10.0.100.%'
IDENTIFIED BY '${AUTH_RO_PASSWORD}'
REQUIRE SSL;

GRANT SELECT ON auth_db.* TO 'auth_ro'@'10.0.100.%';

-- Audit user
CREATE USER 'auditor'@'10.0.200.%'
IDENTIFIED BY '${AUDITOR_PASSWORD}'
REQUIRE SSL;

GRANT SELECT ON mysql.* TO 'auditor'@'10.0.200.%';
GRANT SELECT ON performance_schema.* TO 'auditor'@'10.0.200.%';
