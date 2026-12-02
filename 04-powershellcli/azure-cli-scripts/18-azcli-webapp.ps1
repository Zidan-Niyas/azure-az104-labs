$ResourceGroupName = "rg-dev-eus"
$Location          = "westus2"
$AppServicePlan    = "asp-web-dev-plan-01"
$WebAppName        = "app-web-dev012026"

az appservice plan create `
--resource-group $ResourceGroupName `
  --location $Location `
  --name $AppServicePlan `
  --sku F1 `
  --is-linux

az webapp create `
--resource-group $ResourceGroupName `
--name $WebAppName `
--plan $AppServicePlan `
--runtime "PHP:8.3"