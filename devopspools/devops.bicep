@maxLength(20)
param poolName string
param devCenterName string

param devCenterProjectName string
param adoOrg string
param imageName string
param poolSize int
param location string = 'eastus2'
param virtualMachine string = 'Standard_B1s'

resource devCenter 'Microsoft.DevCenter/devcenters@2025-02-01' = {
    name: devCenterName
    location: location
}

resource devCenterProject 'Microsoft.DevCenter/projects@2025-02-01' = {
    location: location
    name: devCenterProjectName
    properties: {
        devCenterId: devCenter.id
    }
}

resource pool 'Microsoft.DevOpsInfrastructure/pools@2025-09-20' = {
    name: poolName
    location: location
    properties: {
        devCenterProjectResourceId: devCenterProject.id
        maximumConcurrency: poolSize
        organizationProfile: {
            organizations: [
                {
                    url: adoOrg
                    parallelism: 1
                }
            ]
            permissionProfile: {
                kind: 'CreatorOnly'
            }
            kind: 'AzureDevOps'
        }
        agentProfile: {
            kind: 'Stateless'
        }
        fabricProfile: {
        sku: {
            name: virtualMachine
        }
        images: [
            {
                wellKnownImageName: imageName
                buffer: '*'
            }
        ]
        kind: 'Vmss'
        }
    }
}

