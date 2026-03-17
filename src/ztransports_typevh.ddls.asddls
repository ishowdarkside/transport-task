@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Transport Type Value - Data definition'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS 

define view entity ZTRANSPORTS_TYPEVH as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZDOM_TRANSPORT_TYPE' )
{

    @UI.hidden: true
    key domain_name,
    @UI.hidden: true
    key value_position,
    @UI.hidden: true
    key language,
    
    
    @EndUserText.label: 'Transport Type'
    @ObjectModel.text.element: [ 'Description' ]
    value_low as TransType,
    
    
    @EndUserText.label: 'Description'
    @Semantics.text: true
    text as Description
    
   
}
