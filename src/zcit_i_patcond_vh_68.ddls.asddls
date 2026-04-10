@EndUserText.label: 'Patient Condition Dropdown'
@ObjectModel.resultSet.sizeCategory: #XS
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCIT_I_PATCOND_VH_68 
  as select from I_Language 
{
      @UI.textArrangement: #TEXT_ONLY
  key cast('Stable' as abap.char(20)) as PatientCondition
}
union select from I_Language 
{
  key cast('Observation' as abap.char(20)) as PatientCondition
}
union select from I_Language 
{
  key cast('Critical' as abap.char(20)) as PatientCondition
}
