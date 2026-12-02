$ResourceGroupName = "rg-dev-eus"
$Location          = "eastus"
$StorageAccountName = "stappdeveu10202026"   
$Kind              = "StorageV2"
$Sku               = "Standard_LRS"

az storage account create `
--name $StorageAccountName `
--resource-group $ResourceGroupName `
--location $Location `
--sku $Sku `
--kind $Kind
