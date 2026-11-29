# Create a shared NSG with 2 rules: allow http and ssh traffic onto the web-vm(10.0.0.4)
$ResourceGroupName = "rg-dev-eus"
$Location = "eastus"
$SharedNSGName = "nsg-shared-dev-eus-01"
$VnetName = "vnet-dev-eus-01"
$SubnetName = "snet-dev-eus-web-01"


# Create security rule for allowing http traffic onto the vm
$AllowHttp = New-AzNetworkSecurityRuleConfig `
    -Name "AllowHttp" `
    -Protocol Tcp `
    -SourcePortRange "*" `
    -DestinationPortRange "80" `
    -SourceAddressPrefix Internet `
    -DestinationAddressPrefix "10.0.0.4" `
    -Access Allow `
    -Priority 410 `
    -Direction Inbound `

# Create security rule for allowing ssh traffic onto the vm
$AllowSsh = New-AzNetworkSecurityRuleConfig `
    -Name "AllowSsh" `
    -Protocol Tcp `
    -SourcePortRange "*" `
    -DestinationPortRange "22" `
    -SourceAddressPrefix Internet `
    -DestinationAddressPrefix "10.0.0.4" `
    -Access Allow `
    -Priority 400 `
    -Direction Inbound `

# Create Network security group
$NSG = New-AzNetworkSecurityGroup `
    -Name $SharedNSGName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -SecurityRules $AllowHttp,$AllowSsh

# Attach Network Security Group to Subnet
    $VNet = Get-AzVirtualNetwork `
    -Name $VnetName `
    -ResourceGroupName $ResourceGroupName

# Set Subnet config with the NSG
Set-AzVirtualNetworkSubnetConfig `
    -Name $SubnetName `
    -VirtualNetwork $VNet `
    -AddressPrefix "10.0.1.0/24" `
    -NetworkSecurityGroup $NSG

# Update the VNet
Set-AzVirtualNetwork -VirtualNetwork $VNet
