@EndUserText.label: 'Top Customer Sales'


define view entity ZC_TOP_CUSTOMER
as select from zsales_trans as sales
inner join zcust_master as cust
on sales.customer_id = cust.customer_id
{

key cust.customer_name as customer_name,

@DefaultAggregation: #SUM
sales.total_value as total_value

}
group by cust.customer_name, sales.total_value;
