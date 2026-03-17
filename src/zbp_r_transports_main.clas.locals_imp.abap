CLASS lhc_subtask DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR SubTask RESULT result.

    METHODS releaseSubTask FOR MODIFY
      IMPORTING keys FOR ACTION SubTask~releaseSubTask RESULT result.

    METHODS setDefaultStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR SubTask~setDefaultStatus.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR SubTask RESULT result.

ENDCLASS.

CLASS lhc_subtask IMPLEMENTATION.

  METHOD get_global_authorizations.



  ENDMETHOD.

  METHOD releaseSubTask.
  MODIFY ENTITIES OF zr_transports_main IN LOCAL MODE
    ENTITY SubTask
      UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys (
                         %tky   = key-%tky
                         Status = 'REL' ) )
    REPORTED DATA(update_reported).

  READ ENTITIES OF zr_transports_main IN LOCAL MODE
    ENTITY SubTask
      ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(subtasks).

  result = VALUE #( FOR subtask IN subtasks ( %tky = subtask-%tky %param = subtask ) ).
ENDMETHOD.

METHOD setDefaultStatus.
  READ ENTITIES OF zr_transports_main IN LOCAL MODE
    ENTITY SubTask
      FIELDS ( Status ) WITH CORRESPONDING #( keys )
    RESULT DATA(subtasks).

  MODIFY ENTITIES OF zr_transports_main IN LOCAL MODE
    ENTITY SubTask
      UPDATE FIELDS ( Status )
      WITH VALUE #( FOR subtask IN subtasks (
                         %tky   = subtask-%tky
                         Status = 'MOD' ) )
    REPORTED DATA(update_reported).
ENDMETHOD.

 METHOD get_instance_features.

    AUTHORITY-CHECK OBJECT 'ZTRANS_ADM'
      ID 'ACTVT' FIELD '01'.

    DATA(lv_is_admin) = COND #( WHEN sy-subrc = 0
                                 THEN if_abap_behv=>fc-o-enabled
                                 ELSE if_abap_behv=>fc-o-disabled ).


    READ ENTITIES OF zr_transports_main IN LOCAL MODE
      ENTITY SubTask
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_subtasks).


    result = VALUE #( FOR ls_subtask IN lt_subtasks (
        %tky = ls_subtask-%tky


        %action-releaseSubTask = COND #( WHEN ls_subtask-Status = 'REL'
                                         THEN if_abap_behv=>fc-o-disabled
                                         ELSE lv_is_admin )
    ) ).
  ENDMETHOD.

ENDCLASS.

CLASS LHC_ZR_TRANSPORTS_MAIN DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrTransportsMain
        RESULT result,
      validateReleaseDate FOR VALIDATE ON SAVE
            IMPORTING keys FOR ZrTransportsMain~validateReleaseDate,
      validateTranspotType FOR VALIDATE ON SAVE
            IMPORTING keys FOR ZrTransportsMain~validateTranspotType.
ENDCLASS.

CLASS LHC_ZR_TRANSPORTS_MAIN IMPLEMENTATION.
METHOD get_global_authorizations.

  DATA(is_admin) = abap_false.

  AUTHORITY-CHECK OBJECT 'ZTRANS_ADM'
    ID 'ACTVT' FIELD '01'.

  IF sy-subrc = 0.
    is_admin = abap_true.
  ENDIF.

  IF is_admin = abap_true.

    result-%create = if_abap_behv=>auth-allowed.
    result-%update = if_abap_behv=>auth-allowed.
    result-%delete = if_abap_behv=>auth-allowed.



  ELSE.

    result-%create = if_abap_behv=>auth-unauthorized.
    result-%update = if_abap_behv=>auth-unauthorized.
    result-%delete = if_abap_behv=>auth-unauthorized.

  ENDIF.

ENDMETHOD.
METHOD validateReleaseDate.

    READ ENTITIES OF zr_transports_main IN LOCAL MODE
      ENTITY ZrTransportsMain
        FIELDS ( IsReleased ReleasedAt )
        WITH CORRESPONDING #( keys )
      RESULT DATA(transports).

    LOOP AT transports INTO DATA(ls_transport).
      IF ls_transport-IsReleased = abap_true AND ls_transport-ReleasedAt IS INITIAL.


        APPEND VALUE #( %tky = ls_transport-%tky ) TO failed-zrtransportsmain.


        APPEND VALUE #( %tky = ls_transport-%tky
                        %msg =  new_message_with_text(
                                   text = `Package Released, provide release date`
                                   severity = if_abap_behv_message=>severity-error ) )
               TO reported-zrtransportsmain.


      ELSEIF ls_transport-IsReleased = abap_false AND ls_transport-ReleasedAt IS NOT INITIAL.
                APPEND VALUE #( %tky = ls_transport-%tky ) TO failed-zrtransportsmain.


        APPEND VALUE #( %tky = ls_transport-%tky
                        %msg =  new_message_with_text(
                                   text = `Release date not needed. Package is not released`
                                   severity = if_abap_behv_message=>severity-error ) )
               TO reported-zrtransportsmain.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateTranspotType.

    READ ENTITIES OF zr_transports_main IN LOCAL MODE
    ENTITY ZrTransportsMain
        FIELDS ( TransportType )
        WITH CORRESPONDING #( keys )
        RESULT DATA(transports).

    LOOP AT transports INTO DATA(ls_transport).

        IF ls_transport-TransportType IS INITIAL.

         APPEND VALUE #( %tky = ls_transport-%tky ) TO failed-zrtransportsmain.


        APPEND VALUE #( %tky = ls_transport-%tky
                        %msg =  new_message_with_text(
                                   text = `Transport Type must be provided`
                                   severity = if_abap_behv_message=>severity-error ) )
               TO reported-zrtransportsmain.
        ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
