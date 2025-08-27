CREATE OR REPLACE PROCEDURE AS_Sandbox.AUDIT.sproc_update_control_table(
   app_instance VARCHAR(200),
   pipeline_type VARCHAR(10),
   pipeline_name VARCHAR(100),
   database_name VARCHAR(100),
   schema_name VARCHAR(100),
   table_name VARCHAR(200),
   object_name VARCHAR(500),
   source_transformation VARCHAR(16777216),
   target_transformation VARCHAR(16777216),
   source_connection VARCHAR(200),
   target_connection VARCHAR(200),
   target_file_system VARCHAR(200),
   target_directory VARCHAR(400),
   target_file_name VARCHAR(200),
   source_credential_type VARCHAR(200),
   source_credential_detail VARCHAR(200),
   target_credential_type VARCHAR(200),
   target_credential_detail VARCHAR(200),
   is_active INT,
   RecordCount INT,
   created_date TIMESTAMP,
   updated_date TIMESTAMP,
   from_date TIMESTAMP,
   to_date TIMESTAMP,
   Processing_Step INT,
   Proc_Name VARCHAR(200))
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS CALLER
AS
$$
DECLARE
   concatenated_string STRING;
   md5_hash STRING;
BEGIN
   concatenated_string :=
       app_instance || pipeline_type || pipeline_name || database_name || schema_name || table_name || object_name ||
       source_transformation || target_transformation || source_connection || target_connection || target_file_system ||
       target_directory || target_file_name || source_credential_type || source_credential_detail ||
       target_credential_type || target_credential_detail || Processing_Step || Proc_Name;
   md5_hash := MD5(concatenated_string);
   INSERT INTO AS_Sandbox.AUDIT.T_EER_CONTROL (
       app_instance, pipeline_type, pipeline_name, database_name, schema_name, table_name, object_name,
       source_transformation, target_transformation, source_connection, target_connection, target_file_system,
       target_directory, target_file_name, source_credential_type, source_credential_detail, target_credential_type,
       target_credential_detail, is_active, RecordCount, created_date, updated_date, from_date, to_date, Processing_Step, md5, Proc_Name
   )
VALUES (
   :app_instance, :pipeline_type, :pipeline_name, :database_name, :schema_name, :table_name, :object_name,
   :source_transformation, :target_transformation, :source_connection, :target_connection, :target_file_system,
   :target_directory, :target_file_name, :source_credential_type, :source_credential_detail, :target_credential_type,
   :target_credential_detail, :is_active, :RecordCount, :created_date, :updated_date, :from_date, :to_date, :Processing_Step, :md5_hash, :Proc_Name
);

   RETURN md5_hash;
END;
$$;