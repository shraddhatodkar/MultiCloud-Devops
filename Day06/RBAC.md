# (1)RBAC in AWS, Azure and GCP ?
-RBAC stands for Role-Based Access Control.
-RBAC is a security mechanism used in cloud platforms to control who can access which resources and what actions they can perform.
-In simple words, RBAC gives permissions to users based on their assigned roles instead of giving every user full access.

# (2)Why do we use RBAC?
Suppose a company uses AWS, Azure and GCP.
There are three employees:
- Admin: Can manage users and cloud resources.
- Developer: Can create and manage applications.
- Viewer: Can only view resources, not modify them.
Instead of giving everyone the same permissions, RBAC assigns different roles.

# (3).How does RBAC work?
1. User
Employee / Developer / Admin
2. Role Assignment
Admin / Developer / Viewer
3. Permissions
Read / Write / Delete / Create
4. Resource Access
Access is allowed or denied based on permissions.

3. RBAC in AWS, Azure and GCP
Each cloud provider implements access control differently.

# A. AWS IAM
AWS uses IAM (Identity and Access Management) to manage permissions.
- IAM Users: Individual users.
- IAM Groups: Collection of users.
- IAM Roles: Temporary permissions assigned to users or services.
- IAM Policies: Define allowed or denied actions.
Example: Give a developer permission to access an S3 bucket but not delete it.

# B. Azure RBAC
Azure uses RBAC to assign roles to users, groups, and applications.
- Owner: Full management access, including assigning roles.
- Contributor: Can create and manage resources but cannot assign roles.
- Reader: Can only view resource
- User Access Administrator: Can manage access assignments.
Example: Give an employee Reader access to an Azure Virtual Machine.

# C. GCP IAM
GCP uses IAM to manage access to cloud resources.
- Basic Roles: Owner, Editor and Viewer.
- Predefined Roles: Ready-made roles for specific services.
- Custom Roles: Roles created with selected permissions.
Example: Give a developer permission to manage Google Cloud Storage objects without giving access to the entire project.

# 4. What is the scope of RBAC?
Scope means the boundary or level at which permissions are applied.
-For example, you can give someone access to an entire cloud subscription or only one particular resource.
-Each cloud provider has a different scope hierarchy.

# (a)AWS scope
AWS Organization
     ↓
AWS Account
     ↓
AWS Service
     ↓
Specific Resource (S3 Bucket, EC2)

Note: This is a simplified resource hierarchy, not a strict IAM RBAC scope hierarchy.
# (b)Azure scope
Management Group
     ↓
Subscription
     ↓
Resource Group
     ↓
Individual Resource


# (c)GCP scope
Organization
   ↓
Folder
   ↓
Project
   ↓
Individual Resource

**Real-world example**
# -Suppose you have a company with 3 departments:
# Employee	       Role	              Permission
Rahul	           Admin	          Full management
Priya	          Developer	        Create and update
Amit	                 Viewer	             Read only