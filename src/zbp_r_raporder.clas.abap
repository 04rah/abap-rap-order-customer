" ======================================================================
" Global class (main tab).
" ======================================================================
CLASS zbp_r_raporder DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF zr_rapcustomer.
ENDCLASS.

CLASS zbp_r_raporder IMPLEMENTATION.
ENDCLASS.


" ======================================================================
" Paste the code below into the "Local Types" tab (CCIMP include) of
" class ZBP_R_RAPORDER in ADT.
" ======================================================================
CLASS lhc_order DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    CONSTANTS:
      BEGIN OF gc_status,
        new       TYPE c LENGTH 1 VALUE 'N',
        cancelled TYPE c LENGTH 1 VALUE 'X',
      END OF gc_status.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Order RESULT result.

    METHODS setinitialstatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Order~setInitialStatus.

    METHODS validateamount FOR VALIDATE ON SAVE
      IMPORTING keys FOR Order~validateAmount.

    METHODS cancelorder FOR MODIFY
      IMPORTING keys FOR ACTION Order~cancelOrder RESULT result.
ENDCLASS.

CLASS lhc_order IMPLEMENTATION.

  METHOD get_instance_features.

    READ ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #( FOR order IN orders
      ( %tky = order-%tky
        %action-cancelOrder = COND #( WHEN order-Status = gc_status-cancelled
                                      THEN if_abap_behv=>fc-o-disabled
                                      ELSE if_abap_behv=>fc-o-enabled ) ) ).

  ENDMETHOD.

  METHOD setinitialstatus.

    READ ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    DELETE orders WHERE Status IS NOT INITIAL.
    CHECK orders IS NOT INITIAL.

    MODIFY ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR order IN orders
                      ( %tky = order-%tky Status = gc_status-new ) ).

  ENDMETHOD.

  METHOD validateamount.

    READ ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        FIELDS ( TotalAmount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    LOOP AT orders INTO DATA(order).
      IF order-TotalAmount <= 0.
        APPEND VALUE #( %tky = order-%tky ) TO failed-order.
        APPEND VALUE #(
          %tky = order-%tky
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text     = 'Order amount must be greater than zero.' )
          %element-TotalAmount = if_abap_behv=>mk-on ) TO reported-order.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD cancelorder.

    MODIFY ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky = key-%tky Status = gc_status-cancelled ) ).

    READ ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Order
        ALL FIELDS
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    result = VALUE #( FOR order IN orders
                      ( %tky = order-%tky %param = order ) ).

  ENDMETHOD.

ENDCLASS.
