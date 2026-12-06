@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer (Projection)'
@Metadata.allowExtensions: true
define root view entity ZC_RapCustomer
  provider contract transactional_query
  as projection on ZR_RapCustomer
{
  key CustomerUuid,
      CustomerId,
      CustomerName,
      Email,
      Country,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,

      _Order : redirected to composition child ZC_RapOrder
}
