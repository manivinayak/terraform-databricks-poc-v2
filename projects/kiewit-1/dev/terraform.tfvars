environment   = "dev"
project_id    = "kiewit-1"
rg_databricks = "rg-kiewit-dev-databricks" # Connects to the DEV workspace

sql_warehouses = {
  "kiewit-1-bi-reporting"    = { cluster_size = "Small", auto_stop_mins = 10, max_num_clusters = 2 }
  "kiewit-1-data-science"    = { cluster_size = "Large", auto_stop_mins = 15, max_num_clusters = 1 }
  
}
databricks_clusters = {
  "poc-minimal-cluster" = {
    spark_version           = "14.3.x-scala2.12"
    node_type_id            = "Standard_DS3_v2" # Uses 4 cores per VM
    num_workers             = 1                 # 1 Worker + 1 Driver = 8 Cores Total
    autotermination_minutes = 15                # Aggressive shutdown to save free credits!
  }
}