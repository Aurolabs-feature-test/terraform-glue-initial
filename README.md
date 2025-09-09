# AWS Glue Terraform Module

This Terraform module creates AWS Glue resources including databases, tables, jobs, crawlers, triggers, workflows, connections, security configurations, dev endpoints, ML transforms, registries, schemas, partitions, and user-defined functions.

## Features

- **Glue Catalog Database**: Create and manage Glue catalog databases
- **Glue Catalog Table**: Create and manage Glue catalog tables with storage descriptors
- **Glue Job**: Create ETL/ELT jobs with various configurations
- **Glue Trigger**: Create scheduled, conditional, and on-demand triggers
- **Glue Crawler**: Create crawlers for various data sources (S3, JDBC, DynamoDB, etc.)
- **Glue Connection**: Create connections to data stores
- **Glue Security Configuration**: Configure encryption for jobs and crawlers
- **Glue Dev Endpoint**: Create development endpoints for interactive development
- **Glue ML Transform**: Create machine learning transforms for data deduplication
- **Glue Workflow**: Create workflows to orchestrate ETL jobs
- **Glue Registry**: Create schema registries for data governance
- **Glue Schema**: Create and manage schemas in registries
- **Glue Partition**: Create table partitions
- **Glue User Defined Function**: Create custom functions

## Usage

### Basic Example

```hcl
module "glue" {
  source = "path/to/terraform-glue"

  # Database
  create_catalog_database       = true
  catalog_database_name         = "my_database"
  catalog_database_description  = "My Glue database"

  # Job
  create_job                    = true
  job_name                      = "my-etl-job"
  job_role_arn                  = "arn:aws:iam::123456789012:role/GlueServiceRole"
  job_command_script_location   = "s3://my-bucket/scripts/etl.py"
  job_glue_version              = "4.0"
  job_worker_type               = "G.1X"
  job_number_of_workers         = 2

  tags = {
    Environment = "dev"
    Project     = "data-pipeline"
  }
}
```

### Complete Example

```hcl
module "glue" {
  source = "path/to/terraform-glue"

  # Database
  create_catalog_database       = true
  catalog_database_name         = "analytics_db"
  catalog_database_description  = "Analytics database for ETL operations"

  # Table
  create_catalog_table     = true
  catalog_table_name       = "sales_data"
  catalog_table_description = "Sales transaction data"
  catalog_table_storage_descriptor = {
    location      = "s3://my-data-bucket/sales/"
    input_format  = "org.apache.hadoop.mapred.TextInputFormat"
    output_format = "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat"
    columns = [
      {
        name = "transaction_id"
        type = "string"
      },
      {
        name = "amount"
        type = "double"
      },
      {
        name = "date"
        type = "date"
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
  job_name                      = "sales-etl-job"
  job_description               = "ETL job for sales data processing"
  job_role_arn                  = aws_iam_role.glue_role.arn
  job_glue_version              = "4.0"
  job_worker_type               = "G.1X"
  job_number_of_workers         = 5
  job_command_script_location   = "s3://my-scripts-bucket/sales_etl.py"
  job_default_arguments = {
    "--TempDir"                 = "s3://my-temp-bucket/temp/"
    "--job-bookmark-option"     = "job-bookmark-enable"
    "--enable-metrics"          = ""
    "--enable-continuous-cloudwatch-log" = "true"
  }

  # Security Configuration
  create_security_config = true
  security_configuration_name = "sales-security-config"
  security_configuration_s3_encryption = {
    s3_encryption_mode = "SSE-KMS"
    kms_key_arn        = aws_kms_key.glue_key.arn
  }

  # Crawler
  create_crawler        = true
  crawler_name          = "sales-crawler"
  crawler_description   = "Crawler for sales data in S3"
  crawler_role          = aws_iam_role.glue_role.arn
  crawler_s3_targets = [
    {
      path = "s3://my-data-bucket/sales/"
    }
  ]

  # Trigger
  create_trigger      = true
  trigger_name        = "daily-sales-trigger"
  trigger_description = "Daily trigger for sales ETL"
  trigger_type        = "SCHEDULED"
  trigger_schedule    = "cron(0 6 * * ? *)"  # Daily at 6 AM UTC
  trigger_actions = [
    {
      job_name = "sales-etl-job"
    }
  ]

  # Workflow
  create_workflow     = true
  workflow_name       = "sales-workflow"
  workflow_description = "Sales data processing workflow"

  tags = {
    Environment = "production"
    Project     = "analytics"
    Owner       = "data-team"
  }
}
```

## Supported Data Sources

### Crawler Targets

- **S3**: Crawl data in Amazon S3 buckets
- **JDBC**: Crawl relational databases via JDBC connections
- **DynamoDB**: Crawl Amazon DynamoDB tables
- **MongoDB**: Crawl MongoDB databases
- **Delta Lake**: Crawl Delta Lake tables
- **Apache Hudi**: Crawl Hudi datasets
- **Apache Iceberg**: Crawl Iceberg tables
- **Catalog**: Crawl existing Glue catalog tables

### Connection Types

- **JDBC**: Connect to relational databases
- **MONGODB**: Connect to MongoDB
- **KAFKA**: Connect to Apache Kafka
- **NETWORK**: Network connections for custom connectors

## Security Features

- **Encryption at Rest**: S3, CloudWatch Logs, and Job Bookmarks encryption
- **Encryption in Transit**: SSL/TLS for data connections
- **IAM Integration**: Fine-grained access control
- **VPC Support**: Run jobs and crawlers in private subnets
- **Security Groups**: Network-level security controls

## Job Types Supported

- **ETL Jobs**: Extract, Transform, Load operations
- **Streaming Jobs**: Real-time data processing
- **Python Shell Jobs**: Lightweight Python scripts
- **Ray Jobs**: Distributed computing with Ray framework

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 5.0 |

## Inputs

### General Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| tags | A map of tags to assign to the resources | `map(string)` | `{}` | no |
| catalog_id | The ID of the Data Catalog | `string` | `null` | no |

### Database Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| create_catalog_database | Whether to create Glue catalog database | `bool` | `false` | no |
| catalog_database_name | Name of the catalog database | `string` | `null` | no |
| catalog_database_description | Description of the catalog database | `string` | `null` | no |

### Job Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| create_job | Whether to create Glue job | `bool` | `false` | no |
| job_name | The name of the job | `string` | `null` | no |
| job_role_arn | The ARN of the IAM role | `string` | `null` | no |
| job_glue_version | The version of Glue to use | `string` | `"4.0"` | no |
| job_worker_type | The type of predefined worker | `string` | `null` | no |
| job_number_of_workers | The number of workers | `number` | `null` | no |

### Crawler Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| create_crawler | Whether to create Glue crawler | `bool` | `false` | no |
| crawler_name | Name of the crawler | `string` | `null` | no |
| crawler_role | The IAM role for the crawler | `string` | `null` | no |
| crawler_s3_targets | List of S3 targets | `list(object)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| glue_catalog_database_name | Name of the catalog database |
| glue_catalog_database_arn | ARN of the Glue catalog database |
| glue_job_name | Name of the Glue job |
| glue_job_arn | ARN of the Glue job |
| glue_crawler_name | Name of the Glue crawler |
| glue_trigger_name | Name of the Glue trigger |
| glue_workflow_name | Name of the Glue workflow |

## Examples

- [Complete](examples/complete) - Complete example with all features
- [Simple Job](examples/simple-job) - Basic ETL job setup
- [Data Catalog](examples/data-catalog) - Database and table management
- [Streaming](examples/streaming) - Streaming job configuration

## Best Practices

1. **IAM Roles**: Use least privilege principle for Glue service roles
2. **Encryption**: Enable encryption for sensitive data
3. **Monitoring**: Use CloudWatch metrics and logs for monitoring
4. **Cost Optimization**: Use appropriate worker types and auto-scaling
5. **Data Partitioning**: Partition large datasets for better performance
6. **Job Bookmarks**: Enable job bookmarks to avoid reprocessing data
7. **Error Handling**: Implement proper error handling and retry logic


## Acknowledgments

- AWS Glue Documentation
- Terraform AWS Provider Documentation
- Community contributions and feedback