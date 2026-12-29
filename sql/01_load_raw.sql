-- 01_load_raw.sql
-- Creates two raw tables and loads the HHS breach report CSV files unchanged.
-- Every column is text so nothing is rejected or altered while loading.
-- Run once from the project folder:  psql -d breach_risk -f sql/01_load_raw.sql
-- (\copy is a psql command, so this file does not run in DBeaver.)

BEGIN;

CREATE TABLE raw_current (
    entity_name          text,
    state                text,
    entity_type          text,
    individuals_affected text,
    submission_date      text,
    breach_type          text,
    breach_location      text,
    business_associate   text,
    web_description      text
);

CREATE TABLE raw_archive (LIKE raw_current);

\copy raw_current FROM 'data/raw/breaches_current.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy raw_archive FROM 'data/raw/breaches_archive.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

COMMIT;
