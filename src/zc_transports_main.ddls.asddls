@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZTRANSPORTS_MAIN'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_TRANSPORTS_MAIN
  provider contract transactional_query
  as projection on ZR_TRANSPORTS_MAIN
  association [1..1] to ZR_TRANSPORTS_MAIN as _BaseEntity on $projection.TransportID = _BaseEntity.TransportID
{
  key TransportID,
  @Consumption.valueHelpDefinition: [{ entity:{name: 'ZTRANSPORTS_TYPEVH', element: 'TransType' }}]
  TransportType,
  IsReleased,
  @Semantics: {
    user.createdBy: true
  }
  @Consumption.valueHelpDefinition: [{ entity:{name: 'ZTRANSPORTS_OWNERSVH', element:'CreatedBy' } }]
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.lastChangedBy: true
  }
  LastChangedBy,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  ReleasedAt,
  _SubTasks : redirected to composition child ZC_SUBTASK_MAIN,
  _BaseEntity
}
