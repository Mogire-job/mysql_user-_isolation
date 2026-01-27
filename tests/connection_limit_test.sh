#!/bin/bash
for i in {1..25}; do
  mysql --ssl-mode=REQUIRED -h ${DB_HOST} -u auth_svc -p${AUTH_SVC_PASSWORD} -e "SELECT 1;" &
done
