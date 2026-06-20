@EndUserText.label: 'Customer Master CDS'


define view entity ZC_CUSTOMER_MASTER

as select from zcust_master

{

key customer_id,

customer_name,

region,

city

}
