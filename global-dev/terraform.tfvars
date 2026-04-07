environment         = "dev-v2"
location            = "eastus"

rg_network          = "rg-kiewit-dev-network-v2"
rg_storage          = "rg-kiewit-dev-storage-v2"
rg_databricks       = "rg-kiewit-dev-databricks-v2"

# Dev gets a smaller IP range
vnet_cidr           = "10.1.0.0/16"  
public_subnet_cidr  = "10.1.1.0/24"
private_subnet_cidr = "10.1.2.0/24"