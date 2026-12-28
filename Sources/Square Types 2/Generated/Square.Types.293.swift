public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentRefund: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amountMoney: Square.Money
        public var status: String?
        public var locationId: String?
        public var unlinked: Bool?
        public var destinationType: String?
        public var destinationDetails: Square.DestinationDetails?
        public var appFeeMoney: Square.Money?
        public var appFeeAllocations: [JSON]?
        public var processingFee: [Square.ProcessingFee]?
        public var paymentId: String?
        public var orderId: String?
        public var reason: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var teamMemberId: String?
        public var terminalRefundId: String?

        @inline(never)
        public init(
            id: String,
            amountMoney: Square.Money,
            status: String? = nil,
            locationId: String? = nil,
            unlinked: Bool? = nil,
            destinationType: String? = nil,
            destinationDetails: Square.DestinationDetails? = nil,
            appFeeMoney: Square.Money? = nil,
            appFeeAllocations: [JSON]? = nil,
            processingFee: [Square.ProcessingFee]? = nil,
            paymentId: String? = nil,
            orderId: String? = nil,
            reason: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            teamMemberId: String? = nil,
            terminalRefundId: String? = nil
        ) {
            self.id = id
            self.amountMoney = amountMoney
            self.status = status
            self.locationId = locationId
            self.unlinked = unlinked
            self.destinationType = destinationType
            self.destinationDetails = destinationDetails
            self.appFeeMoney = appFeeMoney
            self.appFeeAllocations = appFeeAllocations
            self.processingFee = processingFee
            self.paymentId = paymentId
            self.orderId = orderId
            self.reason = reason
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.teamMemberId = teamMemberId
            self.terminalRefundId = terminalRefundId
        }
    }
}
