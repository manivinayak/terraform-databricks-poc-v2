# The 3 Logical Resource Groups
rg_network    = "rg-kiewit-dev-network"
rg_storage    = "rg-kiewit-dev-storage"
rg_databricks = "rg-kiewit-dev-databricks"

location      = "eastus"
environment   = "dev"

# Networking CIDR Ranges
vnet_cidr           = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"