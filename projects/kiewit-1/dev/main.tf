# 1. DISCOVERY: Find the workspace created by the global-int team in the specific RG
data "azurerm_databricks_workspace" "this" {
  name                = "kiewit-${var.environment}-workspace"
  resource_group_name = var.rg_databricks
}

# 2. PROVIDER: Authenticate to the specific workspace
provider "databricks" {
  host = data.azurerm_databricks_workspace.this.workspace_url
}

# Going forward, you can add project-specific Databricks resources here 
# (e.g., Databricks Clusters, SQL Warehouses, Job definitions)