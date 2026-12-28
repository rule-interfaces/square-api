public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var cancel: SquareContracts3.Payments.Cancel { get }
            func list(_ query: SquareContracts3.Payments.Request.ListQuery) async throws(Square.Failure) -> Square.ListPaymentsResponse
            func create(_ request: SquareContracts3.Payments.Request.Create) async throws(Square.Failure) -> Square.CreatePaymentResponse
            func get(paymentId: String) async throws(Square.Failure) -> Square.GetPaymentResponse
            func update(paymentId: String, _ request: SquareContracts3.Payments.Request.Update) async throws(Square.Failure) -> Square.UpdatePaymentResponse
            func cancelPaymentId(paymentId: String) async throws(Square.Failure) -> Square.CancelPaymentResponse
            func complete(paymentId: String, _ request: SquareContracts3.Payments.Request.Complete) async throws(Square.Failure) -> Square.CompletePaymentResponse
        }
    }
}

extension SquareContracts3.Payments: HTTP.Interface {}

extension SquareContracts3.Payments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payments"
        HTTP.Query.form(SquareContracts3.Payments.Request.ListQuery.self)
    }
}

extension SquareContracts3.Payments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments"
        HTTP.Body.json(SquareContracts3.Payments.Request.Create.self)
    }
}

extension SquareContracts3.Payments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payments"
        \.paymentId
    }
}

extension SquareContracts3.Payments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/payments"
        \.paymentId
        HTTP.Body.json(SquareContracts3.Payments.Request.Update.self)
    }
}

extension SquareContracts3.Payments.CancelPaymentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments"
        \.paymentId
        "cancel"
    }
}

extension SquareContracts3.Payments.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments"
        \.paymentId
        "complete"
        HTTP.Body.json(SquareContracts3.Payments.Request.Complete.self)
    }
}

extension SquareContracts3.Payments {
    public enum Request {}
}

extension SquareContracts3.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortOrder: String?
        public var cursor: String?
        public var locationId: String?
        public var total: Int64?
        @Named("last_4")
        public var last4: String?
        public var cardBrand: String?
        public var limit: Int64?
        public var isOfflinePayment: Bool?
        public var offlineBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var offlineEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortField: SquareContracts3.Payments.Request.ListQuery.SortField?

        public init(
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: String? = nil,
            cursor: String? = nil,
            locationId: String? = nil,
            total: Int64? = nil,
            last4: String? = nil,
            cardBrand: String? = nil,
            limit: Int64? = nil,
            isOfflinePayment: Bool? = nil,
            offlineBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            offlineEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortField: SquareContracts3.Payments.Request.ListQuery.SortField? = nil
        ) {
            self.beginTime = beginTime
            self.endTime = endTime
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.locationId = locationId
            self.total = total
            self.last4 = last4
            self.cardBrand = cardBrand
            self.limit = limit
            self.isOfflinePayment = isOfflinePayment
            self.offlineBeginTime = offlineBeginTime
            self.offlineEndTime = offlineEndTime
            self.updatedAtBeginTime = updatedAtBeginTime
            self.updatedAtEndTime = updatedAtEndTime
            self.sortField = sortField
        }
    }
}

extension SquareContracts3.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sourceId: String
        public var idempotencyKey: String
        public var amountMoney: Square.Money?
        public var tipMoney: Square.Money?
        public var appFeeMoney: Square.Money?
        public var appFeeAllocations: [JSON]?
        public var delayDuration: String?
        public var delayAction: String?
        public var autocomplete: Bool?
        public var orderId: String?
        public var customerId: String?
        public var locationId: String?
        public var teamMemberId: String?
        public var referenceId: String?
        public var verificationToken: String?
        public var acceptPartialAuthorization: Bool?
        public var buyerEmailAddress: String?
        public var buyerPhoneNumber: String?
        public var billingAddress: Square.Address?
        public var shippingAddress: Square.Address?
        public var note: String?
        public var statementDescriptionIdentifier: String?
        public var cashDetails: Square.CashPaymentDetails?
        public var externalDetails: Square.ExternalPaymentDetails?
        public var customerDetails: Square.CustomerDetails?
        public var offlinePaymentDetails: Square.OfflinePaymentDetails?

        @inline(never)
        public init(
            sourceId: String,
            idempotencyKey: String,
            amountMoney: Square.Money? = nil,
            tipMoney: Square.Money? = nil,
            appFeeMoney: Square.Money? = nil,
            appFeeAllocations: [JSON]? = nil,
            delayDuration: String? = nil,
            delayAction: String? = nil,
            autocomplete: Bool? = nil,
            orderId: String? = nil,
            customerId: String? = nil,
            locationId: String? = nil,
            teamMemberId: String? = nil,
            referenceId: String? = nil,
            verificationToken: String? = nil,
            acceptPartialAuthorization: Bool? = nil,
            buyerEmailAddress: String? = nil,
            buyerPhoneNumber: String? = nil,
            billingAddress: Square.Address? = nil,
            shippingAddress: Square.Address? = nil,
            note: String? = nil,
            statementDescriptionIdentifier: String? = nil,
            cashDetails: Square.CashPaymentDetails? = nil,
            externalDetails: Square.ExternalPaymentDetails? = nil,
            customerDetails: Square.CustomerDetails? = nil,
            offlinePaymentDetails: Square.OfflinePaymentDetails? = nil
        ) {
            self.sourceId = sourceId
            self.idempotencyKey = idempotencyKey
            self.amountMoney = amountMoney
            self.tipMoney = tipMoney
            self.appFeeMoney = appFeeMoney
            self.appFeeAllocations = appFeeAllocations
            self.delayDuration = delayDuration
            self.delayAction = delayAction
            self.autocomplete = autocomplete
            self.orderId = orderId
            self.customerId = customerId
            self.locationId = locationId
            self.teamMemberId = teamMemberId
            self.referenceId = referenceId
            self.verificationToken = verificationToken
            self.acceptPartialAuthorization = acceptPartialAuthorization
            self.buyerEmailAddress = buyerEmailAddress
            self.buyerPhoneNumber = buyerPhoneNumber
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.note = note
            self.statementDescriptionIdentifier = statementDescriptionIdentifier
            self.cashDetails = cashDetails
            self.externalDetails = externalDetails
            self.customerDetails = customerDetails
            self.offlinePaymentDetails = offlinePaymentDetails
        }
    }
}

extension SquareContracts3.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var payment: Square.Indirect<Square.Payment>?

        public init(idempotencyKey: String, payment: Square.Indirect<Square.Payment>? = nil) {
            self.idempotencyKey = idempotencyKey
            self.payment = payment
        }
    }
}

extension SquareContracts3.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public var versionToken: String?

        public init(versionToken: String? = nil) {
            self.versionToken = versionToken
        }
    }
}

extension SquareContracts3.Payments.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension SquareContracts3.Payments.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "CREATED_AT"
        case offlineCreatedAt = "OFFLINE_CREATED_AT"
        case updatedAt = "UPDATED_AT"
    }
}
