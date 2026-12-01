@description('specify environment for the storage account')
param environment string = 'dev'

@description('specify location for the storage resource')
param location string = 'westeurope'

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: 'st${environment}${uniqueString(resourceGroup().id)}'
  location: location
  sku: { name: environment == 'prod' ? 'Standard_GRS' : 'Standard_LRS' }
  kind: 'StorageV2'
}


output storageName string = storageAccount.name
