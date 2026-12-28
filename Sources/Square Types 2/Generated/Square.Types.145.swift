public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLink: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var id: String?
        public var description: String?
        public var orderId: String?
        public var checkoutOptions: Square.CheckoutOptions?
        public var prePopulatedData: Square.PrePopulatedData?
        public var url: String?
        public var longUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var paymentNote: String?

        @inline(never)
        public init(
            version: Int64,
            id: String? = nil,
            description: String? = nil,
            orderId: String? = nil,
            checkoutOptions: Square.CheckoutOptions? = nil,
            prePopulatedData: Square.PrePopulatedData? = nil,
            url: String? = nil,
            longUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentNote: String? = nil
        ) {
            self.version = version
            self.id = id
            self.description = description
            self.orderId = orderId
            self.checkoutOptions = checkoutOptions
            self.prePopulatedData = prePopulatedData
            self.url = url
            self.longUrl = longUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.paymentNote = paymentNote
        }
    }
}
