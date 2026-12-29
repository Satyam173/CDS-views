@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Calling parameterized cds in another CDS'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcall_param_cds_sm as select from ZAlias_name_sam(ptype : 'HAWA', pgrp:'B002')
{
    key material_number,
    key Material_group,
    mtart
}
