" ======================================================================
" Global class (main tab) - created by "Quick Fix" from the behavior definition.
" ======================================================================
CLASS zbp_r_rapcustomer DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF zr_rapcustomer.
ENDCLASS.

CLASS zbp_r_rapcustomer IMPLEMENTATION.
ENDCLASS.


" ======================================================================
" Paste the code below into the "Local Types" tab (CCIMP include) of
" class ZBP_R_RAPCUSTOMER in ADT.
" ======================================================================
CLASS lhc_customer DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Customer RESULT result.

    METHODS validateemail FOR VALIDATE ON SAVE
      IMPORTING keys FOR Customer~validateEmail.
ENDCLASS.

CLASS lhc_customer IMPLEMENTATION.

  METHOD get_global_authorizations.
    " Demo project: no authorization restrictions.
  ENDMETHOD.

  METHOD validateemail.

    READ ENTITIES OF zr_rapcustomer IN LOCAL MODE
      ENTITY Customer
        FIELDS ( Email )
        WITH CORRESPONDING #( keys )
      RESULT DATA(customers).

    LOOP AT customers INTO DATA(customer).
      IF customer-Email IS NOT INITIAL AND customer-Email NS '@'.
        APPEND VALUE #( %tky = customer-%tky ) TO failed-customer.
        APPEND VALUE #(
          %tky = customer-%tky
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text     = 'E-mail address must contain an @ sign.' )
          %element-Email = if_abap_behv=>mk-on ) TO reported-customer.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
