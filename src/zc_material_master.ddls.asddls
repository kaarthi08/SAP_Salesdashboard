@EndUserText.label: 'Material Master CDS'


define view entity ZC_MATERIAL_MASTER

as select from zmat_master

{

key material_id,

material_name,

category,

price

}
