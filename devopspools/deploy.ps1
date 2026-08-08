az group create --name DevOpsAz400 --location eastus2

az deployment group create --resource-group DevOpsAz400 --template-file devops.bicep --parameters devops.bicepparam