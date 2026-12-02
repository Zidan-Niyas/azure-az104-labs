$ResourceGroupName = "rg-dev-eus"
$Location          = "westus2"
$AppServicePlan    = "asp-web-dev-plan-01"
$WebAppName        = "app-web-dev012026"

az webapp create `
--resource-group $ResourceGroupName `
--name $WebAppName `
--plan $AppServicePlan `
--runtime "PHP:8.3"