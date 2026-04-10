@EndUserText.label: 'Ward Type Dropdown'
@ObjectModel.resultSet.sizeCategory: #XS
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCIT_I_WARD_VH_68 
  as select from I_Language 
{
      @UI.textArrangement: #TEXT_ONLY
  key cast('ICU' as abap.char(20)) as WardType
}
union select from I_Language 
{
  key cast('Emergency' as abap.char(20)) as WardType
}
union select from I_Language 
{
  key cast('General' as abap.char(20)) as WardType
}
union select from I_Language 
{
  key cast('Maternity' as abap.char(20)) as WardType
}
