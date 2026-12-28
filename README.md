# square-api

An unofficial interface for the Square API. Not affiliated with or endorsed by Square.

Use this package when a program takes payments or manages orders, catalogs and customers through the Square API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/square-api", branch: "main")`
- `.product(name: "Square", package: "square-api")`
- `.product(name: "Square HTTP Client", package: "square-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Square Test Support", package: "square-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Square` (library)
- `Square HTTP Client` (library)
- `Square Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `SquareContracts1.ApplePay.Domains`

- `create(_:)`: `POST /v2/apple-pay/domains`

### `SquareContracts1.BankAccounts`

- `list(_:)`: `GET /v2/bank-accounts`
- `create(_:)`: `POST /v2/bank-accounts`
- `get(bankAccountId:)`: `GET /v2/bank-accounts/{bankAccountId}`
- `disable(bankAccountId:)`: `POST /v2/bank-accounts/{bankAccountId}/disable`

### `SquareContracts1.BankAccounts.ByV1Id`

- `get(v1BankAccountId:)`: `GET /v2/bank-accounts/by-v1-id/{v1BankAccountId}`

### `SquareContracts1.Bookings`

- `list(_:)`: `GET /v2/bookings`
- `create(_:)`: `POST /v2/bookings`
- `get(bookingId:)`: `GET /v2/bookings/{bookingId}`
- `update(bookingId:_:)`: `PUT /v2/bookings/{bookingId}`
- `cancel(bookingId:_:)`: `POST /v2/bookings/{bookingId}/cancel`

### `SquareContracts1.Bookings.Availability.Search`

- `create(_:)`: `POST /v2/bookings/availability/search`

### `SquareContracts1.Bookings.BulkRetrieve`

- `create(_:)`: `POST /v2/bookings/bulk-retrieve`

### `SquareContracts1.Bookings.BusinessBookingProfile`

- `get()`: `GET /v2/bookings/business-booking-profile`

### `SquareContracts1.Bookings.CustomAttributeDefinitions`

- `list(_:)`: `GET /v2/bookings/custom-attribute-definitions`
- `create(_:)`: `POST /v2/bookings/custom-attribute-definitions`
- `get(key:_:)`: `GET /v2/bookings/custom-attribute-definitions/{key}`
- `update(key:_:)`: `PUT /v2/bookings/custom-attribute-definitions/{key}`
- `delete(key:)`: `DELETE /v2/bookings/custom-attribute-definitions/{key}`

### `SquareContracts1.Bookings.CustomAttributes`

- `list(bookingId:_:)`: `GET /v2/bookings/{bookingId}/custom-attributes`
- `get(bookingId:key:_:)`: `GET /v2/bookings/{bookingId}/custom-attributes/{key}`
- `upsert(bookingId:key:_:)`: `PUT /v2/bookings/{bookingId}/custom-attributes/{key}`
- `delete(bookingId:key:)`: `DELETE /v2/bookings/{bookingId}/custom-attributes/{key}`

### `SquareContracts1.Bookings.CustomAttributes.BulkDelete`

- `create(_:)`: `POST /v2/bookings/custom-attributes/bulk-delete`

### `SquareContracts1.Bookings.CustomAttributes.BulkUpsert`

- `create(_:)`: `POST /v2/bookings/custom-attributes/bulk-upsert`

### `SquareContracts1.Bookings.LocationBookingProfiles`

- `list(_:)`: `GET /v2/bookings/location-booking-profiles`
- `get(locationId:)`: `GET /v2/bookings/location-booking-profiles/{locationId}`

### `SquareContracts1.Bookings.TeamMemberBookingProfiles`

- `list(_:)`: `GET /v2/bookings/team-member-booking-profiles`
- `get(teamMemberId:)`: `GET /v2/bookings/team-member-booking-profiles/{teamMemberId}`

### `SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve`

- `create(_:)`: `POST /v2/bookings/team-member-booking-profiles/bulk-retrieve`

### `SquareContracts1.Cards`

- `list(_:)`: `GET /v2/cards`
- `create(_:)`: `POST /v2/cards`
- `get(cardId:)`: `GET /v2/cards/{cardId}`
- `disable(cardId:)`: `POST /v2/cards/{cardId}/disable`

### `SquareContracts1.CashDrawers.Shifts`

- `list(_:)`: `GET /v2/cash-drawers/shifts`
- `get(shiftId:_:)`: `GET /v2/cash-drawers/shifts/{shiftId}`

### `SquareContracts1.CashDrawers.Shifts.Events`

- `list(shiftId:_:)`: `GET /v2/cash-drawers/shifts/{shiftId}/events`

### `SquareContracts1.Catalog.BatchDelete`

- `create(_:)`: `POST /v2/catalog/batch-delete`

### `SquareContracts1.Catalog.BatchRetrieve`

- `create(_:)`: `POST /v2/catalog/batch-retrieve`

### `SquareContracts1.Catalog.BatchUpsert`

- `create(_:)`: `POST /v2/catalog/batch-upsert`

### `SquareContracts1.Catalog.Images`

- `create(_:)`: `POST /v2/catalog/images`
- `replace(imageId:_:)`: `PUT /v2/catalog/images/{imageId}`

### `SquareContracts1.Catalog.Info`

- `get()`: `GET /v2/catalog/info`

### `SquareContracts1.Catalog.List`

- `callAsFunction(_:)`: `GET /v2/catalog/list`

### `SquareContracts1.Catalog.Object`

- `upsert(_:)`: `POST /v2/catalog/object`
- `get(objectId:_:)`: `GET /v2/catalog/object/{objectId}`
- `delete(objectId:)`: `DELETE /v2/catalog/object/{objectId}`

### `SquareContracts1.Catalog.Search`

- `create(_:)`: `POST /v2/catalog/search`

### `SquareContracts1.Catalog.SearchCatalogItems`

- `create(_:)`: `POST /v2/catalog/search-catalog-items`

### `SquareContracts1.Catalog.UpdateItemModifierLists`

- `create(_:)`: `POST /v2/catalog/update-item-modifier-lists`

### `SquareContracts1.Catalog.UpdateItemTaxes`

- `create(_:)`: `POST /v2/catalog/update-item-taxes`

### `SquareContracts1.Channels`

- `list(_:)`: `GET /v2/channels`
- `get(channelId:)`: `GET /v2/channels/{channelId}`

### `SquareContracts1.Channels.BulkRetrieve`

- `create(_:)`: `POST /v2/channels/bulk-retrieve`

### `SquareContracts1.Customers`

- `list(_:)`: `GET /v2/customers`
- `create(_:)`: `POST /v2/customers`
- `get(customerId:)`: `GET /v2/customers/{customerId}`
- `update(customerId:_:)`: `PUT /v2/customers/{customerId}`
- `delete(customerId:_:)`: `DELETE /v2/customers/{customerId}`

### `SquareContracts1.Customers.BulkCreate`

- `create(_:)`: `POST /v2/customers/bulk-create`

### `SquareContracts1.Customers.BulkDelete`

- `create(_:)`: `POST /v2/customers/bulk-delete`

### `SquareContracts1.Customers.BulkRetrieve`

- `create(_:)`: `POST /v2/customers/bulk-retrieve`

### `SquareContracts1.Customers.BulkUpdate`

- `create(_:)`: `POST /v2/customers/bulk-update`

### `SquareContracts1.Customers.Cards`

- `create(customerId:_:)`: `POST /v2/customers/{customerId}/cards`
- `delete(customerId:cardId:)`: `DELETE /v2/customers/{customerId}/cards/{cardId}`

### `SquareContracts1.Customers.CustomAttributeDefinitions`

- `list(_:)`: `GET /v2/customers/custom-attribute-definitions`
- `create(_:)`: `POST /v2/customers/custom-attribute-definitions`
- `get(key:_:)`: `GET /v2/customers/custom-attribute-definitions/{key}`
- `update(key:_:)`: `PUT /v2/customers/custom-attribute-definitions/{key}`
- `delete(key:)`: `DELETE /v2/customers/custom-attribute-definitions/{key}`

### `SquareContracts1.Customers.CustomAttributes`

- `list(customerId:_:)`: `GET /v2/customers/{customerId}/custom-attributes`
- `get(customerId:key:_:)`: `GET /v2/customers/{customerId}/custom-attributes/{key}`
- `upsert(customerId:key:_:)`: `POST /v2/customers/{customerId}/custom-attributes/{key}`
- `delete(customerId:key:)`: `DELETE /v2/customers/{customerId}/custom-attributes/{key}`

### `SquareContracts1.Customers.CustomAttributes.BulkUpsert`

- `create(_:)`: `POST /v2/customers/custom-attributes/bulk-upsert`

### `SquareContracts1.Customers.Groups`

- `list(_:)`: `GET /v2/customers/groups`
- `create(_:)`: `POST /v2/customers/groups`
- `get(groupId:)`: `GET /v2/customers/groups/{groupId}`
- `update(groupId:_:)`: `PUT /v2/customers/groups/{groupId}`
- `delete(groupId:)`: `DELETE /v2/customers/groups/{groupId}`
- `add(customerId:groupId:)`: `PUT /v2/customers/{customerId}/groups/{groupId}`
- `delete(customerId:groupId:)`: `DELETE /v2/customers/{customerId}/groups/{groupId}`

### `SquareContracts1.Customers.Search`

- `create(_:)`: `POST /v2/customers/search`

### `SquareContracts1.Customers.Segments`

- `list(_:)`: `GET /v2/customers/segments`
- `get(segmentId:)`: `GET /v2/customers/segments/{segmentId}`

### `SquareContracts1.Devices`

- `list(_:)`: `GET /v2/devices`
- `get(deviceId:)`: `GET /v2/devices/{deviceId}`

### `SquareContracts1.Devices.Codes`

- `list(_:)`: `GET /v2/devices/codes`
- `create(_:)`: `POST /v2/devices/codes`
- `get(id:)`: `GET /v2/devices/codes/{id}`

### `SquareContracts1.Disputes`

- `list(_:)`: `GET /v2/disputes`
- `get(disputeId:)`: `GET /v2/disputes/{disputeId}`
- `accept(disputeId:)`: `POST /v2/disputes/{disputeId}/accept`
- `evidenceFiles(disputeId:_:)`: `POST /v2/disputes/{disputeId}/evidence-files`
- `evidenceText(disputeId:_:)`: `POST /v2/disputes/{disputeId}/evidence-text`
- `submitEvidence(disputeId:)`: `POST /v2/disputes/{disputeId}/submit-evidence`

### `SquareContracts1.Disputes.Evidence`

- `list(disputeId:_:)`: `GET /v2/disputes/{disputeId}/evidence`
- `get(disputeId:evidenceId:)`: `GET /v2/disputes/{disputeId}/evidence/{evidenceId}`
- `delete(disputeId:evidenceId:)`: `DELETE /v2/disputes/{disputeId}/evidence/{evidenceId}`

### `SquareContracts1.Employees`

- `list(_:)`: `GET /v2/employees`
- `get(id:)`: `GET /v2/employees/{id}`

### `SquareContracts1.Events`

- `create(_:)`: `POST /v2/events`

### `SquareContracts1.Events.Disable`

- `callAsFunction()`: `PUT /v2/events/disable`

### `SquareContracts1.Events.Enable`

- `callAsFunction()`: `PUT /v2/events/enable`

### `SquareContracts1.Events.Types`

- `list(_:)`: `GET /v2/events/types`

### `SquareContracts1.Oauth2.Revoke`

- `create(_:)`: `POST /oauth2/revoke`

### `SquareContracts1.Oauth2.Token`

- `create(_:)`: `POST /oauth2/token`

### `SquareContracts1.Oauth2.Token.Status`

- `create()`: `POST /oauth2/token/status`

### `SquareContracts1.V1.Orders`

- `list(locationId:_:)`: `GET /v1/{locationId}/orders`
- `get(locationId:orderId:)`: `GET /v1/{locationId}/orders/{orderId}`
- `update(locationId:orderId:_:)`: `PUT /v1/{locationId}/orders/{orderId}`

### `SquareContracts2.GiftCards`

- `list(_:)`: `GET /v2/gift-cards`
- `create(_:)`: `POST /v2/gift-cards`
- `linkCustomer(giftCardId:_:)`: `POST /v2/gift-cards/{giftCardId}/link-customer`
- `unlinkCustomer(giftCardId:_:)`: `POST /v2/gift-cards/{giftCardId}/unlink-customer`
- `get(giftCardId:)`: `GET /v2/gift-cards/{giftCardId}`

### `SquareContracts2.GiftCards.Activities`

- `list(_:)`: `GET /v2/gift-cards/activities`
- `create(_:)`: `POST /v2/gift-cards/activities`

### `SquareContracts2.GiftCards.FromGan`

- `create(_:)`: `POST /v2/gift-cards/from-gan`

### `SquareContracts2.GiftCards.FromNonce`

- `create(_:)`: `POST /v2/gift-cards/from-nonce`

### `SquareContracts2.Inventory`

- `get(catalogObjectId:_:)`: `GET /v2/inventory/{catalogObjectId}`

### `SquareContracts2.Inventory.Adjustment`

- `get(adjustmentId:)`: `GET /v2/inventory/adjustment/{adjustmentId}`

### `SquareContracts2.Inventory.AdjustmentReasons`

- `list(_:)`: `GET /v2/inventory/adjustment-reasons`

### `SquareContracts2.Inventory.AdjustmentReasons.Create`

- `callAsFunction(_:)`: `POST /v2/inventory/adjustment-reasons/create`

### `SquareContracts2.Inventory.AdjustmentReasons.Delete`

- `callAsFunction(_:)`: `POST /v2/inventory/adjustment-reasons/delete`

### `SquareContracts2.Inventory.AdjustmentReasons.Restore`

- `callAsFunction(_:)`: `POST /v2/inventory/adjustment-reasons/restore`

### `SquareContracts2.Inventory.AdjustmentReasons.Retrieve`

- `callAsFunction(_:)`: `POST /v2/inventory/adjustment-reasons/retrieve`

### `SquareContracts2.Inventory.AdjustmentReasons.Update`

- `callAsFunction(_:)`: `PUT /v2/inventory/adjustment-reasons/update`

### `SquareContracts2.Inventory.Adjustments`

- `get(adjustmentId:)`: `GET /v2/inventory/adjustments/{adjustmentId}`

### `SquareContracts2.Inventory.Adjustments.Update`

- `callAsFunction(_:)`: `PUT /v2/inventory/adjustments/update`

### `SquareContracts2.Inventory.BatchChange`

- `create(_:)`: `POST /v2/inventory/batch-change`

### `SquareContracts2.Inventory.BatchRetrieveChanges`

- `create(_:)`: `POST /v2/inventory/batch-retrieve-changes`

### `SquareContracts2.Inventory.BatchRetrieveCounts`

- `create(_:)`: `POST /v2/inventory/batch-retrieve-counts`

### `SquareContracts2.Inventory.Changes`

- `get(catalogObjectId:_:)`: `GET /v2/inventory/{catalogObjectId}/changes`

### `SquareContracts2.Inventory.Changes.BatchCreate`

- `create(_:)`: `POST /v2/inventory/changes/batch-create`

### `SquareContracts2.Inventory.Changes.BatchRetrieve`

- `create(_:)`: `POST /v2/inventory/changes/batch-retrieve`

### `SquareContracts2.Inventory.Counts.BatchRetrieve`

- `create(_:)`: `POST /v2/inventory/counts/batch-retrieve`

### `SquareContracts2.Inventory.PhysicalCount`

- `get(physicalCountId:)`: `GET /v2/inventory/physical-count/{physicalCountId}`

### `SquareContracts2.Inventory.PhysicalCounts`

- `get(physicalCountId:)`: `GET /v2/inventory/physical-counts/{physicalCountId}`

### `SquareContracts2.Invoices`

- `list(_:)`: `GET /v2/invoices`
- `create(_:)`: `POST /v2/invoices`
- `get(invoiceId:)`: `GET /v2/invoices/{invoiceId}`
- `update(invoiceId:_:)`: `PUT /v2/invoices/{invoiceId}`
- `delete(invoiceId:_:)`: `DELETE /v2/invoices/{invoiceId}`
- `cancel(invoiceId:_:)`: `POST /v2/invoices/{invoiceId}/cancel`
- `publish(invoiceId:_:)`: `POST /v2/invoices/{invoiceId}/publish`

### `SquareContracts2.Invoices.Attachments`

- `create(invoiceId:_:)`: `POST /v2/invoices/{invoiceId}/attachments`
- `delete(invoiceId:attachmentId:)`: `DELETE /v2/invoices/{invoiceId}/attachments/{attachmentId}`

### `SquareContracts2.Invoices.Search`

- `create(_:)`: `POST /v2/invoices/search`

### `SquareContracts2.Labor.BreakTypes`

- `list(_:)`: `GET /v2/labor/break-types`
- `create(_:)`: `POST /v2/labor/break-types`
- `get(id:)`: `GET /v2/labor/break-types/{id}`
- `update(id:_:)`: `PUT /v2/labor/break-types/{id}`
- `delete(id:)`: `DELETE /v2/labor/break-types/{id}`

### `SquareContracts2.Labor.EmployeeWages`

- `list(_:)`: `GET /v2/labor/employee-wages`
- `get(id:)`: `GET /v2/labor/employee-wages/{id}`

### `SquareContracts2.Labor.ScheduledShifts`

- `create(_:)`: `POST /v2/labor/scheduled-shifts`
- `get(id:)`: `GET /v2/labor/scheduled-shifts/{id}`
- `update(id:_:)`: `PUT /v2/labor/scheduled-shifts/{id}`
- `publish(id:_:)`: `POST /v2/labor/scheduled-shifts/{id}/publish`

### `SquareContracts2.Labor.ScheduledShifts.BulkPublish`

- `create(_:)`: `POST /v2/labor/scheduled-shifts/bulk-publish`

### `SquareContracts2.Labor.ScheduledShifts.Search`

- `create(_:)`: `POST /v2/labor/scheduled-shifts/search`

### `SquareContracts2.Labor.Shifts`

- `create(_:)`: `POST /v2/labor/shifts`
- `get(id:)`: `GET /v2/labor/shifts/{id}`
- `update(id:_:)`: `PUT /v2/labor/shifts/{id}`
- `delete(id:)`: `DELETE /v2/labor/shifts/{id}`

### `SquareContracts2.Labor.Shifts.Search`

- `create(_:)`: `POST /v2/labor/shifts/search`

### `SquareContracts2.Labor.TeamMemberWages`

- `list(_:)`: `GET /v2/labor/team-member-wages`
- `get(id:)`: `GET /v2/labor/team-member-wages/{id}`

### `SquareContracts2.Labor.Timecards`

- `create(_:)`: `POST /v2/labor/timecards`
- `get(id:)`: `GET /v2/labor/timecards/{id}`
- `update(id:_:)`: `PUT /v2/labor/timecards/{id}`
- `delete(id:)`: `DELETE /v2/labor/timecards/{id}`

### `SquareContracts2.Labor.Timecards.Search`

- `create(_:)`: `POST /v2/labor/timecards/search`

### `SquareContracts2.Labor.WorkweekConfigs`

- `list(_:)`: `GET /v2/labor/workweek-configs`
- `update(id:_:)`: `PUT /v2/labor/workweek-configs/{id}`

### `SquareContracts2.Locations`

- `list()`: `GET /v2/locations`
- `create(_:)`: `POST /v2/locations`
- `get(locationId:)`: `GET /v2/locations/{locationId}`
- `update(locationId:_:)`: `PUT /v2/locations/{locationId}`
- `checkouts(locationId:_:)`: `POST /v2/locations/{locationId}/checkouts`

### `SquareContracts2.Locations.CustomAttributeDefinitions`

- `list(_:)`: `GET /v2/locations/custom-attribute-definitions`
- `create(_:)`: `POST /v2/locations/custom-attribute-definitions`
- `get(key:_:)`: `GET /v2/locations/custom-attribute-definitions/{key}`
- `update(key:_:)`: `PUT /v2/locations/custom-attribute-definitions/{key}`
- `delete(key:)`: `DELETE /v2/locations/custom-attribute-definitions/{key}`

### `SquareContracts2.Locations.CustomAttributes`

- `list(locationId:_:)`: `GET /v2/locations/{locationId}/custom-attributes`
- `get(locationId:key:_:)`: `GET /v2/locations/{locationId}/custom-attributes/{key}`
- `upsert(locationId:key:_:)`: `POST /v2/locations/{locationId}/custom-attributes/{key}`
- `delete(locationId:key:)`: `DELETE /v2/locations/{locationId}/custom-attributes/{key}`

### `SquareContracts2.Locations.CustomAttributes.BulkDelete`

- `create(_:)`: `POST /v2/locations/custom-attributes/bulk-delete`

### `SquareContracts2.Locations.CustomAttributes.BulkUpsert`

- `create(_:)`: `POST /v2/locations/custom-attributes/bulk-upsert`

### `SquareContracts2.Locations.Transactions`

- `list(locationId:_:)`: `GET /v2/locations/{locationId}/transactions`
- `get(locationId:transactionId:)`: `GET /v2/locations/{locationId}/transactions/{transactionId}`

### `SquareContracts2.Loyalty.Accounts`

- `create(_:)`: `POST /v2/loyalty/accounts`
- `get(accountId:)`: `GET /v2/loyalty/accounts/{accountId}`
- `accumulate(accountId:_:)`: `POST /v2/loyalty/accounts/{accountId}/accumulate`
- `adjust(accountId:_:)`: `POST /v2/loyalty/accounts/{accountId}/adjust`

### `SquareContracts2.Loyalty.Accounts.Search`

- `create(_:)`: `POST /v2/loyalty/accounts/search`

### `SquareContracts2.Loyalty.Events.Search`

- `create(_:)`: `POST /v2/loyalty/events/search`

### `SquareContracts2.Loyalty.Programs`

- `list()`: `GET /v2/loyalty/programs`
- `get(programId:)`: `GET /v2/loyalty/programs/{programId}`
- `calculate(programId:_:)`: `POST /v2/loyalty/programs/{programId}/calculate`

### `SquareContracts2.Loyalty.Programs.Promotions`

- `list(programId:_:)`: `GET /v2/loyalty/programs/{programId}/promotions`
- `create(programId:_:)`: `POST /v2/loyalty/programs/{programId}/promotions`
- `get(programId:promotionId:)`: `GET /v2/loyalty/programs/{programId}/promotions/{promotionId}`
- `cancel(programId:promotionId:)`: `POST /v2/loyalty/programs/{programId}/promotions/{promotionId}/cancel`

### `SquareContracts2.Loyalty.Rewards`

- `create(_:)`: `POST /v2/loyalty/rewards`
- `get(rewardId:)`: `GET /v2/loyalty/rewards/{rewardId}`
- `delete(rewardId:)`: `DELETE /v2/loyalty/rewards/{rewardId}`
- `redeem(rewardId:_:)`: `POST /v2/loyalty/rewards/{rewardId}/redeem`

### `SquareContracts2.Loyalty.Rewards.Search`

- `create(_:)`: `POST /v2/loyalty/rewards/search`

### `SquareContracts2.Merchants`

- `list(_:)`: `GET /v2/merchants`
- `get(merchantId:)`: `GET /v2/merchants/{merchantId}`

### `SquareContracts2.Merchants.CustomAttributeDefinitions`

- `list(_:)`: `GET /v2/merchants/custom-attribute-definitions`
- `create(_:)`: `POST /v2/merchants/custom-attribute-definitions`
- `get(key:_:)`: `GET /v2/merchants/custom-attribute-definitions/{key}`
- `update(key:_:)`: `PUT /v2/merchants/custom-attribute-definitions/{key}`
- `delete(key:)`: `DELETE /v2/merchants/custom-attribute-definitions/{key}`

### `SquareContracts2.Merchants.CustomAttributes`

- `list(merchantId:_:)`: `GET /v2/merchants/{merchantId}/custom-attributes`
- `get(merchantId:key:_:)`: `GET /v2/merchants/{merchantId}/custom-attributes/{key}`
- `upsert(merchantId:key:_:)`: `POST /v2/merchants/{merchantId}/custom-attributes/{key}`
- `delete(merchantId:key:)`: `DELETE /v2/merchants/{merchantId}/custom-attributes/{key}`

### `SquareContracts2.Merchants.CustomAttributes.BulkDelete`

- `create(_:)`: `POST /v2/merchants/custom-attributes/bulk-delete`

### `SquareContracts2.Merchants.CustomAttributes.BulkUpsert`

- `create(_:)`: `POST /v2/merchants/custom-attributes/bulk-upsert`

### `SquareContracts3.OnlineCheckout.LocationSettings`

- `get(locationId:)`: `GET /v2/online-checkout/location-settings/{locationId}`
- `update(locationId:_:)`: `PUT /v2/online-checkout/location-settings/{locationId}`

### `SquareContracts3.OnlineCheckout.MerchantSettings`

- `get()`: `GET /v2/online-checkout/merchant-settings`
- `update(_:)`: `PUT /v2/online-checkout/merchant-settings`

### `SquareContracts3.OnlineCheckout.PaymentLinks`

- `list(_:)`: `GET /v2/online-checkout/payment-links`
- `create(_:)`: `POST /v2/online-checkout/payment-links`
- `get(id:)`: `GET /v2/online-checkout/payment-links/{id}`
- `update(id:_:)`: `PUT /v2/online-checkout/payment-links/{id}`
- `delete(id:)`: `DELETE /v2/online-checkout/payment-links/{id}`

### `SquareContracts3.Orders`

- `create(_:)`: `POST /v2/orders`
- `get(orderId:)`: `GET /v2/orders/{orderId}`
- `update(orderId:_:)`: `PUT /v2/orders/{orderId}`
- `pay(orderId:_:)`: `POST /v2/orders/{orderId}/pay`

### `SquareContracts3.Orders.BatchRetrieve`

- `create(_:)`: `POST /v2/orders/batch-retrieve`

### `SquareContracts3.Orders.Calculate`

- `create(_:)`: `POST /v2/orders/calculate`

### `SquareContracts3.Orders.Clone`

- `create(_:)`: `POST /v2/orders/clone`

### `SquareContracts3.Orders.CustomAttributeDefinitions`

- `list(_:)`: `GET /v2/orders/custom-attribute-definitions`
- `create(_:)`: `POST /v2/orders/custom-attribute-definitions`
- `get(key:_:)`: `GET /v2/orders/custom-attribute-definitions/{key}`
- `update(key:_:)`: `PUT /v2/orders/custom-attribute-definitions/{key}`
- `delete(key:)`: `DELETE /v2/orders/custom-attribute-definitions/{key}`

### `SquareContracts3.Orders.CustomAttributes`

- `list(orderId:_:)`: `GET /v2/orders/{orderId}/custom-attributes`
- `get(orderId:customAttributeKey:_:)`: `GET /v2/orders/{orderId}/custom-attributes/{customAttributeKey}`
- `upsert(orderId:customAttributeKey:_:)`: `POST /v2/orders/{orderId}/custom-attributes/{customAttributeKey}`
- `delete(orderId:customAttributeKey:)`: `DELETE /v2/orders/{orderId}/custom-attributes/{customAttributeKey}`

### `SquareContracts3.Orders.CustomAttributes.BulkDelete`

- `create(_:)`: `POST /v2/orders/custom-attributes/bulk-delete`

### `SquareContracts3.Orders.CustomAttributes.BulkUpsert`

- `create(_:)`: `POST /v2/orders/custom-attributes/bulk-upsert`

### `SquareContracts3.Orders.Search`

- `create(_:)`: `POST /v2/orders/search`

### `SquareContracts3.Payments`

- `list(_:)`: `GET /v2/payments`
- `create(_:)`: `POST /v2/payments`
- `get(paymentId:)`: `GET /v2/payments/{paymentId}`
- `update(paymentId:_:)`: `PUT /v2/payments/{paymentId}`
- `cancelPaymentId(paymentId:)`: `POST /v2/payments/{paymentId}/cancel`
- `complete(paymentId:_:)`: `POST /v2/payments/{paymentId}/complete`

### `SquareContracts3.Payments.Cancel`

- `create(_:)`: `POST /v2/payments/cancel`

### `SquareContracts3.Payouts`

- `list(_:)`: `GET /v2/payouts`
- `get(payoutId:)`: `GET /v2/payouts/{payoutId}`

### `SquareContracts3.Payouts.PayoutEntries`

- `list(payoutId:_:)`: `GET /v2/payouts/{payoutId}/payout-entries`

### `SquareContracts3.Refunds`

- `list(_:)`: `GET /v2/refunds`
- `create(_:)`: `POST /v2/refunds`
- `get(refundId:)`: `GET /v2/refunds/{refundId}`

### `SquareContracts3.Sites`

- `list()`: `GET /v2/sites`

### `SquareContracts3.Sites.Snippet`

- `get(siteId:)`: `GET /v2/sites/{siteId}/snippet`
- `upsert(siteId:_:)`: `POST /v2/sites/{siteId}/snippet`
- `delete(siteId:)`: `DELETE /v2/sites/{siteId}/snippet`

### `SquareContracts3.Subscriptions`

- `create(_:)`: `POST /v2/subscriptions`
- `get(subscriptionId:_:)`: `GET /v2/subscriptions/{subscriptionId}`
- `update(subscriptionId:_:)`: `PUT /v2/subscriptions/{subscriptionId}`
- `billingAnchor(subscriptionId:_:)`: `POST /v2/subscriptions/{subscriptionId}/billing-anchor`
- `cancel(subscriptionId:)`: `POST /v2/subscriptions/{subscriptionId}/cancel`
- `pause(subscriptionId:_:)`: `POST /v2/subscriptions/{subscriptionId}/pause`
- `resume(subscriptionId:_:)`: `POST /v2/subscriptions/{subscriptionId}/resume`
- `swapPlan(subscriptionId:_:)`: `POST /v2/subscriptions/{subscriptionId}/swap-plan`

### `SquareContracts3.Subscriptions.Actions`

- `delete(subscriptionId:actionId:)`: `DELETE /v2/subscriptions/{subscriptionId}/actions/{actionId}`

### `SquareContracts3.Subscriptions.BulkSwapPlan`

- `create(_:)`: `POST /v2/subscriptions/bulk-swap-plan`

### `SquareContracts3.Subscriptions.Events`

- `list(subscriptionId:_:)`: `GET /v2/subscriptions/{subscriptionId}/events`

### `SquareContracts3.Subscriptions.Search`

- `create(_:)`: `POST /v2/subscriptions/search`

### `SquareContracts3.TeamMembers`

- `create(_:)`: `POST /v2/team-members`
- `get(teamMemberId:)`: `GET /v2/team-members/{teamMemberId}`
- `update(teamMemberId:_:)`: `PUT /v2/team-members/{teamMemberId}`

### `SquareContracts3.TeamMembers.BulkCreate`

- `create(_:)`: `POST /v2/team-members/bulk-create`

### `SquareContracts3.TeamMembers.BulkUpdate`

- `create(_:)`: `POST /v2/team-members/bulk-update`

### `SquareContracts3.TeamMembers.Jobs`

- `list(_:)`: `GET /v2/team-members/jobs`
- `create(_:)`: `POST /v2/team-members/jobs`
- `get(jobId:)`: `GET /v2/team-members/jobs/{jobId}`
- `update(jobId:_:)`: `PUT /v2/team-members/jobs/{jobId}`

### `SquareContracts3.TeamMembers.Search`

- `create(_:)`: `POST /v2/team-members/search`

### `SquareContracts3.TeamMembers.WageSetting`

- `get(teamMemberId:)`: `GET /v2/team-members/{teamMemberId}/wage-setting`
- `replace(teamMemberId:_:)`: `PUT /v2/team-members/{teamMemberId}/wage-setting`

### `SquareContracts3.Terminals.Actions`

- `create(_:)`: `POST /v2/terminals/actions`
- `get(actionId:)`: `GET /v2/terminals/actions/{actionId}`
- `cancel(actionId:)`: `POST /v2/terminals/actions/{actionId}/cancel`
- `dismiss(actionId:)`: `POST /v2/terminals/actions/{actionId}/dismiss`

### `SquareContracts3.Terminals.Actions.Search`

- `create(_:)`: `POST /v2/terminals/actions/search`

### `SquareContracts3.Terminals.Checkouts`

- `create(_:)`: `POST /v2/terminals/checkouts`
- `get(checkoutId:)`: `GET /v2/terminals/checkouts/{checkoutId}`
- `cancel(checkoutId:)`: `POST /v2/terminals/checkouts/{checkoutId}/cancel`
- `dismiss(checkoutId:)`: `POST /v2/terminals/checkouts/{checkoutId}/dismiss`

### `SquareContracts3.Terminals.Checkouts.Search`

- `create(_:)`: `POST /v2/terminals/checkouts/search`

### `SquareContracts3.Terminals.Refunds`

- `create(_:)`: `POST /v2/terminals/refunds`
- `get(terminalRefundId:)`: `GET /v2/terminals/refunds/{terminalRefundId}`
- `cancel(terminalRefundId:)`: `POST /v2/terminals/refunds/{terminalRefundId}/cancel`
- `dismiss(terminalRefundId:)`: `POST /v2/terminals/refunds/{terminalRefundId}/dismiss`

### `SquareContracts3.Terminals.Refunds.Search`

- `create(_:)`: `POST /v2/terminals/refunds/search`

### `SquareContracts3.TransferOrders`

- `create(_:)`: `POST /v2/transfer-orders`
- `get(transferOrderId:)`: `GET /v2/transfer-orders/{transferOrderId}`
- `update(transferOrderId:_:)`: `PUT /v2/transfer-orders/{transferOrderId}`
- `delete(transferOrderId:_:)`: `DELETE /v2/transfer-orders/{transferOrderId}`
- `cancel(transferOrderId:_:)`: `POST /v2/transfer-orders/{transferOrderId}/cancel`
- `receive(transferOrderId:_:)`: `POST /v2/transfer-orders/{transferOrderId}/receive`
- `start(transferOrderId:_:)`: `POST /v2/transfer-orders/{transferOrderId}/start`

### `SquareContracts3.TransferOrders.Search`

- `create(_:)`: `POST /v2/transfer-orders/search`

### `SquareContracts3.Vendors`

- `get(vendorId:)`: `GET /v2/vendors/{vendorId}`
- `update(vendorId:_:)`: `PUT /v2/vendors/{vendorId}`

### `SquareContracts3.Vendors.BulkCreate`

- `create(_:)`: `POST /v2/vendors/bulk-create`

### `SquareContracts3.Vendors.BulkRetrieve`

- `create(_:)`: `POST /v2/vendors/bulk-retrieve`

### `SquareContracts3.Vendors.BulkUpdate`

- `update(_:)`: `PUT /v2/vendors/bulk-update`

### `SquareContracts3.Vendors.Create`

- `callAsFunction(_:)`: `POST /v2/vendors/create`

### `SquareContracts3.Vendors.Search`

- `create(_:)`: `POST /v2/vendors/search`

### `SquareContracts3.Webhooks.EventTypes`

- `list(_:)`: `GET /v2/webhooks/event-types`

### `SquareContracts3.Webhooks.Subscriptions`

- `list(_:)`: `GET /v2/webhooks/subscriptions`
- `create(_:)`: `POST /v2/webhooks/subscriptions`
- `get(subscriptionId:)`: `GET /v2/webhooks/subscriptions/{subscriptionId}`
- `update(subscriptionId:_:)`: `PUT /v2/webhooks/subscriptions/{subscriptionId}`
- `delete(subscriptionId:)`: `DELETE /v2/webhooks/subscriptions/{subscriptionId}`
- `signatureKey(subscriptionId:_:)`: `POST /v2/webhooks/subscriptions/{subscriptionId}/signature-key`
- `test(subscriptionId:_:)`: `POST /v2/webhooks/subscriptions/{subscriptionId}/test`

## Laws

- `Square.API.Laws.reads(_:)`

## Left out

- Webhook events: the description gives their shapes and no call for them, and the package checks no webhook signature.
- The sign-in page `https://connect.squareup.com/oauth2/authorize`, which a browser opens and no program calls.

## Notice

`Tests/Fixtures/openapi.json` is Square's own description, Copyright © Square, Inc., under the Apache License 2.0. It keeps that licence, and its `LICENSE` stands beside it. Our AGPL and commercial licence cover only what we add. This package is independent of Square.
