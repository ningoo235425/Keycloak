FROM quay.io/keycloak/keycloak:24.0

ADD --chown=keycloak:keycloak --chmod=644 \
  https://repo1.maven.org/maven2/com/microsoft/sqlserver/mssql-jdbc/12.4.2.jre11/mssql-jdbc-12.4.2.jre11.jar \
  /opt/keycloak/providers/mssql-jdbc.jar

RUN /opt/keycloak/bin/kc.sh build
