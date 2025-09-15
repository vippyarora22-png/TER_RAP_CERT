CLASS zter_cl_exper DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  " METHODS sample_data.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zter_cl_exper IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
data:
ls_det type zter_chem_det,
lt_det type table of zter_chem_det.
"select * from zter_chem_det INTO TABLE @lt_det.
" ls_det-client = 'NO'.
ls_det-chemical = 'Ni'.
ls_det-chem_name = 'Nickel'.
append ls_det to lt_det.
ls_det-chemical = 'Cu'.
ls_det-chem_name = 'Copper'.
append ls_det to lt_det.
ls_det-chemical = 'H2O'.
ls_det-chem_name = 'Water'.
append ls_det to lt_det.

modify zter_chem_det from table @lt_det.

endmethod.
ENDCLASS.
