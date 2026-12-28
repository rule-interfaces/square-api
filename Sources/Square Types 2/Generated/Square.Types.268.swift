public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checkout: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var checkoutPageUrl: String?
        public var askForShippingAddress: Bool?
        public var merchantSupportEmail: String?
        public var prePopulateBuyerEmail: String?
        public var prePopulateShippingAddress: Square.Address?
        public var redirectUrl: String?
        public var order: Square.Order?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var additionalRecipients: [Square.AdditionalRecipient]?

        @inline(never)
        public init(
            id: String? = nil,
            checkoutPageUrl: String? = nil,
            askForShippingAddress: Bool? = nil,
            merchantSupportEmail: String? = nil,
            prePopulateBuyerEmail: String? = nil,
            prePopulateShippingAddress: Square.Address? = nil,
            redirectUrl: String? = nil,
            order: Square.Order? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additionalRecipients: [Square.AdditionalRecipient]? = nil
        ) {
            self.id = id
            self.checkoutPageUrl = checkoutPageUrl
            self.askForShippingAddress = askForShippingAddress
            self.merchantSupportEmail = merchantSupportEmail
            self.prePopulateBuyerEmail = prePopulateBuyerEmail
            self.prePopulateShippingAddress = prePopulateShippingAddress
            self.redirectUrl = redirectUrl
            self.order = order
            self.createdAt = createdAt
            self.additionalRecipients = additionalRecipients
        }
    }
}
