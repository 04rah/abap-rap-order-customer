"! Creates a sample customer with one order through EML, then reads it back.
"! Run in ADT with F9 (Run as ABAP Application - Console).
CLASS zcl_rap_demo_run DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.


CLASS zcl_rap_demo_run IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    MODIFY ENTITIES OF zr_rapcustomer
      ENTITY Customer
        CREATE FIELDS ( CustomerId CustomerName Email Country )
        WITH VALUE #( ( %cid = 'CUST1'
                        CustomerId   = 'CUST000001'
                        CustomerName = 'Acme Traders'
                        Email        = 'orders@acme-traders.example'
                        Country      = 'IN' ) )
      CREATE BY \_Order
        FIELDS ( OrderId OrderDate TotalAmount CurrencyCode )
        WITH VALUE #( ( %cid_ref = 'CUST1'
                        %target  = VALUE #( ( %cid         = 'ORD1'
                                              OrderId      = 'ORD0000001'
                                              OrderDate    = cl_abap_context_info=>get_system_date( )
                                              TotalAmount  = '1250.00'
                                              CurrencyCode = 'INR' ) ) ) )
      FAILED   DATA(failed)
      REPORTED DATA(reported)
      MAPPED   DATA(mapped).

    COMMIT ENTITIES
      RESPONSE OF zr_rapcustomer
      FAILED   DATA(failed_commit)
      REPORTED DATA(reported_commit).

    IF failed IS NOT INITIAL OR failed_commit IS NOT INITIAL.
      out->write( 'Create failed - check validations / mandatory fields.' ).
      RETURN.
    ENDIF.

    READ ENTITIES OF zr_rapcustomer
      ENTITY Customer
        ALL FIELDS WITH VALUE #( FOR m IN mapped-customer ( %key = m-%key ) )
      RESULT DATA(customers)
      ENTITY Customer BY \_Order
        ALL FIELDS WITH VALUE #( FOR m IN mapped-customer ( %key = m-%key ) )
      RESULT DATA(orders).

    out->write( |Customers read: { lines( customers ) }, orders read: { lines( orders ) }| ).

  ENDMETHOD.

ENDCLASS.
