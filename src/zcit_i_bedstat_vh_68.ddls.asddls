@EndUserText.label: 'Bed Status Dropdown'
@ObjectModel.resultSet.sizeCategory: #XS
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCIT_I_BEDSTAT_VH_68 
  as select from I_Language 
{
      @UI.textArrangement: #TEXT_ONLY
  key cast('Available' as abap.char(15)) as BedStatus
}
union select from I_Language 
{
  key cast('Occupied' as abap.char(15)) as BedStatus
}
union select from I_Language 
{
  key cast('Maintenance' as abap.char(15)) as BedStatus
}
