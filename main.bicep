//Looks clean—@description decorator is present and tags use an object type.
@description('Resource tags for cost tracking and ownership.')
param tags object = {
  environment: environment
  owner: 'cloud-team'
}



@description('specify environment for the storage account')
param environment string = 'dev'

@description('specify location for the storage resource')
param location string = 'westeurope'

module myStorage 'deploy/storage.bicep' = {
  name:'myStorageAccount'
  params:{
    environment:environment
  location:location
  }
}

resource appServicePlan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'plan-${environment}'
  location: location
  sku: { name: 'B1' }
}
