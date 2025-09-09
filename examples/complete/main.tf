provider "aws" {
  region = local.region
}

locals {
  region = "ap-south-1"
  name   = "glue-example"

  tags = {
    Name        = local.name
    Environment = "dev"
    Terraform   = "true"
  }
}

# Data sources
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# S3 bucket for Glue scripts and data
resource "aws_s3_bucket" "glue_bucket" {
  bucket        = "${local.name}-${random_id.bucket_suffix.hex}"
  force_destroy = true

  tags = local.tags
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# Upload sample Glue script
resource "aws_s3_object" "glue_script" {
  bucket = aws_s3_bucket.glue_bucket.id
  key    = "scripts/sample_etl.py"
  content = <<EOF
import sys
from awsglue.transforms import *
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job

args = getResolvedOptions(sys.argv, ['JOB_NAME'])
sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)
job.init(args['JOB_NAME'], args)

# Sample ETL logic
datasource0 = glueContext.create_dynamic_frame.from_catalog(
    database = "sample_database", 
    table_name = "sample_table"
)

# Transform data
applymapping1 = ApplyMapping.apply(
    frame = datasource0, 
    mappings = [
        ("col1", "string", "col1", "string"), 
        ("col2", "int", "col2", "int")
    ]
)

# Write to S3
datasink2 = glueContext.write_dynamic_frame.from_options(
    frame = applymapping1, 
    connection_type = "s3", 
    connection_options = {"path": "s3://${aws_s3_bucket.glue_bucket.id}/output/"}, 
    format = "parquet"
)

job.commit()
EOF

  tags = local.tags
}

# IAM role for Glue
resource "aws_iam_role" "glue_role" {
  name = "${local.name}-glue-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })

  tags = local.tags
}

# Attach AWS managed policy for Glue service
resource "aws_iam_role_policy_attachment" "glue_service_role" {
  role       = aws_iam_role.glue_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

# Custom policy for S3 access
resource "aws_iam_role_policy" "glue_s3_policy" {
  name = "${local.name}-glue-s3-policy"
  role = aws_iam_role.glue_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.glue_bucket.arn,
          "${aws_s3_bucket.glue_bucket.arn}/*"
        ]
      }
    ]
  })
}

# KMS key for encryption
resource "aws_kms_key" "glue_key" {
  description             = "KMS key for Glue encryption"
  deletion_window_in_days = 7

  tags = local.tags
}

resource "aws_kms_alias" "glue_key_alias" {
  name          = "alias/${local.name}-glue-key"
  target_key_id = aws_kms_key.glue_key.key_id
}

# Complete Glue setup using the module
module "glue" {
  source = "../../"

  # Database
  create_catalog_database   = true
  catalog_database_name     = "${local.name}_database"
  catalog_database_description = "Sample Glue database for ETL operations"

  # Table
  create_catalog_table     = true
  catalog_table_name       = "sample_table"
  catalog_table_description = "Sample table for demonstration"
  catalog_table_storage_descriptor = {
    location      = "s3://${aws_s3_bucket.glue_bucket.id}/input/"
    input_format  = "org.apache.hadoop.mapred.TextInputFormat"
    output_format = "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat"
    columns = [
      {
        name = "col1"
        type = "string"
        comment = "First column"
      },
      {
        name = "col2"
        type = "int"
        comment = "Second column"
      }
    ]
    ser_de_info = {
      serialization_library = "org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe"
      parameters = {
        "field.delim" = ","
      }
    }
  }

  # Job
  create_job                    = true
  job_name                      = "${local.name}-etl-job"
  job_description               = "Sample ETL job"
  job_role_arn                  = aws_iam_role.glue_role.arn
  job_glue_version              = "4.0"
  job_worker_type               = "G.1X"
  job_number_of_workers         = 2
  job_command_script_location   = "s3://${aws_s3_bucket.glue_bucket.id}/${aws_s3_object.glue_script.key}"
  job_default_arguments = {
    "--TempDir"                          = "s3://${aws_s3_bucket.glue_bucket.id}/temp/"
    "--job-bookmark-option"              = "job-bookmark-enable"
    "--enable-metrics"                   = ""
    "--enable-spark-ui"                  = "true"
    "--spark-event-logs-path"            = "s3://${aws_s3_bucket.glue_bucket.id}/sparkHistoryLogs/"
    "--enable-job-insights"              = "false"
    "--enable-observability-metrics"     = "true"
    "--enable-glue-datacatalog"          = "true"
    "--enable-continuous-cloudwatch-log" = "true"
  }

  # Security Configuration
  create_security_config = true
  security_configuration_name = "${local.name}-security-config"
  security_configuration_s3_encryption = {
    s3_encryption_mode = "SSE-KMS"
    kms_key_arn        = aws_kms_key.glue_key.arn
  }
  security_configuration_cloudwatch_encryption = {
    cloudwatch_encryption_mode = "SSE-KMS"
    kms_key_arn                = aws_kms_key.glue_key.arn
  }
  security_configuration_job_bookmarks_encryption = {
    job_bookmarks_encryption_mode = "CSE-KMS"
    kms_key_arn                   = aws_kms_key.glue_key.arn
  }

  # Crawler
  create_crawler        = true
  crawler_name          = "${local.name}-crawler"
  crawler_description   = "Sample crawler for S3 data"
  crawler_role          = aws_iam_role.glue_role.arn
  crawler_s3_targets = [
    {
      path = "s3://${aws_s3_bucket.glue_bucket.id}/input/"
    }
  ]
  crawler_schema_change_policy = {
    delete_behavior = "LOG"
    update_behavior = "UPDATE_IN_DATABASE"
  }

  # Trigger
  create_trigger      = true
  trigger_name        = "${local.name}-trigger"
  trigger_description = "Scheduled trigger for ETL job"
  trigger_type        = "SCHEDULED"
  trigger_schedule    = "cron(0 12 * * ? *)"  # Daily at 12 PM UTC
  trigger_actions = [
    {
      job_name = "${local.name}-etl-job"
    }
  ]

  # Workflow
  create_workflow     = true
  workflow_name       = "${local.name}-workflow"
  workflow_description = "Sample ETL workflow"
  workflow_default_run_properties = {
    "glue:version" = "4.0"
  }

  # Connection (example for JDBC)
  create_connection = true
  connection_name   = "${local.name}-connection"
  connection_description = "Sample database connection"
  connection_type   = "JDBC"
  connection_properties = {
    JDBC_CONNECTION_URL = "jdbc:postgresql://localhost:5432/mydb"
    USERNAME           = "admin"
    PASSWORD           = "password"
  }

  # Registry and Schema
  create_registry     = true
  registry_name       = "${local.name}_registry"
  registry_description = "Sample schema registry"

  create_schema       = true
  schema_name         = "sample_schema"
  schema_data_format  = "AVRO"
  schema_compatibility = "BACKWARD"
  schema_description  = "Sample Avro schema"
  schema_definition   = jsonencode({
    type = "record"
    name = "SampleRecord"
    fields = [
      {
        name = "id"
        type = "int"
      },
      {
        name = "name"
        type = "string"
      }
    ]
  })

  tags = local.tags
}