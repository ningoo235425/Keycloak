@echo off
REM Build image Keycloak + MSSQL driver
docker build -t my-keycloak-mssql .

REM Chạy container Keycloak dùng MSSQL
docker run -d --name keycloak-mssql ^
  -p 8180:8080 ^
  -e KEYCLOAK_ADMIN=admin ^
  -e KEYCLOAK_ADMIN_PASSWORD=admin ^
  -e KC_DB=mssql ^
  -e KC_DB_USERNAME=keycloak_user ^
  -e KC_DB_PASSWORD=StrongPass!123 ^
  -e KC_DB_URL="jdbc:sqlserver://host.docker.internal:1433;databaseName=KeycloakDB;encrypt=false;trustServerCertificate=true" ^
  -e KC_TRANSACTION_XA_ENABLED=false ^
  my-keycloak-mssql start-dev
