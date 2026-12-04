# Notes


### What is an ARM Template?
- It is a declarative json-based file which defines the state of your resources
- You create a template and push to the Azure Resource Manager
- Benefits: Consistency, Speed and makes auditing easier

### How to create a resource using an ARM Template?
1. Using the terminal:
    - AzDeployment -Location {location} -TemplateFile {filename}  [For resource group]
    - New-AzResourceGroupDeployment -ResourceGroupName {rgname}-dev-eus -TemplateFile {filename}
2. Using Template Deployment service in Azure UI
    - Create a template deployment and add your custom template file

### How to create multiple copies of the resource from the same template file
- Add the copy parameter to the resources section with name and count, and change the name of the resource to be dynamic
- eg:- we can create 3 storage accounts using the same template deployment