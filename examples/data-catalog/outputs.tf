output "database_name" {
  description = "Name of the created Glue database"
  value       = module.glue_catalog.glue_catalog_database_name
}

output "table_name" {
  description = "Name of the created Glue table"
  value       = module.glue_catalog.glue_catalog_table_name
}

output "crawler_name" {
  description = "Name of the created Glue crawler"
  value       = module.glue_catalog.glue_crawler_name
}