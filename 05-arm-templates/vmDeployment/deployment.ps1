$password = Read-Host -AsSecureString "Enter VM admin password"

New-AzResourceGroupDeployment `
-ResourceGroupName rg-az104-dev-eus `
-TemplateFile .\07-vm.json `
-TemplateParameterFile .\main.parameters.json `
-adminPassword $password 