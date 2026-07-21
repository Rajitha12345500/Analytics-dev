select 
CUST_NUMBER,
CURRENT_DATE() AS {{var('column_ETL_UPD_DTE')}},
CURRENT_DATE() AS {{var('column_ETL_INS_DTE')}},
{{var('default_y')}}  as {{var('column_currrecflag')}},
CUST_NAME,
CUST_ADDRESS,
CUST_TELEPHONE_NUMBER,
CREATE_DTE
 from {{source('DEV_CUST','CUSTOMER')}}
 where CUST_NUMBER <>3
 