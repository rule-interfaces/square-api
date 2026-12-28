# The description

`openapi.json` is `api.json` of https://github.com/square/connect-api-specification at commit 1bf7ef5bb41fd5700809c690f1847e31b4d92437 (14 December 2026), read on 28 December 2026. It is pinned unchanged.

Copyright © Square, Inc., Apache License 2.0: `LICENSE` beside it is the vendor's, unchanged.

The generated code follows the file with the corrections of `profile.json`, each with its source:

- The two addresses, production and sandbox, are those the file states in `x-server-configuration`.
- `POST /oauth2/revoke` states a security requirement that is no list. The call asks for the application's secret, as its own description says.
- The file refers to `AppFeeAllocation` and `CurrencyExchange` and defines neither. Both are left open, as Square's own library (square/square-nodejs-sdk, aad8a69) leaves them.
- `GET /v2/gift-cards/{id}` names the identifier that the two other calls of a gift card name `gift_card_id`.
- A vendor contact's `ordinal` is not required, because four of the file's own examples of replies leave it out.
- The collection reads are marked as lists.
- Times that the file describes only in words (RFC 3339, `YYYY-MM-DD`) are typed as such.
- Tokens, secrets and signature keys are marked as values that may stand in no log.

Four of the file's examples do not fit its own schemas and are not read by the tests: `ListLoyaltyProgramsResponse` and `RetrieveLoyaltyProgramResponse` quote the number `catalog_version`, `BulkRetrieveChannelsResponse` gives an error without its `category`, and `SearchCatalogItemsResponse` has a `null` in a list of texts.
