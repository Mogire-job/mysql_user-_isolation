-- Enable password validation plugin (if RDS supports)
INSTALL PLUGIN validate_password SONAME 'validate_password.so';
SET GLOBAL validate_password.policy = STRONG;

-- Explanation:
-- Enables a plugin that enforces strong passwords (letters, numbers, symbols)
