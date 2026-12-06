@EndUserText.label : 'RAP Customer'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zrap_customer {
  key client      : abap.clnt not null;
  key customer_uuid : sysuuid_x16 not null;
  customer_id     : abap.char(10);
  customer_name   : abap.char(40);
  email           : abap.char(80);
  country         : abap.char(2);
  created_by      : abp_creation_user;
  created_at      : abp_creation_tstmpl;
  last_changed_by : abp_lastchange_user;
  last_changed_at : abp_lastchange_tstmpl;
}
