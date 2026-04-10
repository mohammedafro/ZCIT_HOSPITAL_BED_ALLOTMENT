@EndUserText.label: 'Projection View for Hospital Bed'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true

define root view entity ZCIT_C_HOSP_BED_68 
  provider contract transactional_query
  as projection on ZCIT_I_HOSP_BED_68
{
      @Search.defaultSearchElement: true
      @EndUserText.label: 'Bed ID'
  key BedId,

      /* Linking the Ward Type Drop-Down */
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_WARD_VH_68', element: 'WardType' } }]
      @EndUserText.label: 'Ward Type'
      WardType,

      /* Linking the Bed Status Drop-Down */
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_BEDSTAT_VH_68', element: 'BedStatus' } }]
      @EndUserText.label: 'Current Bed Status'
      BedStatus,
      
      BedStatusCriticality,

      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @EndUserText.label: 'Patient Name'
      PatientName,

      /* Linking the Patient Condition Drop-Down */
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZCIT_I_PATCOND_VH_68', element: 'PatientCondition' } }]
      @EndUserText.label: 'Patient Condition'
      PatientCondition,
      
      ConditionCriticality,

      @EndUserText.label: 'Admission Date'
      AdmissionDate,

      @EndUserText.label: 'Discharge Date'
      DischargeDate,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
