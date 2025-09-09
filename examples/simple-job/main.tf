provider "aws" {
  region = "ap-south-1"
}

# Simple Glue job example
module "glue_job" {
  source = "../../"

  # Create a simple ETL job
  create_job                  = true
  job_name                    = "simple-etl-job"
  job_description             = "Simple ETL job for data processing"
  job_role_arn                = var.glue_role_arn
  job_glue_version            = "4.0"
  job_worker_type             = "G.1X"
  job_number_of_workers       = 2
  job_command_script_location = var.script_location

  job_default_arguments = {
    "--TempDir"                          = var.temp_dir
    "--job-bookmark-option"              = "job-bookmark-enable"
    "--enable-metrics"                   = ""
    "--enable-continuous-cloudwatch-log" = "true"
  }

  tags = {
    Environment = "dev"
    Purpose     = "etl"
  }
}