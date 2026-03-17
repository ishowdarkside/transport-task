@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZTRANSPORTS_MAIN'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_TRANSPORTS_MAIN 
  as select from ztransport_table composition [0..*] of ZR_SUBTASK_MAIN as _SubTasks
{
  key transport_id as TransportID,
  transport_type as TransportType,
  is_released as IsReleased,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  released_at as ReleasedAt,
  _SubTasks
}
