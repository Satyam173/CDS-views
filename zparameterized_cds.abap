@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'alias name'
@Metadata.ignorePropagatedAnnotations: true
//define view entity ZAlias_name_sam as select from mara
//{
//    key matnr as material_number ,
//    key matkl as Material_group ,
//    mtart
//}


//while giving input parameters in CDS all mandatory
// there are session variables can be written as $session.user etc  
// where there is input parameter we cannot see content through se16 or se16n
//SDDLAR tcode to view CDS view

define view entity ZAlias_name_sam with parameters ptype : mtart, pgrp : matkl as select from mara
{
    key matnr as material_number ,
    key matkl as Material_group ,
    mtart
}
where mtart = $parameters.ptype and matkl = $parameters.pgrp


//Consumption prog
*&---------------------------------------------------------------------*
*& Report zsam_consume_ip
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zsam_consume_ip.

PARAMETERS : p_group TYPE matkl , p_type TYPE mtart.

SELECT * FROM ZAlias_name_sam( pgrp = @p_group , ptype = @p_type ) INTO TABLE @DATA(it_tab).

cl_Demo_output=>display( it_tab ).
