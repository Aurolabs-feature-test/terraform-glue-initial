provider "aws" {
  region = "ap-south-1"
}

# Streaming job example
module "glue_streaming" {
  source = "../../"

  # Create streaming job
  create_job                  = true
  job_name                    = "kinesis-streaming-job"
  job_description             = "Streaming job for Kinesis data processing"
  job_role_arn                = var.glue_role_arn
  job_glue_version            = "4.0"
  job_worker_type             = "G.1X"
  job_number_of_workers       = 2
  job_command_name            = "gluestreaming"
  job_command_script_location = var.streaming_script_location

  job_default_arguments = {
    "--TempDir"                          = var.temp_dir
    "--enable-metrics"                   = ""
    "--enable-spark-ui"                  = "true"
    "--enable-continuous-cloudwatch-log" = "true"
    "--job-language"                     = "python"
    
    # Streaming specific arguments
    "--enable-glue-datacatalog"          = "true"
    "--checkpoint-location"              = var.checkpoint_location
    "--window-size"                      = "100 seconds"
    "--starting-position"                = "TRIM_HORIZON"
  }

  # Create Kafka connection for streaming
  create_connection = true
  connection_name   = "kafka-connection"
  connection_type   = "KAFKA"
  connection_properties = {
    KAFKA_BOOTSTRAP_SERVERS = var.kafka_bootstrap_servers
    KAFKA_SSL_ENABLED      = "true"
    KAFKA_SASL_MECHANISM   = "AWS_MSK_IAM"
  }

  tags = {
    Environment = "production"
    JobType     = "streaming"
    DataSource  = "kinesis"
  }
}