FROM liquibase/liquibase:5.0.2

# Install database drivers via Liquibase Package Manager (LPM).
# Driver selection is automatic based on JDBC connection URL prefix:
#   jdbc:sqlserver://  -> mssql
#   jdbc:postgresql:// -> postgresql
#   jdbc:mysql://      -> mysql
RUN lpm add mssql --global
RUN lpm add postgresql --global
RUN lpm add mysql --global
