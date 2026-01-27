#!/bin/bash
mysql --ssl-mode=REQUIRED -h ${DB_HOST} -u auth_svc -p${AUTH_SVC_PASSWORD} other_db \
  -e "SHOW TABLES;" 2>&1 | grep "Access denied"
