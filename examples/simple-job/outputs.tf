output "job_name" {
  description = "Name of the created Glue job"
  value       = module.glue_job.glue_job_name
}

output "job_arn" {
  description = "ARN of the created Glue job"
  value       = module.glue_job.glue_job_arn
}