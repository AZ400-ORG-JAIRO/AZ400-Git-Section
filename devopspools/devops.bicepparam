using 'devops.bicep'

param poolName = 'az400pool'
param devCenterName = 'devcenteraz400'

param devCenterProjectName = 'az400project' 
param adoOrg = 'https://dev.azure.com/az400-jairo'
param imageName = 'windows-2025'
param poolSize = 1
param location = 'eastus2'
param virtualMachine = 'Standard_B2s'
