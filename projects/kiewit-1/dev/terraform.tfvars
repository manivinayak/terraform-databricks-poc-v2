rg_databricks = "rg-kiewit-dev-databricks"
environment   = "dev"

# --- NEW: Define your Serverless SQL Warehouses here ---
sql_warehouses = {
  "bi-reporting" = {
    cluster_size     = "Small"
    auto_stop_mins   = 10
    max_num_clusters = 2
  },
  "data-science" = {
    cluster_size     = "Large"
    auto_stop_mins   = 15
    max_num_clusters = 1
  },
  "ad-hoc-analysts" = {
    cluster_size     = "2X-Small"
    auto_stop_mins   = 5
    max_num_clusters = 1
  }
}