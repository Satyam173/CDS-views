@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'simple data manipulation'
@Metadata.ignorePropagatedAnnotations: true
define view entity zdata_manip_cds_sm as select from ekpo
{
    key ebeln as purchasing_doc,
//    ltrim removes leading zeros
    ltrim(matnr,'0') as material_number,
//    case statement
    case lgort
    when '171A' then 'A storage loc'
    when '171D' then 'D storage loc'
    end as storage_loc,
    
//    case statement another syntax
    case
    when txz01 = 'Generic Material For Test' then 'Gen Material'
    when txz01 = 'Service Items test' then 'serv item'
    end as material_type
}
