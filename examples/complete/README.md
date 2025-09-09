# Complete AWS Glue Example

This example demonstrates a comprehensive AWS Glue setup including:

- Glue Catalog Database and Table
- ETL Job with security configuration
- Crawler for S3 data discovery
- Scheduled trigger for job automation
- Workflow for orchestration
- Connection for external data sources
- Schema registry for data governance
- Supporting AWS resources (S3, IAM, KMS)

## Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   S3 Bucket     │    │  Glue Crawler   │    │ Glue Database   │
│   (Raw Data)    │───▶│  (Discovery)    │───▶│   (Catalog)     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                                        │
┌─────────────────┐    ┌─────────────────┐             │
│   S3 Bucket     │    │   Glue Job      │◀────────────┘
│ (Processed Data)│◀───│    (ETL)        │
└─────────────────┘    └─────────────────┘
                                ▲
                       ┌─────────────────┐
                       │ Glue Trigger    │
                       │  (Scheduler)    │
                       └─────────────────┘
```

## Features Demonstrated

### Data Catalog
- Database creation with metadata
- Table definition with schema and partitions
- Storage descriptor configuration

### ETL Job
- Python ETL script execution
- Worker configuration (G.1X, 2 workers)
- Job arguments and parameters
- CloudWatch logging integration

### Security
- KMS encryption for S3, CloudWatch, and Job Bookmarks
- IAM roles with least privilege
- Security configuration for jobs

### Automation
- Scheduled trigger (daily at 12 PM UTC)
- Workflow orchestration
- Job dependency management

### Data Discovery
- S3 crawler for automatic schema detection
- Schema change policy configuration
- Multiple target support

### Data Governance
- Schema registry for version control
- Avro schema definition
- Backward compatibility

## Prerequisites

1. AWS CLI configured with appropriate permissions
2. Terraform >= 1.0 installed
3. S3 bucket for storing Glue scripts and data
4. IAM permissions for Glue, S3, KMS, and IAM operations

## Required IAM Permissions

The executing user/role needs permissions for:
- `glue:*`
- `s3:*` (for the specified buckets)
- `iam:CreateRole`, `iam:AttachRolePolicy`, etc.
- `kms:CreateKey`, `kms:CreateAlias`, etc.

## Usage

1. Clone this repository
2. Navigate to this example directory
3. Initialize Terraform:
   ```bash
   terraform init
   ```
4. Review and modify variables as needed
5. Plan the deployment:
   ```bash
   terraform plan
   ```
6. Apply the configuration:
   ```bash
   terraform apply
   ```

## Sample ETL Script

The example includes a sample Python ETL script that:
- Reads data from the Glue catalog
- Applies basic transformations
- Writes output to S3 in Parquet format
- Uses job bookmarks to track processed data

## Customization

### Modify the ETL Logic
Edit the `glue_script` content in `main.tf` to implement your specific ETL requirements.

### Change the Schedule
Modify the `trigger_schedule` variable to change when the job runs:
- `cron(0 6 * * ? *)` - Daily at 6 AM UTC
- `cron(0 */4 * * ? *)` - Every 4 hours
- `cron(0 0 ? * MON *)` - Weekly on Mondays

### Add More Data Sources
Extend the crawler configuration to include additional S3 paths or other data sources:
```hcl
crawler_s3_targets = [
  {
    path = "s3://my-bucket/sales/"
  },
  {
    path = "s3://my-bucket/customers/"
  }
]
```

### Configure JDBC Connections
Add JDBC targets for relational databases:
```hcl
crawler_jdbc_targets = [
  {
    connection_name = "my-rds-connection"
    path           = "mydb/public/%"
  }
]
```

## Monitoring

The example enables several monitoring features:
- CloudWatch metrics for job execution
- Continuous CloudWatch logging
- Spark UI for job debugging
- Job insights for performance analysis

## Cost Optimization

- Uses G.1X workers (cost-effective for most workloads)
- Enables job bookmarks to avoid reprocessing
- Configures appropriate timeout values
- Uses spot instances where applicable

## Clean Up

To destroy all resources:
```bash
terraform destroy
```

Note: The S3 bucket is configured with `force_destroy = true` for easy cleanup in this example. In production, you may want to set this to `false` to prevent accidental data loss.

## Troubleshooting

### Common Issues

1. **IAM Permission Errors**: Ensure the Glue service role has necessary permissions
2. **S3 Access Denied**: Check bucket policies and IAM permissions
3. **Job Failures**: Review CloudWatch logs for detailed error messages
4. **Crawler Issues**: Verify S3 paths exist and are accessible

### Useful Commands

```bash
# Check job status
aws glue get-job-run --job-name sales-etl-job --run-id <run-id>

# Start crawler manually
aws glue start-crawler --name sales-crawler

# View job logs
aws logs describe-log-groups --log-group-name-prefix /aws-glue/jobs
```

## Next Steps

1. Implement data quality checks
2. Add more complex transformations
3. Set up data lineage tracking
4. Implement error handling and alerting
5. Add integration tests
6. Set up CI/CD pipeline for job deployment