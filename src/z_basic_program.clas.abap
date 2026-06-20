CLASS z_basic_program DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_basic_program IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
   out->write( 'HELLO WORLD' ).

  ENDMETHOD.
ENDCLASS.
