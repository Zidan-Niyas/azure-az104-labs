# Create a public ip address and add it to an existing network interface

$ResourceGroupName = "rg-dev-eus"
$Location = "eastus"
$PublicIPName = "pip-dev-eus-web-01"
$NicName = "nic-dev-eus-web-01"
$IpConfigurationName = "ipconfig-web-01"

# Create a new public ip adress
$Pip = New-AzPublicIpAddress -Name $PublicIPName `
-ResourceGroupName $ResourceGroupName `
-Location $Location `
-Sku Standard `
-AllocationMethod Static

# Get the network interface of the web subnet
$Nic = Get-AzNetworkInterface `
-Name $NicName `
-ResourceGroupName $ResourceGroupName

# Add the new public ip address to the network interface
Set-AzNetworkInterfaceIpConfig -Name $IpConfigurationName `
-NetworkInterface $Nic `
-PublicIpAddress $Pip

# Reset the network interface
Set-AzNetworkInterface -NetworkInterface  $Nic



