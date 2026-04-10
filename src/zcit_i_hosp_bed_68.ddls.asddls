@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Hospital Bed'

define root view entity ZCIT_I_HOSP_BED_68 
  as select from zhospital_bed_68
{
      /* REMOVED THE CLIENT FIELD - SAP HANDLES IT AUTOMATICALLY NOW! */
  key bed_id                as BedId,
  
      ward_type             as WardType,
      
      bed_status            as BedStatus,
      /* PREMIUM UI: Bed Status Colors */
      case bed_status
        when 'Available'   then 3  /* 3 = Green  */
        when 'Maintenance' then 2  /* 2 = Orange */
        when 'Occupied'    then 1  /* 1 = Red    */
        else 0
      end                   as BedStatusCriticality,

      patient_name          as PatientName,
      
      patient_condition     as PatientCondition,
      /* PREMIUM UI: Patient Condition Colors */
      case patient_condition
        when 'Stable'      then 3  /* 3 = Green  */
        when 'Observation' then 2  /* 2 = Orange */
        when 'Critical'    then 1  /* 1 = Red    */
        else 0
      end                   as ConditionCriticality,

      admission_date        as AdmissionDate,
      discharge_date        as DischargeDate,

      /* Admin Fields for Managed Framework */
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
