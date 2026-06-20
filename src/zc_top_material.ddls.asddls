@EndUserText.label: 'Top Material Sales'


define view entity ZC_TOP_MATERIAL
as select from zsales_trans as sales
inner join zmat_master as mat
on sales.material_id = mat.material_id
{

key mat.material_name as material_name,

@DefaultAggregation: #SUM
sales.total_value as total_value

}
group by mat.material_name, sales.total_value;
