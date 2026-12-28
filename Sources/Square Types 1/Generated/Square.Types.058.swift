public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerDetails: Hashable, Sendable, JSON.Coded {
        public var customerInitiated: Bool?
        public var sellerKeyedIn: Bool?

        public init(customerInitiated: Bool? = nil, sellerKeyedIn: Bool? = nil) {
            self.customerInitiated = customerInitiated
            self.sellerKeyedIn = sellerKeyedIn
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfflinePaymentDetails: Hashable, Sendable, JSON.Coded {
        public var clientCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(clientCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.clientCreatedAt = clientCreatedAt
        }
    }
}
