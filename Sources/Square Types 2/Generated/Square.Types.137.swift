public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutMerchantSettings: Hashable, Sendable, JSON.Coded {
        public var paymentMethods: Square.CheckoutMerchantSettingsPaymentMethods?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(paymentMethods: Square.CheckoutMerchantSettingsPaymentMethods? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.paymentMethods = paymentMethods
            self.updatedAt = updatedAt
        }
    }
}
