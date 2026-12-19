
targetScope = 'resourceGroup'

@description('Nombre del entorno')
@allowed([
  'dev'
  'test'
])
param environment string

@description('Región de Azure')
param location string = 'brazilsouth'

@description('Nombre de la cuenta de almacenamiento')
param storageAccountName string

@description('Días de retención de blobs eliminados')
@minValue(1)
@maxValue(365)
param retentionDays int

module storage './modules/storage.bicep' = {
  name: 'storage-${environment}'
  params: {
    environment: environment
    location: location
    storageAccountName: storageAccountName
    retentionDays: retentionDays
  }
}

output deployedEnvironment string = environment
output configuredRetentionDays int = retentionDays
