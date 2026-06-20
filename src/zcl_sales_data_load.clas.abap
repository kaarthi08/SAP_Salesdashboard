CLASS zcl_sales_data_load DEFINITION
PUBLIC
FINAL
CREATE PUBLIC.

PUBLIC SECTION.

INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_sales_data_load IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.


DATA:
lt_customer TYPE TABLE OF zcust_master,
lt_material TYPE TABLE OF zmat_master,
lt_sales    TYPE TABLE OF zsales_trans.



"Delete old records

DELETE FROM zcust_master.
DELETE FROM zmat_master.
DELETE FROM zsales_trans.



"Customer Data

lt_customer = VALUE #(


(
mandt = sy-mandt
customer_id = 'C001'
customer_name = 'ABC Technologies'
region = 'South'
city = 'Coimbatore'
)


(
mandt = sy-mandt
customer_id = 'C002'
customer_name = 'XYZ Industries'
region = 'North'
city = 'Delhi'
)


(
mandt = sy-mandt
customer_id = 'C003'
customer_name = 'Global Systems'
region = 'West'
city = 'Mumbai'
)

).



INSERT zcust_master FROM TABLE @lt_customer.



"Material Data


lt_material = VALUE #(


(
mandt = sy-mandt
material_id = 'M001'
material_name = 'Laptop'
category = 'Electronics'
price = 50000
)


(
mandt = sy-mandt
material_id = 'M002'
material_name = 'Mobile'
category = 'Electronics'
price = 25000
)


(
mandt = sy-mandt
material_id = 'M003'
material_name = 'Printer'
category = 'Office'
price = 15000
)

).



INSERT zmat_master FROM TABLE @lt_material.



"Sales Data


lt_sales = VALUE #(


(
mandt = sy-mandt
sales_id = 'S001'
customer_id = 'C001'
material_id = 'M001'
sales_date = '20260101'
quantity = 5
total_value = 250000
status = 'Completed'
delivery_status = 'Delivered'
)



(
mandt = sy-mandt
sales_id = 'S002'
customer_id = 'C002'
material_id = 'M002'
sales_date = '20260201'
quantity = 10
total_value = 250000
status = 'Pending'
delivery_status = 'Pending'
)



(
mandt = sy-mandt
sales_id = 'S003'
customer_id = 'C003'
material_id = 'M003'
sales_date = '20260301'
quantity = 3
total_value = 45000
status = 'Completed'
delivery_status = 'Pending'
)

).



INSERT zsales_trans FROM TABLE @lt_sales.



COMMIT WORK.



out->write(
'Sales Data Loaded Successfully'
).


ENDMETHOD.

ENDCLASS.
