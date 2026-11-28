param location string = 'southafricanorth'

module mymodule 'deploy/storage.bicep' = {
  name:'mymodule'
  params: {
    storageName:'Hi Kampala'
  }
}
