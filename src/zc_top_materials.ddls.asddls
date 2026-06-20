@EndUserText.label: 'Top Materials Sales'


define view entity ZC_TOP_MATERIALS
as select from ZQ_SALES_ANALYTICS

{

key material_name,

@DefaultAggregation: #SUM
total_value

}
group by material_name,total_value;
