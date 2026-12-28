public import Coder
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
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.Refunds.Request.ListQuery) async throws(Square.Failure) -> Square.ListPaymentRefundsResponse
            func create(_ request: SquareContracts3.Refunds.Request.Create) async throws(Square.Failure) -> Square.RefundPaymentResponse
            func get(refundId: String) async throws(Square.Failure) -> Square.GetPaymentRefundResponse
        }
    }
}

extension SquareContracts3.Refunds: HTTP.Interface {}

extension SquareContracts3.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/refunds"
        HTTP.Query.form(SquareContracts3.Refunds.Request.ListQuery.self)
    }
}

extension SquareContracts3.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/refunds"
        HTTP.Body.json(SquareContracts3.Refunds.Request.Create.self)
    }
}

extension SquareContracts3.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/refunds"
        \.refundId
    }
}

extension SquareContracts3.Refunds {
    public enum Request {}
}

extension SquareContracts3.Refunds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortOrder: String?
        public var cursor: String?
        public var locationId: String?
        public var status: String?
        public var sourceType: String?
        public var limit: Int64?
        public var updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortField: SquareContracts3.Refunds.Request.ListQuery.SortField?

        public init(
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: String? = nil,
            cursor: String? = nil,
            locationId: String? = nil,
            status: String? = nil,
            sourceType: String? = nil,
            limit: Int64? = nil,
            updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortField: SquareContracts3.Refunds.Request.ListQuery.SortField? = nil
        ) {
            self.beginTime = beginTime
            self.endTime = endTime
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.locationId = locationId
            self.status = status
            self.sourceType = sourceType
            self.limit = limit
            self.updatedAtBeginTime = updatedAtBeginTime
            self.updatedAtEndTime = updatedAtEndTime
            self.sortField = sortField
        }
    }
}

extension SquareContracts3.Refunds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var amountMoney: Square.Money
        public var appFeeMoney: Square.Money?
        public var appFeeAllocations: [JSON]?
        public var paymentId: String?
        public var destinationId: String?
        public var unlinked: Bool?
        public var locationId: String?
        public var customerId: String?
        public var reason: String?
        public var paymentVersionToken: String?
        public var teamMemberId: String?
        public var cashDetails: Square.DestinationDetailsCashRefundDetails?
        public var externalDetails: Square.DestinationDetailsExternalRefundDetails?

        public init(
            idempotencyKey: String,
            amountMoney: Square.Money,
            appFeeMoney: Square.Money? = nil,
            appFeeAllocations: [JSON]? = nil,
            paymentId: String? = nil,
            destinationId: String? = nil,
            unlinked: Bool? = nil,
            locationId: String? = nil,
            customerId: String? = nil,
            reason: String? = nil,
            paymentVersionToken: String? = nil,
            teamMemberId: String? = nil,
            cashDetails: Square.DestinationDetailsCashRefundDetails? = nil,
            externalDetails: Square.DestinationDetailsExternalRefundDetails? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.amountMoney = amountMoney
            self.appFeeMoney = appFeeMoney
            self.appFeeAllocations = appFeeAllocations
            self.paymentId = paymentId
            self.destinationId = destinationId
            self.unlinked = unlinked
            self.locationId = locationId
            self.customerId = customerId
            self.reason = reason
            self.paymentVersionToken = paymentVersionToken
            self.teamMemberId = teamMemberId
            self.cashDetails = cashDetails
            self.externalDetails = externalDetails
        }
    }
}

extension SquareContracts3.Refunds.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension SquareContracts3.Refunds.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "CREATED_AT"
        case updatedAt = "UPDATED_AT"
    }
}
