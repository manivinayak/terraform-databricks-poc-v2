environment   = "prod"
project_id    = "kiewit-1"
rg_databricks = "rg-kiewit-prod-databricks" # Connects to the PROD workspace

sql_warehouses = {
  "kiewit-1-bi-reporting" = { cluster_size = "Medium", auto_stop_mins = 15, max_num_clusters = 3 } # Bigger for prod users!
}

databricks_clusters = {
  "poc-minimal-cluster" = {
    spark_version           = "14.3.x-scala2.12"
    node_type_id            = "Standard_D4s_v3" # 4 vCPUs
    num_workers             = 1                 # Driver + 1 Worker = 8 vCPUs Total
    autotermination_minutes = 15
  }
}