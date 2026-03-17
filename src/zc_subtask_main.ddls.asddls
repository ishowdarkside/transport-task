@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view - Substasks'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_SUBTASK_MAIN as projection on ZR_SUBTASK_MAIN
{
    key SubtaskId,
    TransportId,
    Description,
    
    @Semantics: { user.createdBy: true }
    Owner,
    
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZSUBTASK_TYPE_VH', element:'SubtaskType' } }]
    SubtaskType,
    @Consumption.valueHelpDefinition: [{ entity: { name: 'ZSUBTASK_STATUS_VH', element:'Status' } }]
    Status,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    
    
    
    _Transport.TransportType as ParentTransportType,
    _Transport.CreatedBy as ParentCreatedBy,
    _Transport.IsReleased as ParentIsReleased,
    /* Associations */

    _Transport : redirected to parent ZC_TRANSPORTS_MAIN
}
