# ☁️ What is Azure CLI and Why Do We Use It?

# A. What is Azure CLI?
Azure CLI (Command Line Interface) is a command-line tool provided by Microsoft that allows us to create, manage, configure, and delete Azure cloud resources using commands instead of manually using the Azure Portal.

# B. Why do we use Azure CLI?
We use Azure CLI for:
1. Create Resources: Create virtual machines, storage accounts, and resource groups.
2. Manage Resources: Update and configure existing resources.
3. Delete Resources: Delete unwanted cloud resources.
4. Automation: Automate repetitive cloud management tasks.
5. Time Saving: Execute operations using commands instead of multiple portal steps.
6. DevOps Integration: Use Azure CLI in CI/CD pipelines.

# C. Where can we use Azure CLI?
We can use Azure CLI in:
- Windows Command Prompt (CMD)
- PowerShell
- VS Code Terminal
- Azure Cloud Shell
- Linux Terminal
- macOS Terminal

# D. Important Azure CLI commands :
These are useful commands for your Multi-Cloud DevOps notes.

Command	                               Purpose
az login	                       Login to Azure
az logout	                       Logout from Azure
az account list              	   List available subscriptions
az account show	                 Show current account
az group list	                   List resource groups
az group create                  Create a resource group
az group show                  	 Display resource group details
az group update	                 Update resource group
az group delete                  Delete a resource group


# E. How Azure CLI works

         User
(Enters Azure CLI command)
          ↓
        Azure CLI
(Processes the command)
          ↓
        Azure Cloud
(Performs the requested operation)
          ↓
        Output
(Success message or error message)