@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Transport Owners'
@ObjectModel.resultSet.sizeCategory: #XS 

define view entity ZTRANSPORTS_OWNERSVH as select from ztransport_table
{
    @EndUserText.label: 'Owner'
    key created_by as CreatedBy
} group by created_by
