-- Enable logging
SET GLOBAL log_output = 'TABLE';
SET GLOBAL general_log = 1;

-- Create view to monitor user connections
CREATE VIEW user_connection_monitor AS
SELECT user, host, db, command, time, state
        FROM information_schema.processlist
        WHERE user NOT IN ('rdsadmin', 'mysql.sys');
