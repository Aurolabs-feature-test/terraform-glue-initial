output "streaming_job_name" {
  description = "Name of the created Glue streaming job"
  value       = module.glue_streaming.glue_job_name
}

output "streaming_job_arn" {
  description = "ARN of the created Glue streaming job"
  value       = module.glue_streaming.glue_job_arn
}

output "kafka_connection_name" {
  description = "Name of the Kafka connection"
  value       = module.glue_streaming.glue_connection_name
}