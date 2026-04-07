# 1. Bucket for SQL Warehouses
variable "sql_warehouses" {
  description = "Configurations for Serverless SQL Warehouses"
  type = map(object({
    cluster_size     = string
    auto_stop_mins   = number
    max_num_clusters = number
  }))
  default = {}
}

# 2. Bucket for All-Purpose Compute Clusters
variable "databricks_clusters" {
  description = "Configurations for All-Purpose Interactive Clusters"
  type = map(object({
    spark_version           = string
    node_type_id            = string
    num_workers             = number
    autotermination_minutes = number
  }))
  default = {}
}