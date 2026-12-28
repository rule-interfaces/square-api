public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutLocationSettings: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var customerNotesEnabled: Bool?
        public var policies: [Square.CheckoutLocationSettingsPolicy]?
        public var branding: Square.CheckoutLocationSettingsBranding?
        public var tipping: Square.CheckoutLocationSettingsTipping?
        public var coupons: Square.CheckoutLocationSettingsCoupons?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            locationId: String? = nil,
            customerNotesEnabled: Bool? = nil,
            policies: [Square.CheckoutLocationSettingsPolicy]? = nil,
            branding: Square.CheckoutLocationSettingsBranding? = nil,
            tipping: Square.CheckoutLocationSettingsTipping? = nil,
            coupons: Square.CheckoutLocationSettingsCoupons? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.locationId = locationId
            self.customerNotesEnabled = customerNotesEnabled
            self.policies = policies
            self.branding = branding
            self.tipping = tipping
            self.coupons = coupons
            self.updatedAt = updatedAt
        }
    }
}
