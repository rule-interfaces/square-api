public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var category: Square.Error.Category
        public var code: Square.Error.Code
        public var detail: String?
        public var field: String?

        public init(category: Square.Error.Category, code: Square.Error.Code, detail: String? = nil, field: String? = nil) {
            self.category = category
            self.code = code
            self.detail = detail
            self.field = field
        }
    }
}

extension Square.Error.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_ERROR": .apiError
            case "AUTHENTICATION_ERROR": .authenticationError
            case "INVALID_REQUEST_ERROR": .invalidRequestError
            case "RATE_LIMIT_ERROR": .rateLimitError
            case "PAYMENT_METHOD_ERROR": .paymentMethodError
            case "REFUND_ERROR": .refundError
            case "MERCHANT_SUBSCRIPTION_ERROR": .merchantSubscriptionError
            case "EXTERNAL_VENDOR_ERROR": .externalVendorError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiError: "API_ERROR"
        case .authenticationError: "AUTHENTICATION_ERROR"
        case .invalidRequestError: "INVALID_REQUEST_ERROR"
        case .rateLimitError: "RATE_LIMIT_ERROR"
        case .paymentMethodError: "PAYMENT_METHOD_ERROR"
        case .refundError: "REFUND_ERROR"
        case .merchantSubscriptionError: "MERCHANT_SUBSCRIPTION_ERROR"
        case .externalVendorError: "EXTERNAL_VENDOR_ERROR"
        case .other(let value): value
        }
    }
}

extension Square.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERNAL_SERVER_ERROR": .internalServerError
            case "UNAUTHORIZED": .unauthorized
            case "ACCESS_TOKEN_EXPIRED": .accessTokenExpired
            case "ACCESS_TOKEN_REVOKED": .accessTokenRevoked
            case "CLIENT_DISABLED": .clientDisabled
            case "FORBIDDEN": .forbidden
            case "INSUFFICIENT_SCOPES": .insufficientScopes
            case "APPLICATION_DISABLED": .applicationDisabled
            case "V1_APPLICATION": .v1Application
            case "V1_ACCESS_TOKEN": .v1AccessToken
            case "CARD_PROCESSING_NOT_ENABLED": .cardProcessingNotEnabled
            case "MERCHANT_SUBSCRIPTION_NOT_FOUND": .merchantSubscriptionNotFound
            case "BAD_REQUEST": .badRequest
            case "MISSING_REQUIRED_PARAMETER": .missingRequiredParameter
            case "INCORRECT_TYPE": .incorrectType
            case "INVALID_TIME": .invalidTime
            case "INVALID_TIME_RANGE": .invalidTimeRange
            case "INVALID_VALUE": .invalidValue
            case "INVALID_CURSOR": .invalidCursor
            case "UNKNOWN_QUERY_PARAMETER": .unknownQueryParameter
            case "CONFLICTING_PARAMETERS": .conflictingParameters
            case "EXPECTED_JSON_BODY": .expectedJsonBody
            case "INVALID_SORT_ORDER": .invalidSortOrder
            case "VALUE_REGEX_MISMATCH": .valueRegexMismatch
            case "VALUE_TOO_SHORT": .valueTooShort
            case "VALUE_TOO_LONG": .valueTooLong
            case "VALUE_TOO_LOW": .valueTooLow
            case "VALUE_TOO_HIGH": .valueTooHigh
            case "VALUE_EMPTY": .valueEmpty
            case "ARRAY_LENGTH_TOO_LONG": .arrayLengthTooLong
            case "ARRAY_LENGTH_TOO_SHORT": .arrayLengthTooShort
            case "ARRAY_EMPTY": .arrayEmpty
            case "EXPECTED_BOOLEAN": .expectedBoolean
            case "EXPECTED_INTEGER": .expectedInteger
            case "EXPECTED_FLOAT": .expectedFloat
            case "EXPECTED_STRING": .expectedString
            case "EXPECTED_OBJECT": .expectedObject
            case "EXPECTED_ARRAY": .expectedArray
            case "EXPECTED_MAP": .expectedMap
            case "EXPECTED_BASE64_ENCODED_BYTE_ARRAY": .expectedBase64EncodedByteArray
            case "INVALID_ARRAY_VALUE": .invalidArrayValue
            case "INVALID_ENUM_VALUE": .invalidEnumValue
            case "INVALID_CONTENT_TYPE": .invalidContentType
            case "INVALID_FORM_VALUE": .invalidFormValue
            case "CUSTOMER_NOT_FOUND": .customerNotFound
            case "ONE_INSTRUMENT_EXPECTED": .oneInstrumentExpected
            case "NO_FIELDS_SET": .noFieldsSet
            case "TOO_MANY_MAP_ENTRIES": .tooManyMapEntries
            case "MAP_KEY_LENGTH_TOO_SHORT": .mapKeyLengthTooShort
            case "MAP_KEY_LENGTH_TOO_LONG": .mapKeyLengthTooLong
            case "CUSTOMER_MISSING_NAME": .customerMissingName
            case "CUSTOMER_MISSING_EMAIL": .customerMissingEmail
            case "INVALID_PAUSE_LENGTH": .invalidPauseLength
            case "INVALID_DATE": .invalidDate
            case "UNSUPPORTED_COUNTRY": .unsupportedCountry
            case "UNSUPPORTED_CURRENCY": .unsupportedCurrency
            case "APPLE_TTP_PIN_TOKEN": .appleTtpPinToken
            case "CARD_EXPIRED": .cardExpired
            case "INVALID_EXPIRATION": .invalidExpiration
            case "INVALID_EXPIRATION_YEAR": .invalidExpirationYear
            case "INVALID_EXPIRATION_DATE": .invalidExpirationDate
            case "UNSUPPORTED_CARD_BRAND": .unsupportedCardBrand
            case "UNSUPPORTED_ENTRY_METHOD": .unsupportedEntryMethod
            case "INVALID_ENCRYPTED_CARD": .invalidEncryptedCard
            case "INVALID_CARD": .invalidCard
            case "PAYMENT_AMOUNT_MISMATCH": .paymentAmountMismatch
            case "GENERIC_DECLINE": .genericDecline
            case "CVV_FAILURE": .cvvFailure
            case "ADDRESS_VERIFICATION_FAILURE": .addressVerificationFailure
            case "INVALID_ACCOUNT": .invalidAccount
            case "CURRENCY_MISMATCH": .currencyMismatch
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            case "INSUFFICIENT_PERMISSIONS": .insufficientPermissions
            case "CARDHOLDER_INSUFFICIENT_PERMISSIONS": .cardholderInsufficientPermissions
            case "INVALID_LOCATION": .invalidLocation
            case "TRANSACTION_LIMIT": .transactionLimit
            case "VOICE_FAILURE": .voiceFailure
            case "PAN_FAILURE": .panFailure
            case "EXPIRATION_FAILURE": .expirationFailure
            case "CARD_NOT_SUPPORTED": .cardNotSupported
            case "READER_DECLINED": .readerDeclined
            case "INVALID_PIN": .invalidPin
            case "MISSING_PIN": .missingPin
            case "MISSING_ACCOUNT_TYPE": .missingAccountType
            case "INVALID_POSTAL_CODE": .invalidPostalCode
            case "INVALID_FEES": .invalidFees
            case "MANUALLY_ENTERED_PAYMENT_NOT_SUPPORTED": .manuallyEnteredPaymentNotSupported
            case "PAYMENT_LIMIT_EXCEEDED": .paymentLimitExceeded
            case "GIFT_CARD_AVAILABLE_AMOUNT": .giftCardAvailableAmount
            case "ACCOUNT_UNUSABLE": .accountUnusable
            case "BUYER_REFUSED_PAYMENT": .buyerRefusedPayment
            case "DELAYED_TRANSACTION_EXPIRED": .delayedTransactionExpired
            case "DELAYED_TRANSACTION_CANCELED": .delayedTransactionCanceled
            case "DELAYED_TRANSACTION_CAPTURED": .delayedTransactionCaptured
            case "DELAYED_TRANSACTION_FAILED": .delayedTransactionFailed
            case "CARD_TOKEN_EXPIRED": .cardTokenExpired
            case "CARD_TOKEN_USED": .cardTokenUsed
            case "AMOUNT_TOO_HIGH": .amountTooHigh
            case "AMOUNT_TOO_LOW": .amountTooLow
            case "UNSUPPORTED_INSTRUMENT_TYPE": .unsupportedInstrumentType
            case "REFUND_AMOUNT_INVALID": .refundAmountInvalid
            case "REFUND_ALREADY_PENDING": .refundAlreadyPending
            case "PAYMENT_NOT_REFUNDABLE": .paymentNotRefundable
            case "PAYMENT_NOT_REFUNDABLE_DUE_TO_DISPUTE": .paymentNotRefundableDueToDispute
            case "REFUND_ERROR_PAYMENT_NEEDS_COMPLETION": .refundErrorPaymentNeedsCompletion
            case "REFUND_DECLINED": .refundDeclined
            case "INSUFFICIENT_PERMISSIONS_FOR_REFUND": .insufficientPermissionsForRefund
            case "INVALID_CARD_DATA": .invalidCardData
            case "SOURCE_USED": .sourceUsed
            case "SOURCE_EXPIRED": .sourceExpired
            case "UNSUPPORTED_LOYALTY_REWARD_TIER": .unsupportedLoyaltyRewardTier
            case "LOCATION_MISMATCH": .locationMismatch
            case "ORDER_UNPAID_NOT_RETURNABLE": .orderUnpaidNotReturnable
            case "PARTIAL_PAYMENT_DELAY_CAPTURE_NOT_SUPPORTED": .partialPaymentDelayCaptureNotSupported
            case "IDEMPOTENCY_KEY_REUSED": .idempotencyKeyReused
            case "UNEXPECTED_VALUE": .unexpectedValue
            case "SANDBOX_NOT_SUPPORTED": .sandboxNotSupported
            case "INVALID_EMAIL_ADDRESS": .invalidEmailAddress
            case "INVALID_PHONE_NUMBER": .invalidPhoneNumber
            case "CHECKOUT_EXPIRED": .checkoutExpired
            case "BAD_CERTIFICATE": .badCertificate
            case "INVALID_SQUARE_VERSION_FORMAT": .invalidSquareVersionFormat
            case "API_VERSION_INCOMPATIBLE": .apiVersionIncompatible
            case "CARD_PRESENCE_REQUIRED": .cardPresenceRequired
            case "UNSUPPORTED_SOURCE_TYPE": .unsupportedSourceType
            case "CARD_MISMATCH": .cardMismatch
            case "PLAID_ERROR": .plaidError
            case "PLAID_ERROR_ITEM_LOGIN_REQUIRED": .plaidErrorItemLoginRequired
            case "PLAID_ERROR_RATE_LIMIT": .plaidErrorRateLimit
            case "PLAID_ERROR_INVALID_ACCESS_TOKEN": .plaidErrorInvalidAccessToken
            case "PLAID_ERROR_INVALID_ACCOUNT_ID": .plaidErrorInvalidAccountId
            case "PLAID_ERROR_NO_ACCOUNTS": .plaidErrorNoAccounts
            case "PLAID_ERROR_ITEM_NOT_FOUND": .plaidErrorItemNotFound
            case "PLAID_ERROR_INSUFFICIENT_CREDENTIALS": .plaidErrorInsufficientCredentials
            case "PLAID_ERROR_ITEM_NOT_SUPPORTED": .plaidErrorItemNotSupported
            case "PLAID_ERROR_PRODUCT_NOT_READY": .plaidErrorProductNotReady
            case "PAYMENT_SOURCE_NOT_ENABLED_FOR_TARGET": .paymentSourceNotEnabledForTarget
            case "CARD_DECLINED": .cardDeclined
            case "VERIFY_CVV_FAILURE": .verifyCvvFailure
            case "VERIFY_AVS_FAILURE": .verifyAvsFailure
            case "CARD_DECLINED_CALL_ISSUER": .cardDeclinedCallIssuer
            case "CARD_DECLINED_VERIFICATION_REQUIRED": .cardDeclinedVerificationRequired
            case "BAD_EXPIRATION": .badExpiration
            case "CHIP_INSERTION_REQUIRED": .chipInsertionRequired
            case "ALLOWABLE_PIN_TRIES_EXCEEDED": .allowablePinTriesExceeded
            case "RESERVATION_DECLINED": .reservationDeclined
            case "UNKNOWN_BODY_PARAMETER": .unknownBodyParameter
            case "CART_INELIGIBLE_FOR_EBT": .cartIneligibleForEbt
            case "NOT_FOUND": .notFound
            case "APPLE_PAYMENT_PROCESSING_CERTIFICATE_HASH_NOT_FOUND": .applePaymentProcessingCertificateHashNotFound
            case "METHOD_NOT_ALLOWED": .methodNotAllowed
            case "NOT_ACCEPTABLE": .notAcceptable
            case "REQUEST_TIMEOUT": .requestTimeout
            case "CONFLICT": .conflict
            case "GONE": .gone
            case "REQUEST_ENTITY_TOO_LARGE": .requestEntityTooLarge
            case "UNSUPPORTED_MEDIA_TYPE": .unsupportedMediaType
            case "UNPROCESSABLE_ENTITY": .unprocessableEntity
            case "RATE_LIMITED": .rateLimited
            case "NOT_IMPLEMENTED": .notImplemented
            case "BAD_GATEWAY": .badGateway
            case "SERVICE_UNAVAILABLE": .serviceUnavailable
            case "TEMPORARY_ERROR": .temporaryError
            case "GATEWAY_TIMEOUT": .gatewayTimeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .internalServerError: "INTERNAL_SERVER_ERROR"
        case .unauthorized: "UNAUTHORIZED"
        case .accessTokenExpired: "ACCESS_TOKEN_EXPIRED"
        case .accessTokenRevoked: "ACCESS_TOKEN_REVOKED"
        case .clientDisabled: "CLIENT_DISABLED"
        case .forbidden: "FORBIDDEN"
        case .insufficientScopes: "INSUFFICIENT_SCOPES"
        case .applicationDisabled: "APPLICATION_DISABLED"
        case .v1Application: "V1_APPLICATION"
        case .v1AccessToken: "V1_ACCESS_TOKEN"
        case .cardProcessingNotEnabled: "CARD_PROCESSING_NOT_ENABLED"
        case .merchantSubscriptionNotFound: "MERCHANT_SUBSCRIPTION_NOT_FOUND"
        case .badRequest: "BAD_REQUEST"
        case .missingRequiredParameter: "MISSING_REQUIRED_PARAMETER"
        case .incorrectType: "INCORRECT_TYPE"
        case .invalidTime: "INVALID_TIME"
        case .invalidTimeRange: "INVALID_TIME_RANGE"
        case .invalidValue: "INVALID_VALUE"
        case .invalidCursor: "INVALID_CURSOR"
        case .unknownQueryParameter: "UNKNOWN_QUERY_PARAMETER"
        case .conflictingParameters: "CONFLICTING_PARAMETERS"
        case .expectedJsonBody: "EXPECTED_JSON_BODY"
        case .invalidSortOrder: "INVALID_SORT_ORDER"
        case .valueRegexMismatch: "VALUE_REGEX_MISMATCH"
        case .valueTooShort: "VALUE_TOO_SHORT"
        case .valueTooLong: "VALUE_TOO_LONG"
        case .valueTooLow: "VALUE_TOO_LOW"
        case .valueTooHigh: "VALUE_TOO_HIGH"
        case .valueEmpty: "VALUE_EMPTY"
        case .arrayLengthTooLong: "ARRAY_LENGTH_TOO_LONG"
        case .arrayLengthTooShort: "ARRAY_LENGTH_TOO_SHORT"
        case .arrayEmpty: "ARRAY_EMPTY"
        case .expectedBoolean: "EXPECTED_BOOLEAN"
        case .expectedInteger: "EXPECTED_INTEGER"
        case .expectedFloat: "EXPECTED_FLOAT"
        case .expectedString: "EXPECTED_STRING"
        case .expectedObject: "EXPECTED_OBJECT"
        case .expectedArray: "EXPECTED_ARRAY"
        case .expectedMap: "EXPECTED_MAP"
        case .expectedBase64EncodedByteArray: "EXPECTED_BASE64_ENCODED_BYTE_ARRAY"
        case .invalidArrayValue: "INVALID_ARRAY_VALUE"
        case .invalidEnumValue: "INVALID_ENUM_VALUE"
        case .invalidContentType: "INVALID_CONTENT_TYPE"
        case .invalidFormValue: "INVALID_FORM_VALUE"
        case .customerNotFound: "CUSTOMER_NOT_FOUND"
        case .oneInstrumentExpected: "ONE_INSTRUMENT_EXPECTED"
        case .noFieldsSet: "NO_FIELDS_SET"
        case .tooManyMapEntries: "TOO_MANY_MAP_ENTRIES"
        case .mapKeyLengthTooShort: "MAP_KEY_LENGTH_TOO_SHORT"
        case .mapKeyLengthTooLong: "MAP_KEY_LENGTH_TOO_LONG"
        case .customerMissingName: "CUSTOMER_MISSING_NAME"
        case .customerMissingEmail: "CUSTOMER_MISSING_EMAIL"
        case .invalidPauseLength: "INVALID_PAUSE_LENGTH"
        case .invalidDate: "INVALID_DATE"
        case .unsupportedCountry: "UNSUPPORTED_COUNTRY"
        case .unsupportedCurrency: "UNSUPPORTED_CURRENCY"
        case .appleTtpPinToken: "APPLE_TTP_PIN_TOKEN"
        case .cardExpired: "CARD_EXPIRED"
        case .invalidExpiration: "INVALID_EXPIRATION"
        case .invalidExpirationYear: "INVALID_EXPIRATION_YEAR"
        case .invalidExpirationDate: "INVALID_EXPIRATION_DATE"
        case .unsupportedCardBrand: "UNSUPPORTED_CARD_BRAND"
        case .unsupportedEntryMethod: "UNSUPPORTED_ENTRY_METHOD"
        case .invalidEncryptedCard: "INVALID_ENCRYPTED_CARD"
        case .invalidCard: "INVALID_CARD"
        case .paymentAmountMismatch: "PAYMENT_AMOUNT_MISMATCH"
        case .genericDecline: "GENERIC_DECLINE"
        case .cvvFailure: "CVV_FAILURE"
        case .addressVerificationFailure: "ADDRESS_VERIFICATION_FAILURE"
        case .invalidAccount: "INVALID_ACCOUNT"
        case .currencyMismatch: "CURRENCY_MISMATCH"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .insufficientPermissions: "INSUFFICIENT_PERMISSIONS"
        case .cardholderInsufficientPermissions: "CARDHOLDER_INSUFFICIENT_PERMISSIONS"
        case .invalidLocation: "INVALID_LOCATION"
        case .transactionLimit: "TRANSACTION_LIMIT"
        case .voiceFailure: "VOICE_FAILURE"
        case .panFailure: "PAN_FAILURE"
        case .expirationFailure: "EXPIRATION_FAILURE"
        case .cardNotSupported: "CARD_NOT_SUPPORTED"
        case .readerDeclined: "READER_DECLINED"
        case .invalidPin: "INVALID_PIN"
        case .missingPin: "MISSING_PIN"
        case .missingAccountType: "MISSING_ACCOUNT_TYPE"
        case .invalidPostalCode: "INVALID_POSTAL_CODE"
        case .invalidFees: "INVALID_FEES"
        case .manuallyEnteredPaymentNotSupported: "MANUALLY_ENTERED_PAYMENT_NOT_SUPPORTED"
        case .paymentLimitExceeded: "PAYMENT_LIMIT_EXCEEDED"
        case .giftCardAvailableAmount: "GIFT_CARD_AVAILABLE_AMOUNT"
        case .accountUnusable: "ACCOUNT_UNUSABLE"
        case .buyerRefusedPayment: "BUYER_REFUSED_PAYMENT"
        case .delayedTransactionExpired: "DELAYED_TRANSACTION_EXPIRED"
        case .delayedTransactionCanceled: "DELAYED_TRANSACTION_CANCELED"
        case .delayedTransactionCaptured: "DELAYED_TRANSACTION_CAPTURED"
        case .delayedTransactionFailed: "DELAYED_TRANSACTION_FAILED"
        case .cardTokenExpired: "CARD_TOKEN_EXPIRED"
        case .cardTokenUsed: "CARD_TOKEN_USED"
        case .amountTooHigh: "AMOUNT_TOO_HIGH"
        case .amountTooLow: "AMOUNT_TOO_LOW"
        case .unsupportedInstrumentType: "UNSUPPORTED_INSTRUMENT_TYPE"
        case .refundAmountInvalid: "REFUND_AMOUNT_INVALID"
        case .refundAlreadyPending: "REFUND_ALREADY_PENDING"
        case .paymentNotRefundable: "PAYMENT_NOT_REFUNDABLE"
        case .paymentNotRefundableDueToDispute: "PAYMENT_NOT_REFUNDABLE_DUE_TO_DISPUTE"
        case .refundErrorPaymentNeedsCompletion: "REFUND_ERROR_PAYMENT_NEEDS_COMPLETION"
        case .refundDeclined: "REFUND_DECLINED"
        case .insufficientPermissionsForRefund: "INSUFFICIENT_PERMISSIONS_FOR_REFUND"
        case .invalidCardData: "INVALID_CARD_DATA"
        case .sourceUsed: "SOURCE_USED"
        case .sourceExpired: "SOURCE_EXPIRED"
        case .unsupportedLoyaltyRewardTier: "UNSUPPORTED_LOYALTY_REWARD_TIER"
        case .locationMismatch: "LOCATION_MISMATCH"
        case .orderUnpaidNotReturnable: "ORDER_UNPAID_NOT_RETURNABLE"
        case .partialPaymentDelayCaptureNotSupported: "PARTIAL_PAYMENT_DELAY_CAPTURE_NOT_SUPPORTED"
        case .idempotencyKeyReused: "IDEMPOTENCY_KEY_REUSED"
        case .unexpectedValue: "UNEXPECTED_VALUE"
        case .sandboxNotSupported: "SANDBOX_NOT_SUPPORTED"
        case .invalidEmailAddress: "INVALID_EMAIL_ADDRESS"
        case .invalidPhoneNumber: "INVALID_PHONE_NUMBER"
        case .checkoutExpired: "CHECKOUT_EXPIRED"
        case .badCertificate: "BAD_CERTIFICATE"
        case .invalidSquareVersionFormat: "INVALID_SQUARE_VERSION_FORMAT"
        case .apiVersionIncompatible: "API_VERSION_INCOMPATIBLE"
        case .cardPresenceRequired: "CARD_PRESENCE_REQUIRED"
        case .unsupportedSourceType: "UNSUPPORTED_SOURCE_TYPE"
        case .cardMismatch: "CARD_MISMATCH"
        case .plaidError: "PLAID_ERROR"
        case .plaidErrorItemLoginRequired: "PLAID_ERROR_ITEM_LOGIN_REQUIRED"
        case .plaidErrorRateLimit: "PLAID_ERROR_RATE_LIMIT"
        case .plaidErrorInvalidAccessToken: "PLAID_ERROR_INVALID_ACCESS_TOKEN"
        case .plaidErrorInvalidAccountId: "PLAID_ERROR_INVALID_ACCOUNT_ID"
        case .plaidErrorNoAccounts: "PLAID_ERROR_NO_ACCOUNTS"
        case .plaidErrorItemNotFound: "PLAID_ERROR_ITEM_NOT_FOUND"
        case .plaidErrorInsufficientCredentials: "PLAID_ERROR_INSUFFICIENT_CREDENTIALS"
        case .plaidErrorItemNotSupported: "PLAID_ERROR_ITEM_NOT_SUPPORTED"
        case .plaidErrorProductNotReady: "PLAID_ERROR_PRODUCT_NOT_READY"
        case .paymentSourceNotEnabledForTarget: "PAYMENT_SOURCE_NOT_ENABLED_FOR_TARGET"
        case .cardDeclined: "CARD_DECLINED"
        case .verifyCvvFailure: "VERIFY_CVV_FAILURE"
        case .verifyAvsFailure: "VERIFY_AVS_FAILURE"
        case .cardDeclinedCallIssuer: "CARD_DECLINED_CALL_ISSUER"
        case .cardDeclinedVerificationRequired: "CARD_DECLINED_VERIFICATION_REQUIRED"
        case .badExpiration: "BAD_EXPIRATION"
        case .chipInsertionRequired: "CHIP_INSERTION_REQUIRED"
        case .allowablePinTriesExceeded: "ALLOWABLE_PIN_TRIES_EXCEEDED"
        case .reservationDeclined: "RESERVATION_DECLINED"
        case .unknownBodyParameter: "UNKNOWN_BODY_PARAMETER"
        case .cartIneligibleForEbt: "CART_INELIGIBLE_FOR_EBT"
        case .notFound: "NOT_FOUND"
        case .applePaymentProcessingCertificateHashNotFound: "APPLE_PAYMENT_PROCESSING_CERTIFICATE_HASH_NOT_FOUND"
        case .methodNotAllowed: "METHOD_NOT_ALLOWED"
        case .notAcceptable: "NOT_ACCEPTABLE"
        case .requestTimeout: "REQUEST_TIMEOUT"
        case .conflict: "CONFLICT"
        case .gone: "GONE"
        case .requestEntityTooLarge: "REQUEST_ENTITY_TOO_LARGE"
        case .unsupportedMediaType: "UNSUPPORTED_MEDIA_TYPE"
        case .unprocessableEntity: "UNPROCESSABLE_ENTITY"
        case .rateLimited: "RATE_LIMITED"
        case .notImplemented: "NOT_IMPLEMENTED"
        case .badGateway: "BAD_GATEWAY"
        case .serviceUnavailable: "SERVICE_UNAVAILABLE"
        case .temporaryError: "TEMPORARY_ERROR"
        case .gatewayTimeout: "GATEWAY_TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Square.Error {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiError
        case authenticationError
        case invalidRequestError
        case rateLimitError
        case paymentMethodError
        case refundError
        case merchantSubscriptionError
        case externalVendorError
        case other(String)
    }
}

extension Square.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case internalServerError
        case unauthorized
        case accessTokenExpired
        case accessTokenRevoked
        case clientDisabled
        case forbidden
        case insufficientScopes
        case applicationDisabled
        case v1Application
        case v1AccessToken
        case cardProcessingNotEnabled
        case merchantSubscriptionNotFound
        case badRequest
        case missingRequiredParameter
        case incorrectType
        case invalidTime
        case invalidTimeRange
        case invalidValue
        case invalidCursor
        case unknownQueryParameter
        case conflictingParameters
        case expectedJsonBody
        case invalidSortOrder
        case valueRegexMismatch
        case valueTooShort
        case valueTooLong
        case valueTooLow
        case valueTooHigh
        case valueEmpty
        case arrayLengthTooLong
        case arrayLengthTooShort
        case arrayEmpty
        case expectedBoolean
        case expectedInteger
        case expectedFloat
        case expectedString
        case expectedObject
        case expectedArray
        case expectedMap
        case expectedBase64EncodedByteArray
        case invalidArrayValue
        case invalidEnumValue
        case invalidContentType
        case invalidFormValue
        case customerNotFound
        case oneInstrumentExpected
        case noFieldsSet
        case tooManyMapEntries
        case mapKeyLengthTooShort
        case mapKeyLengthTooLong
        case customerMissingName
        case customerMissingEmail
        case invalidPauseLength
        case invalidDate
        case unsupportedCountry
        case unsupportedCurrency
        case appleTtpPinToken
        case cardExpired
        case invalidExpiration
        case invalidExpirationYear
        case invalidExpirationDate
        case unsupportedCardBrand
        case unsupportedEntryMethod
        case invalidEncryptedCard
        case invalidCard
        case paymentAmountMismatch
        case genericDecline
        case cvvFailure
        case addressVerificationFailure
        case invalidAccount
        case currencyMismatch
        case insufficientFunds
        case insufficientPermissions
        case cardholderInsufficientPermissions
        case invalidLocation
        case transactionLimit
        case voiceFailure
        case panFailure
        case expirationFailure
        case cardNotSupported
        case readerDeclined
        case invalidPin
        case missingPin
        case missingAccountType
        case invalidPostalCode
        case invalidFees
        case manuallyEnteredPaymentNotSupported
        case paymentLimitExceeded
        case giftCardAvailableAmount
        case accountUnusable
        case buyerRefusedPayment
        case delayedTransactionExpired
        case delayedTransactionCanceled
        case delayedTransactionCaptured
        case delayedTransactionFailed
        case cardTokenExpired
        case cardTokenUsed
        case amountTooHigh
        case amountTooLow
        case unsupportedInstrumentType
        case refundAmountInvalid
        case refundAlreadyPending
        case paymentNotRefundable
        case paymentNotRefundableDueToDispute
        case refundErrorPaymentNeedsCompletion
        case refundDeclined
        case insufficientPermissionsForRefund
        case invalidCardData
        case sourceUsed
        case sourceExpired
        case unsupportedLoyaltyRewardTier
        case locationMismatch
        case orderUnpaidNotReturnable
        case partialPaymentDelayCaptureNotSupported
        case idempotencyKeyReused
        case unexpectedValue
        case sandboxNotSupported
        case invalidEmailAddress
        case invalidPhoneNumber
        case checkoutExpired
        case badCertificate
        case invalidSquareVersionFormat
        case apiVersionIncompatible
        case cardPresenceRequired
        case unsupportedSourceType
        case cardMismatch
        case plaidError
        case plaidErrorItemLoginRequired
        case plaidErrorRateLimit
        case plaidErrorInvalidAccessToken
        case plaidErrorInvalidAccountId
        case plaidErrorNoAccounts
        case plaidErrorItemNotFound
        case plaidErrorInsufficientCredentials
        case plaidErrorItemNotSupported
        case plaidErrorProductNotReady
        case paymentSourceNotEnabledForTarget
        case cardDeclined
        case verifyCvvFailure
        case verifyAvsFailure
        case cardDeclinedCallIssuer
        case cardDeclinedVerificationRequired
        case badExpiration
        case chipInsertionRequired
        case allowablePinTriesExceeded
        case reservationDeclined
        case unknownBodyParameter
        case cartIneligibleForEbt
        case notFound
        case applePaymentProcessingCertificateHashNotFound
        case methodNotAllowed
        case notAcceptable
        case requestTimeout
        case conflict
        case gone
        case requestEntityTooLarge
        case unsupportedMediaType
        case unprocessableEntity
        case rateLimited
        case notImplemented
        case badGateway
        case serviceUnavailable
        case temporaryError
        case gatewayTimeout
        case other(String)
    }
}
