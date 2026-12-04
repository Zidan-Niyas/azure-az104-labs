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