# ABAP RAP: Order & Customer Management (learning project)

A managed RESTful ABAP Programming Model (RAP) business object with a Customer root entity and a
composition child Order, exposed as an OData V4 UI service with a Fiori Elements preview.
Built as a self-directed learning project in Eclipse ADT.

## What it demonstrates
- Database tables, CDS **root / child view entities** with a parent-child composition
- **Managed** behavior definition: create / update / delete, managed UUID numbering, ETag, lock and
  authorization master / dependent
- A **validation** (customer e-mail must contain `@`; order amount must be > 0)
- A **determination** (new orders get status `N` automatically)
- An **instance action** `cancelOrder` with **instance feature control** (disabled once cancelled)
- **Projection** layer (CDS projection views + projection behavior), metadata extensions for the UI
- Service definition and binding; **EML** test run via `ZCL_RAP_DEMO_RUN`

## Objects
| Layer | Objects |
|---|---|
| Tables | `ZRAP_CUSTOMER`, `ZRAP_ORDER` |
| Interface views | `ZR_RapCustomer` (root), `ZR_RapOrder` (child) |
| Behavior | `ZR_RapCustomer` (BDEF), classes `ZBP_R_RAPCUSTOMER`, `ZBP_R_RAPORDER` |
| Projection | `ZC_RapCustomer`, `ZC_RapOrder`, projection BDEF `ZC_RapCustomer` |
| UI | Metadata extensions `ZC_RapCustomer`, `ZC_RapOrder` |
| Service | Service definition `ZUI_RapCustomerOrder` + binding `ZUI_RAPCUSTOMERORDER_O4` |
| Test | `ZCL_RAP_DEMO_RUN` (console, EML) |

## Setup (ADT, ABAP Cloud-capable system, e.g. BTP ABAP trial)
Create objects in this order and activate each:
1. Tables `zrap_customer`, `zrap_order`
2. CDS views `ZR_RapOrder` and `ZR_RapCustomer` (activate together if ADT complains about the cross-reference)
3. Behavior definition `ZR_RapCustomer`; use the quick fix to generate the two classes, then paste the
   local-types code from `zbp_r_rapcustomer.clas.abap` and `zbp_r_raporder.clas.abap`
4. Projection views `ZC_RapCustomer`, `ZC_RapOrder`, then the projection behavior definition
5. Metadata extensions for both projection views
6. Service definition `ZUI_RapCustomerOrder`, then create a **Service Binding**
   (type *OData V4 - UI*), **Activate**, and click **Preview** on `Customer`
7. Run `ZCL_RAP_DEMO_RUN` with **F9** to create sample data via EML

## Try in the Fiori preview
| Action | Expected |
|---|---|
| Create customer with e-mail `abc` | Error: e-mail must contain @ |
| Create customer with valid data | Saved, admin fields filled automatically |
| Add an order with amount 0 or negative | Error: amount must be greater than zero |
| Add a valid order | Saved with status `N` |
| Press **Cancel Order** | Status becomes `X`, button disabled afterwards |

## Known simplifications
- No draft handling, no authority checks (`authorization master ( global )` with empty implementation)
- Plain text status codes instead of a value help / domain
- Not unit tested yet
