locals {
  create_catalog_database = var.create_catalog_database
  create_catalog_table    = var.create_catalog_table
  create_job              = var.create_job
  create_trigger          = var.create_trigger
  create_crawler          = var.create_crawler
  create_connection       = var.create_connection
  create_security_config  = var.create_security_config
  create_dev_endpoint     = var.create_dev_endpoint
  create_ml_transform     = var.create_ml_transform
  create_workflow         = var.create_workflow
  create_registry         = var.create_registry
  create_schema           = var.create_schema
  create_partition        = var.create_partition
  create_user_defined_function = var.create_user_defined_function
}

# Glue Catalog Database
resource "aws_glue_catalog_database" "this" {
  count = local.create_catalog_database ? 1 : 0

  name         = var.catalog_database_name
  description  = var.catalog_database_description
  catalog_id   = var.catalog_id
  location_uri = var.catalog_database_location_uri
  parameters   = var.catalog_database_parameters

  dynamic "create_table_default_permission" {
    for_each = var.catalog_database_create_table_default_permission
    content {
      permissions = create_table_default_permission.value.permissions
      principal   = create_table_default_permission.value.principal
    }
  }

  dynamic "target_database" {
    for_each = var.catalog_database_target_database != null ? [var.catalog_database_target_database] : []
    content {
      catalog_id    = target_database.value.catalog_id
      database_name = target_database.value.database_name
      region        = target_database.value.region
    }
  }

  tags = var.tags
}

# Glue Catalog Table
resource "aws_glue_catalog_table" "this" {
  count = local.create_catalog_table ? 1 : 0

  name               = var.catalog_table_name
  database_name      = local.create_catalog_database ? aws_glue_catalog_database.this[0].name : var.catalog_table_database_name
  catalog_id         = var.catalog_id
  description        = var.catalog_table_description
  owner              = var.catalog_table_owner
  parameters         = var.catalog_table_parameters
  retention          = var.catalog_table_retention
  table_type         = var.catalog_table_type
  view_expanded_text = var.catalog_table_view_expanded_text
  view_original_text = var.catalog_table_view_original_text

  dynamic "partition_keys" {
    for_each = var.catalog_table_partition_keys
    content {
      name    = partition_keys.value.name
      type    = partition_keys.value.type
      comment = partition_keys.value.comment
    }
  }

  dynamic "storage_descriptor" {
    for_each = var.catalog_table_storage_descriptor != null ? [var.catalog_table_storage_descriptor] : []
    content {
      bucket_columns            = storage_descriptor.value.bucket_columns
      compressed                = storage_descriptor.value.compressed
      input_format              = storage_descriptor.value.input_format
      location                  = storage_descriptor.value.location
      number_of_buckets         = storage_descriptor.value.number_of_buckets
      output_format             = storage_descriptor.value.output_format
      parameters                = storage_descriptor.value.parameters
      stored_as_sub_directories = storage_descriptor.value.stored_as_sub_directories

      dynamic "columns" {
        for_each = storage_descriptor.value.columns
        content {
          name    = columns.value.name
          type    = columns.value.type
          comment = columns.value.comment
        }
      }

      dynamic "ser_de_info" {
        for_each = storage_descriptor.value.ser_de_info != null ? [storage_descriptor.value.ser_de_info] : []
        content {
          name                  = ser_de_info.value.name
          parameters            = ser_de_info.value.parameters
          serialization_library = ser_de_info.value.serialization_library
        }
      }

      dynamic "sort_columns" {
        for_each = storage_descriptor.value.sort_columns
        content {
          column     = sort_columns.value.column
          sort_order = sort_columns.value.sort_order
        }
      }

      dynamic "skewed_info" {
        for_each = storage_descriptor.value.skewed_info != null ? [storage_descriptor.value.skewed_info] : []
        content {
          skewed_column_names               = skewed_info.value.skewed_column_names
          skewed_column_value_location_maps = skewed_info.value.skewed_column_value_location_maps
          skewed_column_values              = skewed_info.value.skewed_column_values
        }
      }
    }
  }

  dynamic "target_table" {
    for_each = var.catalog_table_target_table != null ? [var.catalog_table_target_table] : []
    content {
      catalog_id    = target_table.value.catalog_id
      database_name = target_table.value.database_name
      name          = target_table.value.name
      region        = target_table.value.region
    }
  }

  dynamic "open_table_format_input" {
    for_each = var.catalog_table_open_table_format_input != null ? [var.catalog_table_open_table_format_input] : []
    content {
      dynamic "iceberg_input" {
        for_each = open_table_format_input.value.iceberg_input != null ? [open_table_format_input.value.iceberg_input] : []
        content {
          metadata_operation = iceberg_input.value.metadata_operation
          version            = iceberg_input.value.version
        }
      }
    }
  }
}

# Glue Job
resource "aws_glue_job" "this" {
  count = local.create_job ? 1 : 0

  name                   = var.job_name
  description            = var.job_description
  role_arn               = var.job_role_arn
  glue_version           = var.job_glue_version
  max_capacity           = var.job_max_capacity
  max_retries            = var.job_max_retries
  timeout                = var.job_timeout
  security_configuration = local.create_security_config ? aws_glue_security_configuration.this[0].name : var.job_security_configuration
  worker_type            = var.job_worker_type
  number_of_workers      = var.job_number_of_workers
  execution_class        = var.job_execution_class
  maintenance_window     = var.job_maintenance_window

  command {
    script_location = var.job_command_script_location
    name            = var.job_command_name
    python_version  = var.job_command_python_version
    runtime         = var.job_command_runtime
  }

  default_arguments = var.job_default_arguments

  dynamic "execution_property" {
    for_each = var.job_execution_property != null ? [var.job_execution_property] : []
    content {
      max_concurrent_runs = execution_property.value.max_concurrent_runs
    }
  }

  dynamic "notification_property" {
    for_each = var.job_notification_property != null ? [var.job_notification_property] : []
    content {
      notify_delay_after = notification_property.value.notify_delay_after
    }
  }

  non_overridable_arguments = var.job_non_overridable_arguments

  tags = var.tags
}

# Glue Trigger
resource "aws_glue_trigger" "this" {
  count = local.create_trigger ? 1 : 0

  name         = var.trigger_name
  description  = var.trigger_description
  enabled      = var.trigger_enabled
  schedule     = var.trigger_schedule
  type         = var.trigger_type
  workflow_name = local.create_workflow ? aws_glue_workflow.this[0].name : var.trigger_workflow_name
  start_on_creation = var.trigger_start_on_creation
  event_batching_condition {
    batch_size   = var.trigger_event_batching_condition_batch_size
    batch_window = var.trigger_event_batching_condition_batch_window
  }

  dynamic "actions" {
    for_each = var.trigger_actions
    content {
      job_name               = actions.value.job_name
      arguments              = actions.value.arguments
      timeout                = actions.value.timeout
      security_configuration = actions.value.security_configuration
      crawler_name           = actions.value.crawler_name

      dynamic "notification_property" {
        for_each = actions.value.notification_property != null ? [actions.value.notification_property] : []
        content {
          notify_delay_after = notification_property.value.notify_delay_after
        }
      }
    }
  }

  dynamic "predicate" {
    for_each = var.trigger_predicate != null ? [var.trigger_predicate] : []
    content {
      logical = predicate.value.logical

      dynamic "conditions" {
        for_each = predicate.value.conditions
        content {
          job_name         = conditions.value.job_name
          logical_operator = conditions.value.logical_operator
          state            = conditions.value.state
          crawler_name     = conditions.value.crawler_name
          crawl_state      = conditions.value.crawl_state
        }
      }
    }
  }

  tags = var.tags
}

# Glue Crawler
resource "aws_glue_crawler" "this" {
  count = local.create_crawler ? 1 : 0

  database_name = local.create_catalog_database ? aws_glue_catalog_database.this[0].name : var.crawler_database_name
  name          = var.crawler_name
  role          = var.crawler_role
  description   = var.crawler_description
  classifiers   = var.crawler_classifiers
  configuration = var.crawler_configuration
  schedule      = var.crawler_schedule
  security_configuration = local.create_security_config ? aws_glue_security_configuration.this[0].name : var.crawler_security_configuration
  table_prefix  = var.crawler_table_prefix

  dynamic "s3_target" {
    for_each = var.crawler_s3_targets
    content {
      path                = s3_target.value.path
      connection_name     = s3_target.value.connection_name
      exclusions          = s3_target.value.exclusions
      sample_size         = s3_target.value.sample_size
      event_queue_arn     = s3_target.value.event_queue_arn
      dlq_event_queue_arn = s3_target.value.dlq_event_queue_arn
    }
  }

  dynamic "jdbc_target" {
    for_each = var.crawler_jdbc_targets
    content {
      connection_name = jdbc_target.value.connection_name
      path            = jdbc_target.value.path
      exclusions      = jdbc_target.value.exclusions
      enable_additional_metadata = jdbc_target.value.enable_additional_metadata
    }
  }

  dynamic "mongodb_target" {
    for_each = var.crawler_mongodb_targets
    content {
      connection_name = mongodb_target.value.connection_name
      path            = mongodb_target.value.path
      scan_all        = mongodb_target.value.scan_all
    }
  }

  dynamic "dynamodb_target" {
    for_each = var.crawler_dynamodb_targets
    content {
      path      = dynamodb_target.value.path
      scan_all  = dynamodb_target.value.scan_all
      scan_rate = dynamodb_target.value.scan_rate
    }
  }

  dynamic "catalog_target" {
    for_each = var.crawler_catalog_targets
    content {
      database_name = catalog_target.value.database_name
      tables        = catalog_target.value.tables
      connection_name = catalog_target.value.connection_name
      event_queue_arn = catalog_target.value.event_queue_arn
      dlq_event_queue_arn = catalog_target.value.dlq_event_queue_arn
    }
  }

  dynamic "delta_target" {
    for_each = var.crawler_delta_targets
    content {
      delta_tables    = delta_target.value.delta_tables
      connection_name = delta_target.value.connection_name
      write_manifest  = delta_target.value.write_manifest
      create_native_delta_table = delta_target.value.create_native_delta_table
    }
  }

  dynamic "hudi_target" {
    for_each = var.crawler_hudi_targets
    content {
      paths                     = hudi_target.value.paths
      connection_name           = hudi_target.value.connection_name
      exclusions                = hudi_target.value.exclusions
      maximum_traversal_depth   = hudi_target.value.maximum_traversal_depth
    }
  }

  dynamic "iceberg_target" {
    for_each = var.crawler_iceberg_targets
    content {
      paths           = iceberg_target.value.paths
      connection_name = iceberg_target.value.connection_name
      exclusions      = iceberg_target.value.exclusions
      maximum_traversal_depth = iceberg_target.value.maximum_traversal_depth
    }
  }

  dynamic "schema_change_policy" {
    for_each = var.crawler_schema_change_policy != null ? [var.crawler_schema_change_policy] : []
    content {
      delete_behavior = schema_change_policy.value.delete_behavior
      update_behavior = schema_change_policy.value.update_behavior
    }
  }

  dynamic "lineage_configuration" {
    for_each = var.crawler_lineage_configuration != null ? [var.crawler_lineage_configuration] : []
    content {
      crawler_lineage_settings = lineage_configuration.value.crawler_lineage_settings
    }
  }

  dynamic "recrawl_policy" {
    for_each = var.crawler_recrawl_policy != null ? [var.crawler_recrawl_policy] : []
    content {
      recrawl_behavior = recrawl_policy.value.recrawl_behavior
    }
  }

  dynamic "lake_formation_configuration" {
    for_each = var.crawler_lake_formation_configuration != null ? [var.crawler_lake_formation_configuration] : []
    content {
      account_id                     = lake_formation_configuration.value.account_id
      use_lake_formation_credentials = lake_formation_configuration.value.use_lake_formation_credentials
    }
  }

  tags = var.tags
}

# Glue Connection
resource "aws_glue_connection" "this" {
  count = local.create_connection ? 1 : 0

  name            = var.connection_name
  description     = var.connection_description
  connection_type = var.connection_type
  match_criteria  = var.connection_match_criteria

  connection_properties = var.connection_properties

  dynamic "physical_connection_requirements" {
    for_each = var.connection_physical_connection_requirements != null ? [var.connection_physical_connection_requirements] : []
    content {
      availability_zone      = physical_connection_requirements.value.availability_zone
      security_group_id_list = physical_connection_requirements.value.security_group_id_list
      subnet_id              = physical_connection_requirements.value.subnet_id
    }
  }

  catalog_id = var.catalog_id
  tags       = var.tags
}

# Glue Security Configuration
resource "aws_glue_security_configuration" "this" {
  count = local.create_security_config ? 1 : 0

  name = var.security_configuration_name

  encryption_configuration {
    dynamic "cloudwatch_encryption" {
      for_each = var.security_configuration_cloudwatch_encryption != null ? [var.security_configuration_cloudwatch_encryption] : []
      content {
        cloudwatch_encryption_mode = cloudwatch_encryption.value.cloudwatch_encryption_mode
        kms_key_arn                = cloudwatch_encryption.value.kms_key_arn
      }
    }

    dynamic "job_bookmarks_encryption" {
      for_each = var.security_configuration_job_bookmarks_encryption != null ? [var.security_configuration_job_bookmarks_encryption] : []
      content {
        job_bookmarks_encryption_mode = job_bookmarks_encryption.value.job_bookmarks_encryption_mode
        kms_key_arn                   = job_bookmarks_encryption.value.kms_key_arn
      }
    }

    dynamic "s3_encryption" {
      for_each = var.security_configuration_s3_encryption != null ? [var.security_configuration_s3_encryption] : []
      content {
        s3_encryption_mode = s3_encryption.value.s3_encryption_mode
        kms_key_arn        = s3_encryption.value.kms_key_arn
      }
    }
  }
}

# Glue Dev Endpoint
resource "aws_glue_dev_endpoint" "this" {
  count = local.create_dev_endpoint ? 1 : 0

  name                         = var.dev_endpoint_name
  role_arn                     = var.dev_endpoint_role_arn
  glue_version                 = var.dev_endpoint_glue_version
  number_of_nodes              = var.dev_endpoint_number_of_nodes
  number_of_workers            = var.dev_endpoint_number_of_workers
  worker_type                  = var.dev_endpoint_worker_type
  public_key                   = var.dev_endpoint_public_key
  public_keys                  = var.dev_endpoint_public_keys
  security_configuration       = local.create_security_config ? aws_glue_security_configuration.this[0].name : var.dev_endpoint_security_configuration
  security_group_ids           = var.dev_endpoint_security_group_ids
  subnet_id                    = var.dev_endpoint_subnet_id
  extra_python_libs_s3_path    = var.dev_endpoint_extra_python_libs_s3_path
  extra_jars_s3_path           = var.dev_endpoint_extra_jars_s3_path
  arguments                    = var.dev_endpoint_arguments

  tags = var.tags
}

# Glue ML Transform
resource "aws_glue_ml_transform" "this" {
  count = local.create_ml_transform ? 1 : 0

  name         = var.ml_transform_name
  description  = var.ml_transform_description
  glue_version = var.ml_transform_glue_version
  max_capacity = var.ml_transform_max_capacity
  max_retries  = var.ml_transform_max_retries
  role_arn     = var.ml_transform_role_arn
  timeout      = var.ml_transform_timeout
  worker_type  = var.ml_transform_worker_type
  number_of_workers = var.ml_transform_number_of_workers

  input_record_tables {
    database_name = local.create_catalog_database ? aws_glue_catalog_database.this[0].name : var.ml_transform_input_database_name
    table_name    = local.create_catalog_table ? aws_glue_catalog_table.this[0].name : var.ml_transform_input_table_name
    catalog_id    = var.catalog_id
    connection_name = var.ml_transform_input_connection_name
    additional_options = var.ml_transform_input_additional_options
  }

  parameters {
    transform_type = var.ml_transform_parameters_transform_type

    dynamic "find_matches_parameters" {
      for_each = var.ml_transform_parameters_find_matches != null ? [var.ml_transform_parameters_find_matches] : []
      content {
        primary_key_column_name    = find_matches_parameters.value.primary_key_column_name
        precision_recall_tradeoff  = find_matches_parameters.value.precision_recall_tradeoff
        accuracy_cost_tradeoff     = find_matches_parameters.value.accuracy_cost_tradeoff
        enforce_provided_labels    = find_matches_parameters.value.enforce_provided_labels
      }
    }
  }

  tags = var.tags
}

# Glue Workflow
resource "aws_glue_workflow" "this" {
  count = local.create_workflow ? 1 : 0

  name                    = var.workflow_name
  description             = var.workflow_description
  default_run_properties  = var.workflow_default_run_properties
  max_concurrent_runs     = var.workflow_max_concurrent_runs

  tags = var.tags
}

# Glue Registry
resource "aws_glue_registry" "this" {
  count = local.create_registry ? 1 : 0

  registry_name = var.registry_name
  description   = var.registry_description

  tags = var.tags
}

# Glue Schema
resource "aws_glue_schema" "this" {
  count = local.create_schema ? 1 : 0

  schema_name       = var.schema_name
  registry_arn      = local.create_registry ? aws_glue_registry.this[0].arn : var.schema_registry_arn
  data_format       = var.schema_data_format
  compatibility     = var.schema_compatibility
  schema_definition = var.schema_definition
  description       = var.schema_description

  tags = var.tags
}

# Glue Partition
resource "aws_glue_partition" "this" {
  count = local.create_partition ? 1 : 0

  database_name    = local.create_catalog_database ? aws_glue_catalog_database.this[0].name : var.partition_database_name
  table_name       = local.create_catalog_table ? aws_glue_catalog_table.this[0].name : var.partition_table_name
  partition_values = var.partition_values
  catalog_id       = var.catalog_id
  parameters       = var.partition_parameters

  dynamic "storage_descriptor" {
    for_each = var.partition_storage_descriptor != null ? [var.partition_storage_descriptor] : []
    content {
      bucket_columns            = storage_descriptor.value.bucket_columns
      compressed                = storage_descriptor.value.compressed
      input_format              = storage_descriptor.value.input_format
      location                  = storage_descriptor.value.location
      number_of_buckets         = storage_descriptor.value.number_of_buckets
      output_format             = storage_descriptor.value.output_format
      parameters                = storage_descriptor.value.parameters
      stored_as_sub_directories = storage_descriptor.value.stored_as_sub_directories

      dynamic "columns" {
        for_each = storage_descriptor.value.columns
        content {
          name    = columns.value.name
          type    = columns.value.type
          comment = columns.value.comment
        }
      }

      dynamic "ser_de_info" {
        for_each = storage_descriptor.value.ser_de_info != null ? [storage_descriptor.value.ser_de_info] : []
        content {
          name                  = ser_de_info.value.name
          parameters            = ser_de_info.value.parameters
          serialization_library = ser_de_info.value.serialization_library
        }
      }

      dynamic "sort_columns" {
        for_each = storage_descriptor.value.sort_columns
        content {
          column     = sort_columns.value.column
          sort_order = sort_columns.value.sort_order
        }
      }

      dynamic "skewed_info" {
        for_each = storage_descriptor.value.skewed_info != null ? [storage_descriptor.value.skewed_info] : []
        content {
          skewed_column_names               = skewed_info.value.skewed_column_names
          skewed_column_value_location_maps = skewed_info.value.skewed_column_value_location_maps
          skewed_column_values              = skewed_info.value.skewed_column_values
        }
      }
    }
  }
}

# Glue User Defined Function
resource "aws_glue_user_defined_function" "this" {
  count = local.create_user_defined_function ? 1 : 0

  name          = var.user_defined_function_name
  database_name = local.create_catalog_database ? aws_glue_catalog_database.this[0].name : var.user_defined_function_database_name
  catalog_id    = var.catalog_id
  class_name    = var.user_defined_function_class_name
  owner_name    = var.user_defined_function_owner_name
  owner_type    = var.user_defined_function_owner_type

  dynamic "resource_uris" {
    for_each = var.user_defined_function_resource_uris
    content {
      resource_type = resource_uris.value.resource_type
      uri           = resource_uris.value.uri
    }
  }
}