@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order (Projection)'
@Metadata.allowExtensions: true
define view entity ZC_RapOrder
  as projection on ZR_RapOrder
{
  key OrderUuid,
      CustomerUuid,
      OrderId,
      OrderDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TotalAmount,
      CurrencyCode,
      Status,
      LastChangedAt,

      _Customer : redirected to parent ZC_RapCustomer
}
