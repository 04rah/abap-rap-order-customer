@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order (Child View)'
define view entity ZR_RapOrder
  as select from zrap_order
  association to parent ZR_RapCustomer as _Customer
    on $projection.CustomerUuid = _Customer.CustomerUuid
{
  key order_uuid    as OrderUuid,
      customer_uuid as CustomerUuid,
      order_id      as OrderId,
      order_date    as OrderDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_amount  as TotalAmount,
      currency_code as CurrencyCode,
      status        as Status,
      @Semantics.user.createdBy: true
      created_by    as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at    as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt,

      _Customer
}
