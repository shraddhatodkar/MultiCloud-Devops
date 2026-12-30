# Azure CLI Commands Cheat Sheet

1. **Azure CLI Basic Commands**
  # Command	                                                        Purpose
az version	                     ➜                          Check Azure CLI version
az login	                       ➜                          Login to Azure
az logout	                       ➜                          Logout from Azure
az account show	                 ➜                          Display current account
az account list          	       ➜                          List all subscriptions
az account clear                 ➜                          Clear cached account information
"az account set --subscription ""SUBSCRIPTION_ID"""	 ➜      Select subscription


2. **Tenant Commands**
# Command	                                                              Purpose
az account tenant list	                 ➜                  List available tenants
az login --tenant TENANT_ID	             ➜                  Login to a specific tenant
az account show --query tenantId -o tsv	 ➜                  Display current Tenant ID


3. **Resource Group Commands**
# Command	                                                                        Purpose
az group list --output table	                             ➜                   List all resource groups
az group create --name shraddha-rg --location centralindia ➜	               Create resource group
az group show --name shraddha-rg	                         ➜                   Display resource group details
az group exists --name shraddha-rg	                       ➜                   Check whether group exists
az group update --name shraddha-rg --set tags.Owner=Shraddha    ➜              Add or update a tag
az group delete --name shraddha-rg	                       ➜                   Delete resource group
az group delete --name shraddha-rg --yes	                 ➜                   Delete without confirmation
az group export --name shraddha-rg	                       ➜                   Export resource group template


4. **Resource Management Commands**
# Command	                                                                               Purpose
az resource list --output table	                          ➜                    List resources
az resource show --ids RESOURCE_ID	                      ➜                    Display resource details
az resource delete --ids RESOURCE_ID	                    ➜                    Delete a resource
az resource move --destination-group NEW_RG --ids RESOURCE_ID	➜              Move resource to another group
az resource tag --ids RESOURCE_ID --tags Owner=Shraddha	  ➜                    Add resource tags


# Azure CLI Commands

 Sr. No.             **Command**                                                       **Purpose** 

| 1 |                `az version`                                           ➜    | Check Azure CLI version |
| 2 |                `az login`                                             ➜    | Login to Azure |
| 3 |                `az logout`                                            ➜    | Logout from Azure |
| 4 |                `az account show`                                      ➜    | Display current account |
| 5 |                `az account list`                                      ➜    | List all subscriptions |
| 6 |                `az account clear`                                     ➜    | Clear cached account information |
| 7 |                `az group list --output table`                         ➜    | List all resource groups |
| 8 |        `az group create --name shraddha-rg --location centralindia`   ➜    | Create resource group |
| 9 |        `az group show --name shraddha-rg`                             ➜    | Display resource group details |
| 10 |       `az group exists --name shraddha-rg`                           ➜    | Check resource group existence |
| 11 |       `az group update --name shraddha-rg --set tags.Owner=Shraddha` ➜    | Add or update a tag |
| 12 |       `az group delete --name shraddha-rg`                           ➜    | Delete resource group |
| 13 |       `az resource list --output table`                              ➜    | List all resources |
| 14 |       `az vm list --output table`                                    ➜    | List virtual machines |
| 15 |       `az storage account list --output table`                       ➜    | List storage accounts |
| 16 |       `az network vnet list --output table`                          ➜    | List virtual networks |
| 17 |       `az role assignment list`                                      ➜    | List role assignments |
| 18 |       `az account show --query tenantId -o tsv`                      ➜    | Display Tenant ID |
| 19 |       `az config get`                                                ➜    | Display CLI configuration |
| 20 |       `az upgrade`                                                   ➜    | Upgrade Azure CLI |