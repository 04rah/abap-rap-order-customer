@EndUserText.label : 'RAP Order'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zrap_order {
  key client      : abap.clnt not null;
  key order_uuid  : sysuuid_x16 not null;
  customer_uuid   : sysuuid_x16;
  order_id        : abap.char(10);
  order_date      : abap.dats;
  @Semantics.amount.currencyCode : 'zrap_order.currency_code'
  total_amount    : abap.curr(15,2);
  currency_code   : abap.cuky;
  status          : abap.char(1);   " N = New, X = Cancelled
  created_by      : abp_creation_user;
  created_at      : abp_creation_tstmpl;
  last_changed_by : abp_lastchange_user;
  last_changed_at : abp_lastchange_tstmpl;
}
