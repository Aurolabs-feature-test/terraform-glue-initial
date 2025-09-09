output "glue_database_name" {
  description = "Name of the Glue database"
  value       = module.glue.glue_catalog_database_name
}

output "glue_table_name" {
  description = "Name of the Glue table"
  value       = module.glue.glue_catalog_table_name
}

output "glue_job_name" {
  description = "Name of the Glue job"
  value       = module.glue.glue_job_name
}

output "glue_job_arn" {
  description = "ARN of the Glue job"
  value       = module.glue.glue_job_arn
}

output "glue_crawler_name" {
  description = "Name of the Glue crawler"
  value       = module.glue.glue_crawler_name
}

output "glue_trigger_name" {
  description = "Name of the Glue trigger"
  value       = module.glue.glue_trigger_name
}

output "glue_workflow_name" {
  description = "Name of the Glue workflow"
  value       = module.glue.glue_workflow_name
}

output "glue_connection_name" {
  description = "Name of the Glue connection"
  value       = module.glue.glue_connection_name
}

output "glue_security_configuration_name" {
  description = "Name of the Glue security configuration"
  value       = module.glue.glue_security_configuration_name
}

output "glue_registry_name" {
  description = "Name of the Glue registry"
  value       = module.glue.glue_registry_name
}

output "glue_schema_name" {
  description = "Name of the Glue schema"
  value       = module.glue.glue_schema_name
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket used for Glue"
  value       = aws_s3_bucket.glue_bucket.id
}

output "iam_role_arn" {
  description = "ARN of the IAM role used by Glue"
  value       = aws_iam_role.glue_role.arn
}

output "kms_key_arn" {
  description = "ARN of the KMS key used for encryption"
  value       = aws_kms_key.glue_key.arn
}