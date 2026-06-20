@EndUserText.label: 'Region Wise Sales'


define view entity ZC_REGION_SALES
as select from ZQ_SALES_ANALYTICS

{

key region,

@DefaultAggregation:#SUM
total_value

}
group by region,total_value;
