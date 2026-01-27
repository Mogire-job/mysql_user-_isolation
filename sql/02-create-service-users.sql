-- Auth service
CREATE USER 'auth_svc'@'10.0.1.%'
IDENTIFIED BY '${AUTH_SVC_PASSWORD}'
REQUIRE SSL
WITH MAX_USER_CONNECTIONS 20
PASSWORD EXPIRE INTERVAL 90 DAY
FAILED_LOGIN_ATTEMPTS 5
PASSWORD_LOCK_TIME 1;

GRANT SELECT, INSERT, UPDATE, DELETE ON auth_db.* TO 'auth_svc'@'10.0.1.%';
GRANT EXECUTE ON PROCEDURE auth_db.sp_login_audit TO 'auth_svc'@'10.0.1.%';

-- User service
CREATE USER 'user_svc'@'10.0.2.%'
IDENTIFIED BY '${USER_SVC_PASSWORD}'
REQUIRE SSL
WITH MAX_USER_CONNECTIONS 15;

GRANT SELECT, INSERT, UPDATE, DELETE ON user_db.users TO 'user_svc'@'10.0.2.%';
GRANT SELECT, INSERT, UPDATE ON user_db.user_preferences TO 'user_svc'@'10.0.2.%';
GRANT SELECT ON user_db.countries TO 'user_svc'@'10.0.2.%';
GRANT SELECT ON user_db.cities TO 'user_svc'@'10.0.2.%';

-- Payment service
CREATE USER 'payment_svc'@'10.0.3.%'
IDENTIFIED BY '${PAYMENT_SVC_PASSWORD}'
REQUIRE SSL
WITH MAX_USER_CONNECTIONS 10
MAX_QUERIES_PER_HOUR 1000;

GRANT SELECT, INSERT ON payment_db.transactions TO 'payment_svc'@'10.0.3.%';
GRANT UPDATE(status, updated_at) ON payment_db.transactions TO 'payment_svc'@'10.0.3.%';
GRANT SELECT ON payment_db.payment_methods TO 'payment_svc'@'10.0.3.%';

REVOKE GRANT OPTION ON *.* FROM 'payment_svc'@'10.0.3.%';
