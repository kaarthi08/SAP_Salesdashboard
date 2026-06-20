@EndUserText.label: 'Total Sales KPI'


define view entity ZC_SALES_KPI
as select from zsales_trans
{

key sales_id,

@DefaultAggregation: #SUM
total_value

};
