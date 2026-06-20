@EndUserText.label: 'Sales Performance Query'

@Metadata.allowExtensions: true


define view entity ZQ_SALES_ANALYTICS

as select from ZC_SALES_CUBE

{
key sales_id,

customer_name,

region,

material_name,

status,

delivery_status,

sales_date,

total_value,

quantity

}
