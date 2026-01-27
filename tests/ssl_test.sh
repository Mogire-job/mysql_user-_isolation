#!/bin/bash
mysql --ssl-mode=REQUIRED -h ${DB_HOST} -u auth_svc -p${AUTH_SVC_PASSWORD} auth_db \
  -e "SELECT * FROM users LIMIT 1;"
