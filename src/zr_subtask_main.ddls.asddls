@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View entity for ZTRANS_TASKS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_SUBTASK_MAIN as select from ztrans_tasks association to parent ZR_TRANSPORTS_MAIN as _Transport on $projection.TransportId = _Transport.TransportID
{
    key subtask_id as SubtaskId,
    transport_id as TransportId,
    description as Description,
    @Semantics.user.createdBy: true
    owner as Owner,
    subtask_type as SubtaskType,
    status as Status,
    @Semantics.systemDateTime.createdAt: true
    created_at as CreatedAt,
    
    
    @Semantics.user.lastChangedBy: true
    last_changed_by as LastChangedBy,
    @Semantics.systemDateTime.lastChangedAt: true
    last_changed_at as LastChangedAt,
    @Semantics.systemDateTime.localInstanceLastChangedAt: true
    local_last_changed_at as LocalLastChangedAt,
    _Transport
}
