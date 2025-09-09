# General Variables
variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default     = {}
}

variable "catalog_id" {
  description = "The ID of the Data Catalog in which to create the database"
  type        = string
  default     = null
}

# Catalog Database Variables
variable "create_catalog_database" {
  description = "Whether to create Glue catalog database"
  type        = bool
  default     = false
}

variable "catalog_database_name" {
  description = "Name of the catalog database"
  type        = string
  default     = null
}

variable "catalog_database_description" {
  description = "Description of the catalog database"
  type        = string
  default     = null
}

variable "catalog_database_location_uri" {
  description = "Location of the database"
  type        = string
  default     = null
}

variable "catalog_database_parameters" {
  description = "List of key-value pairs that define parameters and properties of the database"
  type        = map(string)
  default     = {}
}

variable "catalog_database_create_table_default_permission" {
  description = "Creates a set of default permissions on the table for principals"
  type = list(object({
    permissions = list(string)
    principal   = string
  }))
  default = []
}

variable "catalog_database_target_database" {
  description = "Configuration block for a target database for resource linking"
  type = object({
    catalog_id    = string
    database_name = string
    region        = optional(string)
  })
  default = null
}

# Catalog Table Variables
variable "create_catalog_table" {
  description = "Whether to create Glue catalog table"
  type        = bool
  default     = false
}

variable "catalog_table_name" {
  description = "Name of the table"
  type        = string
  default     = null
}

variable "catalog_table_database_name" {
  description = "Name of the metadata database where the table metadata resides"
  type        = string
  default     = null
}

variable "catalog_table_description" {
  description = "Description of the table"
  type        = string
  default     = null
}

variable "catalog_table_owner" {
  description = "Owner of the table"
  type        = string
  default     = null
}

variable "catalog_table_parameters" {
  description = "Properties associated with this table"
  type        = map(string)
  default     = {}
}

variable "catalog_table_retention" {
  description = "Retention time for this table"
  type        = number
  default     = null
}

variable "catalog_table_table_type" {
  description = "Type of this table"
  type        = string
  default     = null
}

variable "catalog_table_view_expanded_text" {
  description = "If the table is a view, the expanded text of the view"
  type        = string
  default     = null
}

variable "catalog_table_view_original_text" {
  description = "If the table is a view, the original text of the view"
  type        = string
  default     = null
}

variable "catalog_table_partition_keys" {
  description = "Configuration block for a maximum of 100 partition keys"
  type = list(object({
    name    = string
    type    = optional(string)
    comment = optional(string)
  }))
  default = []
}

variable "catalog_table_storage_descriptor" {
  description = "Configuration block for information about the physical storage of this table"
  type = object({
    bucket_columns            = optional(list(string))
    compressed                = optional(bool)
    input_format              = optional(string)
    location                  = optional(string)
    number_of_buckets         = optional(number)
    output_format             = optional(string)
    parameters                = optional(map(string))
    stored_as_sub_directories = optional(bool)
    columns = list(object({
      name    = string
      type    = optional(string)
      comment = optional(string)
    }))
    ser_de_info = optional(object({
      name                  = optional(string)
      parameters            = optional(map(string))
      serialization_library = optional(string)
    }))
    sort_columns = optional(list(object({
      column     = string
      sort_order = number
    })))
    skewed_info = optional(object({
      skewed_column_names               = optional(list(string))
      skewed_column_value_location_maps = optional(map(string))
      skewed_column_values              = optional(list(string))
    }))
  })
  default = null
}

variable "catalog_table_target_table" {
  description = "Configuration block of a target table for resource linking"
  type = object({
    catalog_id    = string
    database_name = string
    name          = string
    region        = optional(string)
  })
  default = null
}

variable "catalog_table_open_table_format_input" {
  description = "Configuration block for open table formats"
  type = object({
    iceberg_input = optional(object({
      metadata_operation = string
      version            = optional(string)
    }))
  })
  default = null
}

# Job Variables
variable "create_job" {
  description = "Whether to create Glue job"
  type        = bool
  default     = false
}

variable "job_name" {
  description = "The name you assign to this job"
  type        = string
  default     = null
}

variable "job_description" {
  description = "Description of the job"
  type        = string
  default     = null
}

variable "job_role_arn" {
  description = "The ARN of the IAM role associated with this job"
  type        = string
  default     = null
}

variable "job_glue_version" {
  description = "The version of glue to use"
  type        = string
  default     = "4.0"
}

variable "job_max_capacity" {
  description = "The maximum number of AWS Glue data processing units (DPUs) that can be allocated when this job runs"
  type        = number
  default     = null
}

variable "job_max_retries" {
  description = "The maximum number of times to retry this job if it fails"
  type        = number
  default     = 0
}

variable "job_timeout" {
  description = "The job timeout in minutes"
  type        = number
  default     = 2880
}

variable "job_security_configuration" {
  description = "The name of the Security Configuration to be associated with the job"
  type        = string
  default     = null
}

variable "job_worker_type" {
  description = "The type of predefined worker that is allocated when a job runs"
  type        = string
  default     = null
}

variable "job_number_of_workers" {
  description = "The number of workers of a defined workerType that are allocated when a job runs"
  type        = number
  default     = null
}

variable "job_execution_class" {
  description = "Indicates whether the job is run with a standard or flexible execution class"
  type        = string
  default     = null
}

variable "job_maintenance_window" {
  description = "Specifies a day of the week and hour for a maintenance window for streaming jobs"
  type        = string
  default     = null
}

variable "job_command_script_location" {
  description = "Specifies the S3 path to a script that executes a job"
  type        = string
  default     = null
}

variable "job_command_name" {
  description = "The name of the job command"
  type        = string
  default     = "glueetl"
}

variable "job_command_python_version" {
  description = "The Python version being used to execute a Python shell job"
  type        = string
  default     = null
}

variable "job_command_runtime" {
  description = "In Ray jobs, runtime is used to specify the versions of Ray, Python and additional libraries available in your environment"
  type        = string
  default     = null
}

variable "job_default_arguments" {
  description = "The map of default arguments for this job"
  type        = map(string)
  default     = {}
}

variable "job_execution_property" {
  description = "Execution property of the job"
  type = object({
    max_concurrent_runs = number
  })
  default = null
}

variable "job_notification_property" {
  description = "Notification property of the job"
  type = object({
    notify_delay_after = number
  })
  default = null
}

variable "job_non_overridable_arguments" {
  description = "Non-overridable arguments for this job"
  type        = map(string)
  default     = {}
}

# Trigger Variables
variable "create_trigger" {
  description = "Whether to create Glue trigger"
  type        = bool
  default     = false
}

variable "trigger_name" {
  description = "The name of the trigger"
  type        = string
  default     = null
}

variable "trigger_description" {
  description = "A description of the trigger"
  type        = string
  default     = null
}

variable "trigger_enabled" {
  description = "Start the trigger"
  type        = bool
  default     = true
}

variable "trigger_schedule" {
  description = "A cron expression used to specify the schedule"
  type        = string
  default     = null
}

variable "trigger_type" {
  description = "The type of trigger"
  type        = string
  default     = "SCHEDULED"
}

variable "trigger_workflow_name" {
  description = "A workflow to which the trigger should be associated to"
  type        = string
  default     = null
}

variable "trigger_start_on_creation" {
  description = "Set to true to start SCHEDULED and CONDITIONAL triggers when created"
  type        = bool
  default     = false
}

variable "trigger_event_batching_condition_batch_size" {
  description = "Number of events that must be received from Amazon EventBridge before EventBridge event trigger fires"
  type        = number
  default     = null
}

variable "trigger_event_batching_condition_batch_window" {
  description = "Window of time in seconds after which EventBridge event trigger fires"
  type        = number
  default     = null
}

variable "trigger_actions" {
  description = "List of actions initiated by this trigger when it fires"
  type = list(object({
    job_name               = optional(string)
    arguments              = optional(map(string))
    timeout                = optional(number)
    security_configuration = optional(string)
    crawler_name           = optional(string)
    notification_property = optional(object({
      notify_delay_after = number
    }))
  }))
  default = []
}

variable "trigger_predicate" {
  description = "A predicate to specify when the trigger should fire"
  type = object({
    logical = optional(string)
    conditions = list(object({
      job_name         = optional(string)
      logical_operator = optional(string)
      state            = optional(string)
      crawler_name     = optional(string)
      crawl_state      = optional(string)
    }))
  })
  default = null
}

# Crawler Variables
variable "create_crawler" {
  description = "Whether to create Glue crawler"
  type        = bool
  default     = false
}

variable "crawler_database_name" {
  description = "Glue database where results are written"
  type        = string
  default     = null
}

variable "crawler_name" {
  description = "Name of the crawler"
  type        = string
  default     = null
}

variable "crawler_role" {
  description = "The IAM role friendly name (including path without leading slash), or ARN of an IAM role, used by the crawler to access other resources"
  type        = string
  default     = null
}

variable "crawler_description" {
  description = "Description of the crawler"
  type        = string
  default     = null
}

variable "crawler_classifiers" {
  description = "List of custom classifiers"
  type        = list(string)
  default     = []
}

variable "crawler_configuration" {
  description = "JSON string of configuration information"
  type        = string
  default     = null
}

variable "crawler_schedule" {
  description = "A cron expression used to specify the schedule"
  type        = string
  default     = null
}

variable "crawler_security_configuration" {
  description = "The name of Security Configuration to be used by the crawler"
  type        = string
  default     = null
}

variable "crawler_table_prefix" {
  description = "The table prefix used for catalog tables that are created"
  type        = string
  default     = null
}

variable "crawler_s3_targets" {
  description = "List of S3 targets"
  type = list(object({
    path                = string
    connection_name     = optional(string)
    exclusions          = optional(list(string))
    sample_size         = optional(number)
    event_queue_arn     = optional(string)
    dlq_event_queue_arn = optional(string)
  }))
  default = []
}

variable "crawler_jdbc_targets" {
  description = "List of JDBC targets"
  type = list(object({
    connection_name            = string
    path                       = string
    exclusions                 = optional(list(string))
    enable_additional_metadata = optional(list(string))
  }))
  default = []
}

variable "crawler_mongodb_targets" {
  description = "List of MongoDB targets"
  type = list(object({
    connection_name = string
    path            = string
    scan_all        = optional(bool)
  }))
  default = []
}

variable "crawler_dynamodb_targets" {
  description = "List of DynamoDB targets"
  type = list(object({
    path      = string
    scan_all  = optional(bool)
    scan_rate = optional(number)
  }))
  default = []
}

variable "crawler_catalog_targets" {
  description = "List of catalog targets"
  type = list(object({
    database_name       = string
    tables              = list(string)
    connection_name     = optional(string)
    event_queue_arn     = optional(string)
    dlq_event_queue_arn = optional(string)
  }))
  default = []
}

variable "crawler_delta_targets" {
  description = "List of Delta Lake targets"
  type = list(object({
    delta_tables              = list(string)
    connection_name           = optional(string)
    write_manifest            = optional(bool)
    create_native_delta_table = optional(bool)
  }))
  default = []
}

variable "crawler_hudi_targets" {
  description = "List of Hudi targets"
  type = list(object({
    paths                   = list(string)
    connection_name         = optional(string)
    exclusions              = optional(list(string))
    maximum_traversal_depth = optional(number)
  }))
  default = []
}

variable "crawler_iceberg_targets" {
  description = "List of Iceberg targets"
  type = list(object({
    paths                   = list(string)
    connection_name         = optional(string)
    exclusions              = optional(list(string))
    maximum_traversal_depth = optional(number)
  }))
  default = []
}

variable "crawler_schema_change_policy" {
  description = "Policy for the crawler's update and deletion behavior"
  type = object({
    delete_behavior = optional(string)
    update_behavior = optional(string)
  })
  default = null
}

variable "crawler_lineage_configuration" {
  description = "Specifies data lineage configuration settings for the crawler"
  type = object({
    crawler_lineage_settings = optional(string)
  })
  default = null
}

variable "crawler_recrawl_policy" {
  description = "A policy that specifies whether to crawl the entire dataset or only folders that were added since the last crawler run"
  type = object({
    recrawl_behavior = optional(string)
  })
  default = null
}

variable "crawler_lake_formation_configuration" {
  description = "Specifies Lake Formation configuration settings for the crawler"
  type = object({
    account_id                     = optional(string)
    use_lake_formation_credentials = optional(bool)
  })
  default = null
}

# Connection Variables
variable "create_connection" {
  description = "Whether to create Glue connection"
  type        = bool
  default     = false
}

variable "connection_name" {
  description = "The name of the connection"
  type        = string
  default     = null
}

variable "connection_description" {
  description = "Description of the connection"
  type        = string
  default     = null
}

variable "connection_type" {
  description = "The type of the connection"
  type        = string
  default     = "JDBC"
}

variable "connection_match_criteria" {
  description = "A list of criteria that can be used in selecting this connection"
  type        = list(string)
  default     = []
}

variable "connection_properties" {
  description = "A map of key-value pairs used as parameters for this connection"
  type        = map(string)
  default     = {}
}

variable "connection_physical_connection_requirements" {
  description = "A map of physical connection requirements"
  type = object({
    availability_zone      = optional(string)
    security_group_id_list = optional(list(string))
    subnet_id              = optional(string)
  })
  default = null
}

# Security Configuration Variables
variable "create_security_config" {
  description = "Whether to create Glue security configuration"
  type        = bool
  default     = false
}

variable "security_configuration_name" {
  description = "Name of the security configuration"
  type        = string
  default     = null
}

variable "security_configuration_cloudwatch_encryption" {
  description = "A cloudwatch_encryption block"
  type = object({
    cloudwatch_encryption_mode = string
    kms_key_arn                = optional(string)
  })
  default = null
}

variable "security_configuration_job_bookmarks_encryption" {
  description = "A job_bookmarks_encryption block"
  type = object({
    job_bookmarks_encryption_mode = string
    kms_key_arn                   = optional(string)
  })
  default = null
}

variable "security_configuration_s3_encryption" {
  description = "A s3_encryption block"
  type = object({
    s3_encryption_mode = string
    kms_key_arn        = optional(string)
  })
  default = null
}

# Dev Endpoint Variables
variable "create_dev_endpoint" {
  description = "Whether to create Glue dev endpoint"
  type        = bool
  default     = false
}

variable "dev_endpoint_name" {
  description = "The name of this endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_role_arn" {
  description = "The IAM role for this endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_glue_version" {
  description = "Specifies the versions of Python and Apache Spark to use"
  type        = string
  default     = null
}

variable "dev_endpoint_number_of_nodes" {
  description = "The number of AWS Glue Data Processing Units (DPUs) to allocate to this endpoint"
  type        = number
  default     = null
}

variable "dev_endpoint_number_of_workers" {
  description = "The number of workers of a defined worker_type that are allocated to this endpoint"
  type        = number
  default     = null
}

variable "dev_endpoint_worker_type" {
  description = "The type of predefined worker that is allocated to this endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_public_key" {
  description = "The public key to be used by this endpoint for authentication"
  type        = string
  default     = null
}

variable "dev_endpoint_public_keys" {
  description = "A list of public keys to be used by this endpoint for authentication"
  type        = list(string)
  default     = []
}

variable "dev_endpoint_security_configuration" {
  description = "The name of the Security Configuration structure to be used with this endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_security_group_ids" {
  description = "Security group IDs for the security groups to be used by this endpoint"
  type        = list(string)
  default     = []
}

variable "dev_endpoint_subnet_id" {
  description = "The subnet ID for the new endpoint to use"
  type        = string
  default     = null
}

variable "dev_endpoint_extra_python_libs_s3_path" {
  description = "Path to one or more Python libraries in an S3 bucket that should be loaded in your endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_extra_jars_s3_path" {
  description = "Path to one or more Java Jars in an S3 bucket that should be loaded in your endpoint"
  type        = string
  default     = null
}

variable "dev_endpoint_arguments" {
  description = "A map of arguments used to configure the endpoint"
  type        = map(string)
  default     = {}
}

# ML Transform Variables
variable "create_ml_transform" {
  description = "Whether to create Glue ML transform"
  type        = bool
  default     = false
}

variable "ml_transform_name" {
  description = "The name you assign to this ML Transform"
  type        = string
  default     = null
}

variable "ml_transform_description" {
  description = "Description of the ML transform"
  type        = string
  default     = null
}

variable "ml_transform_glue_version" {
  description = "The version of glue to use"
  type        = string
  default     = null
}

variable "ml_transform_max_capacity" {
  description = "The number of AWS Glue data processing units (DPUs) that are allocated to task runs for this transform"
  type        = number
  default     = null
}

variable "ml_transform_max_retries" {
  description = "The maximum number of times to retry this ML transform if it fails"
  type        = number
  default     = null
}

variable "ml_transform_role_arn" {
  description = "The ARN of the IAM role associated with this ML transform"
  type        = string
  default     = null
}

variable "ml_transform_timeout" {
  description = "The ML transform timeout in minutes"
  type        = number
  default     = null
}

variable "ml_transform_worker_type" {
  description = "The type of predefined worker that is allocated when this transform runs"
  type        = string
  default     = null
}

variable "ml_transform_number_of_workers" {
  description = "The number of workers of a defined workerType that are allocated when this transform runs"
  type        = number
  default     = null
}

variable "ml_transform_input_database_name" {
  description = "A database name in the AWS Glue Data Catalog"
  type        = string
  default     = null
}

variable "ml_transform_input_table_name" {
  description = "A table name in the AWS Glue Data Catalog"
  type        = string
  default     = null
}

variable "ml_transform_input_connection_name" {
  description = "A connection name in the AWS Glue Data Catalog"
  type        = string
  default     = null
}

variable "ml_transform_input_additional_options" {
  description = "Additional options for the table"
  type        = map(string)
  default     = {}
}

variable "ml_transform_parameters_transform_type" {
  description = "The type of machine learning transform"
  type        = string
  default     = "FIND_MATCHES"
}

variable "ml_transform_parameters_find_matches" {
  description = "The parameters for the find matches algorithm"
  type = object({
    primary_key_column_name   = optional(string)
    precision_recall_tradeoff = optional(number)
    accuracy_cost_tradeoff    = optional(number)
    enforce_provided_labels   = optional(bool)
  })
  default = null
}

# Workflow Variables
variable "create_workflow" {
  description = "Whether to create Glue workflow"
  type        = bool
  default     = false
}

variable "workflow_name" {
  description = "The name you assign to this workflow"
  type        = string
  default     = null
}

variable "workflow_description" {
  description = "Description of the workflow"
  type        = string
  default     = null
}

variable "workflow_default_run_properties" {
  description = "A map of default run properties for this workflow"
  type        = map(string)
  default     = {}
}

variable "workflow_max_concurrent_runs" {
  description = "Prevents exceeding the maximum number of concurrent runs of any of the component jobs"
  type        = number
  default     = null
}

# Registry Variables
variable "create_registry" {
  description = "Whether to create Glue registry"
  type        = bool
  default     = false
}

variable "registry_name" {
  description = "The name of the registry"
  type        = string
  default     = null
}

variable "registry_description" {
  description = "A description of the registry"
  type        = string
  default     = null
}

# Schema Variables
variable "create_schema" {
  description = "Whether to create Glue schema"
  type        = bool
  default     = false
}

variable "schema_name" {
  description = "The name of the schema"
  type        = string
  default     = null
}

variable "schema_registry_arn" {
  description = "The ARN of the Glue registry"
  type        = string
  default     = null
}

variable "schema_data_format" {
  description = "The data format of the schema definition"
  type        = string
  default     = "AVRO"
}

variable "schema_compatibility" {
  description = "The compatibility mode of the schema"
  type        = string
  default     = "BACKWARD"
}

variable "schema_definition" {
  description = "The schema definition using the data_format setting for schema_name"
  type        = string
  default     = null
}

variable "schema_description" {
  description = "A description of the schema"
  type        = string
  default     = null
}

# Partition Variables
variable "create_partition" {
  description = "Whether to create Glue partition"
  type        = bool
  default     = false
}

variable "partition_database_name" {
  description = "Name of the metadata database where the table metadata resides"
  type        = string
  default     = null
}

variable "partition_table_name" {
  description = "Name of the table"
  type        = string
  default     = null
}

variable "partition_values" {
  description = "The values that define the partition"
  type        = list(string)
  default     = []
}

variable "partition_parameters" {
  description = "Properties associated with this partition"
  type        = map(string)
  default     = {}
}

variable "partition_storage_descriptor" {
  description = "A storage descriptor object containing information about the physical storage of this partition"
  type = object({
    bucket_columns            = optional(list(string))
    compressed                = optional(bool)
    input_format              = optional(string)
    location                  = optional(string)
    number_of_buckets         = optional(number)
    output_format             = optional(string)
    parameters                = optional(map(string))
    stored_as_sub_directories = optional(bool)
    columns = list(object({
      name    = string
      type    = optional(string)
      comment = optional(string)
    }))
    ser_de_info = optional(object({
      name                  = optional(string)
      parameters            = optional(map(string))
      serialization_library = optional(string)
    }))
    sort_columns = optional(list(object({
      column     = string
      sort_order = number
    })))
    skewed_info = optional(object({
      skewed_column_names               = optional(list(string))
      skewed_column_value_location_maps = optional(map(string))
      skewed_column_values              = optional(list(string))
    }))
  })
  default = null
}

# User Defined Function Variables
variable "create_user_defined_function" {
  description = "Whether to create Glue user defined function"
  type        = bool
  default     = false
}

variable "user_defined_function_name" {
  description = "The name of the function"
  type        = string
  default     = null
}

variable "user_defined_function_database_name" {
  description = "The name of the Database in the AWS Glue Data Catalog in which the function resides"
  type        = string
  default     = null
}

variable "user_defined_function_class_name" {
  description = "The Java class that contains the function code"
  type        = string
  default     = null
}

variable "user_defined_function_owner_name" {
  description = "The owner of the function"
  type        = string
  default     = null
}

variable "user_defined_function_owner_type" {
  description = "The owner type"
  type        = string
  default     = "USER"
}

variable "user_defined_function_resource_uris" {
  description = "The resource URIs for the function"
  type = list(object({
    resource_type = string
    uri           = string
  }))
  default = []
}