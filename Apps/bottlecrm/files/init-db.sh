psql -v ON_ERROR_STOP=1 -v password="$DB_PASSWORD" --username postgres --dbname crm_db <<'SQL'
CREATE ROLE crm_user WITH LOGIN NOSUPERUSER NOBYPASSRLS PASSWORD :'password';
GRANT ALL PRIVILEGES ON DATABASE crm_db TO crm_user;
GRANT ALL ON SCHEMA public TO crm_user;
SQL
