rg_databricks = "rg-kiewit-dev-databricks"
environment   = "dev"

# --- THE 5 SERVERLESS SQL WAREHOUSES ---
sql_warehouses = {
  "bi-reporting"    = { cluster_size = "Small", auto_stop_mins = 10, max_num_clusters = 2 }
  "data-science"    = { cluster_size = "Large", auto_stop_mins = 15, max_num_clusters = 1 }
  "ad-hoc-analysts" = { cluster_size = "2X-Small", auto_stop_mins = 5, max_num_clusters = 1 }
  "marketing-bi"    = { cluster_size = "Small", auto_stop_mins = 10, max_num_clusters = 1 }
  "finance-bi"      = { cluster_size = "Medium", auto_stop_mins = 10, max_num_clusters = 2 }
}

# --- THE 2 DATABRICKS COMPUTE CLUSTERS ---
databricks_clusters = {
  "de-general-cluster" = {
    spark_version           = "14.3.x-scala2.12"
    node_type_id            = "Standard_DS3_v2" # 4 cores
    num_workers             = 1                 # 1 worker + 1 driver = 8 total cores
    autotermination_minutes = 30
  }
}