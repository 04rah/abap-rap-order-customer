@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer (Root View)'
define root view entity ZR_RapCustomer
  as select from zrap_customer
  composition [0..*] of ZR_RapOrder as _Order
{
  key customer_uuid as CustomerUuid,
      customer_id   as CustomerId,
      customer_name as CustomerName,
      email         as Email,
      country       as Country,
      @Semantics.user.createdBy: true
      created_by    as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at    as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt,

      _Order
}
