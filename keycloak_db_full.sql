-- Tạo database cho Keycloak
CREATE DATABASE KeycloakDB;
GO

-- Tạo login dùng cho Keycloak
CREATE LOGIN keycloak_user 
WITH PASSWORD = 'StrongPass!123';
GO

USE KeycloakDB;
GO

-- Tạo user trong database
CREATE USER keycloak_user FOR LOGIN keycloak_user;
GO

-- Cấp quyền đầy đủ
ALTER ROLE db_owner ADD MEMBER keycloak_user;
GO
