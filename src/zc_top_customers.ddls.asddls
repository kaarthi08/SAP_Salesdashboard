@EndUserText.label: 'Top Customers Sales'


define view entity ZC_TOP_CUSTOMERS
as select from ZQ_SALES_ANALYTICS

{

key customer_name,

@DefaultAggregation: #SUM
total_value

}
group by customer_name, total_value;
