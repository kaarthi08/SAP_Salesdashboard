@EndUserText.label: 'Sales Cube'


@Analytics.dataCategory: #CUBE


define view entity ZC_SALES_CUBE


as select from ZC_SALES_DASHBOARD


{


key sales_id,


customer_name,

region,

material_name,

status,

delivery_status,


sales_date,


quantity,


total_value


}
