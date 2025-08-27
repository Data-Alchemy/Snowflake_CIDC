-- Add any object creation, deletion, cleanup steps here first.
SELECT CURRENT_VERSION() AS SNOWFLAKE_VERSION,
       CURRENT_USER() AS USER,
       CURRENT_DATABASE() AS DATABASE,
       CURRENT_ROLE() AS ROLE,
       CURRENT_SCHEMA() AS SCHEMA;

 
