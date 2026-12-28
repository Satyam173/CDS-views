@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'alias name'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAlias_name_sam as select from mara
{
    key matnr as material_number ,
    key matkl as Material_group 
}
