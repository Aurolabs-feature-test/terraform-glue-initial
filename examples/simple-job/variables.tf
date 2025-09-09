variable "glue_role_arn" {
  description = "ARN of the IAM role for Glue job"
  type        = string
}

variable "script_location" {
  description = "S3 location of the Glue script"
  type        = string
}

variable "temp_dir" {
  description = "S3 location for temporary files"
  type        = string
}