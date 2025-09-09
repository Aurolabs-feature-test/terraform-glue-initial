provider "aws" {
  region = "ap-south-1"
}

# Data catalog example with database, table, and crawler
module "glue_catalog" {
  source = "../../"

  # Create database
  create_catalog_database      = true
  catalog_database_name        = "ecommerce_db"
  catalog_database_description = "E-commerce data warehouse database"

  # Create table
  create_catalog_table     = true
  catalog_table_name       = "orders"
  catalog_table_description = "Customer orders table"
  catalog_table_storage_descriptor = {
    location      = "s3://my-ecommerce-data/orders/"
    input_format  = "org.apache.hadoop.mapred.TextInputFormat"
    output_format = "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat"
    compressed    = false
    columns = [
      {
        name    = "order_id"
        type    = "string"
        comment = "Unique order identifier"
      },
      {
        name    = "customer_id"
        type    = "string"
        comment = "Customer identifier"
      },
      {
        name    = "order_date"
        type    = "date"
        comment = "Date when order was placed"
      },
      {
        name    = "total_amount"
        type    = "decimal(10,2)"
        comment = "Total order amount"
      },
      {
        name    = "status"
        type    = "string"
        comment = "Order status"
      }
    ]
    ser_de_info = {
      serialization_library = "org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe"
      parameters = {
        "field.delim"          = ","
        "skip.header.line.count" = "1"
      }
    }
  }
  catalog_table_partition_keys = [
    {
      name    = "year"
      type    = "string"
      comment = "Year partition"
    },
    {
      name    = "month"
      type    = "string"
      comment = "Month partition"
    }
  ]

  # Create crawler
  create_crawler      = true
  crawler_name        = "ecommerce-crawler"
  crawler_description = "Crawler for e-commerce data"
  crawler_role        = var.crawler_role_arn
  crawler_s3_targets = [
    {
      path = "s3://my-ecommerce-data/orders/"
    },
    {
      path = "s3://my-ecommerce-data/customers/"
    }
  ]
  crawler_schema_change_policy = {
    delete_behavior = "LOG"
    update_behavior = "UPDATE_IN_DATABASE"
  }

  tags = {
    Environment = "production"
    Domain      = "ecommerce"
    Team        = "data-engineering"
  }
}