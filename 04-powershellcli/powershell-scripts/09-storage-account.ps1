$ResourceGroupName = "rg-dev-eus"
$StorageAccountName = "stappdeveu10902026" 
$Location          = "eastus"  
$Kind              = "StorageV2"  
$Sku               = "Standard_LRS"   

New-AzStorageAccount -ResourceGroupName $ResourceGroupName `
-Name $StorageAccountName `
-Location $Location `
-Kind $Kind `
-SkuName $Sku