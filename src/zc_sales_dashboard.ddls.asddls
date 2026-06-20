@EndUserText.label: 'Sales Dashboard CDS'


define view entity ZC_SALES_DASHBOARD

as select from zsales_trans

association [1..1] to ZC_CUSTOMER_MASTER as _Customer

on zsales_trans.customer_id = _Customer.customer_id


association [1..1] to ZC_MATERIAL_MASTER as _Material

on zsales_trans.material_id = _Material.material_id


{

key zsales_trans.sales_id,


zsales_trans.customer_id,

zsales_trans.material_id,


_Customer.customer_name as customer_name,

_Customer.region as region,


_Material.material_name as material_name,


zsales_trans.sales_date,

zsales_trans.quantity,

zsales_trans.total_value,

zsales_trans.status,

zsales_trans.delivery_status,


_Customer,

_Material

}
