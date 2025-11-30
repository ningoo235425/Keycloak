# Keycloak + SQL Server (Docker)

Repo này chứa cấu hình để chạy Keycloak 24.0 với Microsoft SQL Server làm database.

## Cách dùng

1. Chạy file `keycloak_db_full.sql` trong SSMS để tạo:
   - Database: KeycloakDB
   - Login/User: keycloak_user / StrongPass!123

2. Build image Docker:

```bash
docker build -t my-keycloak-mssql .
3. Chạy Keycloak:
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


