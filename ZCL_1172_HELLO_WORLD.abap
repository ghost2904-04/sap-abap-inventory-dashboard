CLASS zcl_1172_hello_world DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.

CLASS zcl_1172_hello_world IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF ty_inventory,
             matnr  TYPE string,
             werks  TYPE string,
             labst  TYPE i,
             status TYPE string,
           END OF ty_inventory.

    DATA: lt_inventory TYPE TABLE OF ty_inventory,
          ls_inventory TYPE ty_inventory.

    " Add dummy data
    ls_inventory = VALUE #( matnr = 'MAT001' werks = 'PL01' labst = 5 ).
    APPEND ls_inventory TO lt_inventory.

    ls_inventory = VALUE #( matnr = 'MAT002' werks = 'PL01' labst = 35 ).
    APPEND ls_inventory TO lt_inventory.

    ls_inventory = VALUE #( matnr = 'MAT003' werks = 'PL02' labst = 120 ).
    APPEND ls_inventory TO lt_inventory.

    ls_inventory = VALUE #( matnr = 'MAT004' werks = 'PL02' labst = 8 ).
    APPEND ls_inventory TO lt_inventory.

    ls_inventory = VALUE #( matnr = 'MAT005' werks = 'PL03' labst = 75 ).
    APPEND ls_inventory TO lt_inventory.

    " Apply Status Logic
    LOOP AT lt_inventory INTO ls_inventory.
      IF ls_inventory-labst < 10.
        ls_inventory-status = 'LOW STOCK'.
      ELSEIF ls_inventory-labst < 50.
        ls_inventory-status = 'MEDIUM'.
      ELSE.
        ls_inventory-status = 'SAFE'.
      ENDIF.
      MODIFY lt_inventory FROM ls_inventory.
    ENDLOOP.

    " Display
    out->write( '=== INVENTORY HEALTH DASHBOARD ===' ).
    out->write( lt_inventory ).

  ENDMETHOD.

ENDCLASS.