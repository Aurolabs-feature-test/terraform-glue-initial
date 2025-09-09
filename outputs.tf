# Catalog Database Outputs
output "glue_catalog_database_id" {
  description = "Catalog ID and name of the database"
  value       = try(aws_glue_catalog_database.this[0].id, null)
}

output "glue_catalog_database_name" {
  description = "Name of the catalog database"
  value       = try(aws_glue_catalog_database.this[0].name, null)
}

output "glue_catalog_database_arn" {
  description = "ARN of the Glue Catalog Database"
  value       = try(aws_glue_catalog_database.this[0].arn, null)
}

# Catalog Table Outputs
output "glue_catalog_table_id" {
  description = "Catalog ID, Database name and of the table"
  value       = try(aws_glue_catalog_table.this[0].id, null)
}

output "glue_catalog_table_name" {
  description = "Name of the table"
  value       = try(aws_glue_catalog_table.this[0].name, null)
}

output "glue_catalog_table_arn" {
  description = "ARN of the Glue Catalog Table"
  value       = try(aws_glue_catalog_table.this[0].arn, null)
}

# Job Outputs
output "glue_job_id" {
  description = "Job name"
  value       = try(aws_glue_job.this[0].id, null)
}

output "glue_job_name" {
  description = "The name of the job"
  value       = try(aws_glue_job.this[0].name, null)
}

output "glue_job_arn" {
  description = "Amazon Resource Name (ARN) of Glue Job"
  value       = try(aws_glue_job.this[0].arn, null)
}

# Trigger Outputs
output "glue_trigger_id" {
  description = "Trigger name"
  value       = try(aws_glue_trigger.this[0].id, null)
}

output "glue_trigger_name" {
  description = "The name of the trigger"
  value       = try(aws_glue_trigger.this[0].name, null)
}

output "glue_trigger_arn" {
  description = "Amazon Resource Name (ARN) of Glue Trigger"
  value       = try(aws_glue_trigger.this[0].arn, null)
}

output "glue_trigger_state" {
  description = "The current state of the trigger"
  value       = try(aws_glue_trigger.this[0].state, null)
}

# Crawler Outputs
output "glue_crawler_id" {
  description = "Crawler name"
  value       = try(aws_glue_crawler.this[0].id, null)
}

output "glue_crawler_name" {
  description = "The name of the crawler"
  value       = try(aws_glue_crawler.this[0].name, null)
}

output "glue_crawler_arn" {
  description = "The ARN of the crawler"
  value       = try(aws_glue_crawler.this[0].arn, null)
}

# Connection Outputs
output "glue_connection_id" {
  description = "Catalog ID and name of the connection"
  value       = try(aws_glue_connection.this[0].id, null)
}

output "glue_connection_name" {
  description = "The name of the connection"
  value       = try(aws_glue_connection.this[0].name, null)
}

output "glue_connection_arn" {
  description = "The ARN of the Glue Connection"
  value       = try(aws_glue_connection.this[0].arn, null)
}

# Security Configuration Outputs
output "glue_security_configuration_id" {
  description = "Glue security configuration name"
  value       = try(aws_glue_security_configuration.this[0].id, null)
}

output "glue_security_configuration_name" {
  description = "The name of the security configuration"
  value       = try(aws_glue_security_configuration.this[0].name, null)
}

# Dev Endpoint Outputs
output "glue_dev_endpoint_name" {
  description = "The name of the endpoint"
  value       = try(aws_glue_dev_endpoint.this[0].name, null)
}

output "glue_dev_endpoint_arn" {
  description = "The ARN of the endpoint"
  value       = try(aws_glue_dev_endpoint.this[0].arn, null)
}

output "glue_dev_endpoint_private_address" {
  description = "A private IP address to access the endpoint within a VPC"
  value       = try(aws_glue_dev_endpoint.this[0].private_address, null)
}

output "glue_dev_endpoint_public_address" {
  description = "The public IP address used by this endpoint"
  value       = try(aws_glue_dev_endpoint.this[0].public_address, null)
}

output "glue_dev_endpoint_yarn_endpoint_address" {
  description = "The YARN endpoint address used by this endpoint"
  value       = try(aws_glue_dev_endpoint.this[0].yarn_endpoint_address, null)
}

output "glue_dev_endpoint_zeppelin_remote_spark_interpreter_port" {
  description = "The Apache Zeppelin port for the remote Apache Spark interpreter"
  value       = try(aws_glue_dev_endpoint.this[0].zeppelin_remote_spark_interpreter_port, null)
}

# ML Transform Outputs
output "glue_ml_transform_id" {
  description = "The name of the ML Transform"
  value       = try(aws_glue_ml_transform.this[0].id, null)
}

output "glue_ml_transform_name" {
  description = "The name of the ML Transform"
  value       = try(aws_glue_ml_transform.this[0].name, null)
}

output "glue_ml_transform_arn" {
  description = "Amazon Resource Name (ARN) of Glue ML Transform"
  value       = try(aws_glue_ml_transform.this[0].arn, null)
}

output "glue_ml_transform_label_count" {
  description = "The number of labels available for this transform"
  value       = try(aws_glue_ml_transform.this[0].label_count, null)
}

output "glue_ml_transform_schema" {
  description = "The object that defines the schema of the ML Transform"
  value       = try(aws_glue_ml_transform.this[0].schema, null)
}

# Workflow Outputs
output "glue_workflow_id" {
  description = "Workflow name"
  value       = try(aws_glue_workflow.this[0].id, null)
}

output "glue_workflow_name" {
  description = "The name of the workflow"
  value       = try(aws_glue_workflow.this[0].name, null)
}

output "glue_workflow_arn" {
  description = "Amazon Resource Name (ARN) of Glue Workflow"
  value       = try(aws_glue_workflow.this[0].arn, null)
}

# Registry Outputs
output "glue_registry_id" {
  description = "Amazon Resource Name (ARN) of the registry"
  value       = try(aws_glue_registry.this[0].id, null)
}

output "glue_registry_arn" {
  description = "Amazon Resource Name (ARN) of the registry"
  value       = try(aws_glue_registry.this[0].arn, null)
}

output "glue_registry_name" {
  description = "The name of the registry"
  value       = try(aws_glue_registry.this[0].registry_name, null)
}

# Schema Outputs
output "glue_schema_id" {
  description = "Amazon Resource Name (ARN) of the schema"
  value       = try(aws_glue_schema.this[0].id, null)
}

output "glue_schema_arn" {
  description = "Amazon Resource Name (ARN) of the schema"
  value       = try(aws_glue_schema.this[0].arn, null)
}

output "glue_schema_name" {
  description = "The name of the schema"
  value       = try(aws_glue_schema.this[0].schema_name, null)
}

output "glue_schema_registry_name" {
  description = "The name of the Glue registry"
  value       = try(aws_glue_schema.this[0].registry_name, null)
}

output "glue_schema_latest_schema_version" {
  description = "The latest version of the schema"
  value       = try(aws_glue_schema.this[0].latest_schema_version, null)
}

output "glue_schema_next_schema_version" {
  description = "The next version of the schema"
  value       = try(aws_glue_schema.this[0].next_schema_version, null)
}

output "glue_schema_schema_checkpoint" {
  description = "The version number of the checkpoint"
  value       = try(aws_glue_schema.this[0].schema_checkpoint, null)
}

# Partition Outputs
output "glue_partition_id" {
  description = "Partition identifier"
  value       = try(aws_glue_partition.this[0].id, null)
}

output "glue_partition_creation_time" {
  description = "The time at which the partition was created"
  value       = try(aws_glue_partition.this[0].creation_time, null)
}

output "glue_partition_last_analyzed_time" {
  description = "The last time at which column statistics were computed for this partition"
  value       = try(aws_glue_partition.this[0].last_analyzed_time, null)
}

output "glue_partition_last_access_time" {
  description = "The last time at which the partition was accessed"
  value       = try(aws_glue_partition.this[0].last_access_time, null)
}

# User Defined Function Outputs
output "glue_user_defined_function_id" {
  description = "The name of the function"
  value       = try(aws_glue_user_defined_function.this[0].id, null)
}

output "glue_user_defined_function_name" {
  description = "The name of the function"
  value       = try(aws_glue_user_defined_function.this[0].name, null)
}

output "glue_user_defined_function_arn" {
  description = "The ARN of the Glue User Defined Function"
  value       = try(aws_glue_user_defined_function.this[0].arn, null)
}

output "glue_user_defined_function_create_time" {
  description = "The time at which the function was created"
  value       = try(aws_glue_user_defined_function.this[0].create_time, null)
}