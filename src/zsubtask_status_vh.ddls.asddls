@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Subtask status Value - Data definition'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS 

define view entity ZSUBTASK_STATUS_VH as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZDOM_SUBTASK_STATUS' )
{

    @UI.hidden: true
    key domain_name,
    @UI.hidden: true
    key value_position,
    @UI.hidden: true
    key language,
    
    
    @EndUserText.label: 'Transport Type'
    @ObjectModel.text.element: [ 'Description' ]
    value_low as Status,
    
    
    @EndUserText.label: 'Description'
    @Semantics.text: true
    text as Description
    
   
}
