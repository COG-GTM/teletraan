-- This script upgrade DB schema from version 23 to version 24
CREATE INDEX deploy_env_start_date_idx ON deploys (env_id, start_date);

-- make sure to update the schema version to 24
UPDATE schema_versions SET version=24;
