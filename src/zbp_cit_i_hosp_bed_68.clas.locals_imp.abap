CLASS lhc_HospitalBed DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR HospitalBed RESULT result.
    METHODS dischargePatient FOR MODIFY
      IMPORTING keys FOR ACTION HospitalBed~dischargePatient RESULT result.
ENDCLASS.

CLASS lhc_HospitalBed IMPLEMENTATION.
  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD dischargePatient.
    " 1. Update the bed using EML (Entity Manipulation Language)
    MODIFY ENTITIES OF ZCIT_I_HOSP_BED_68 IN LOCAL MODE
      ENTITY HospitalBed
        UPDATE
          FIELDS ( BedStatus PatientName PatientCondition DischargeDate )
          WITH VALUE #( FOR key IN keys (
                          %tky             = key-%tky
                          BedStatus        = 'Available'
                          PatientName      = ''
                          PatientCondition = ''
                          DischargeDate    = cl_abap_context_info=>get_system_date( )
                        ) )
      FAILED failed
      REPORTED reported.

    " 2. Read the updated data to refresh the UI instantly
    READ ENTITIES OF ZCIT_I_HOSP_BED_68 IN LOCAL MODE
      ENTITY HospitalBed
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(beds).

    " 3. Return the result to the Fiori app
    result = VALUE #( FOR bed IN beds ( %tky   = bed-%tky
                                        %param = bed ) ).
  ENDMETHOD.
ENDCLASS.
