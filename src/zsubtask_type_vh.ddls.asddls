@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Subtask Type Value - Data definition'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS 

define view entity ZSUBTASK_TYPE_VH as select from  DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZDOM_SUBTASK_TYPE' )
{
    
    @UI.hidden: true
    key domain_name,
    @UI.hidden: true
    key value_position,
    @UI.hidden: true
    key language,
    
    
    @EndUserText.label: 'Subtask Type'
    @ObjectModel.text.element: [ 'Description' ]
    value_low as SubtaskType,
    
    
    @EndUserText.label: 'Description'
    @Semantics.text: true
    text as Description
}
