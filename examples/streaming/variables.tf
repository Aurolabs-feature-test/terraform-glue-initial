variable "glue_role_arn" {
  description = "ARN of the IAM role for Glue streaming job"
  type        = string
}

variable "streaming_script_location" {
  description = "S3 location of the Glue streaming script"
  type        = string
}

variable "temp_dir" {
  description = "S3 location for temporary files"
  type        = string
}

variable "checkpoint_location" {
  description = "S3 location for streaming checkpoints"
  type        = string
}

variable "kafka_bootstrap_servers" {
  description = "Kafka bootstrap servers"
  type        = string
}