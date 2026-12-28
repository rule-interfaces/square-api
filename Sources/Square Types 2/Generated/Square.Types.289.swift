public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var card: Square.Card?
        public var entryMethod: String?
        public var cvvStatus: String?
        public var avsStatus: String?
        public var authResultCode: String?
        public var applicationIdentifier: String?
        public var applicationName: String?
        public var applicationCryptogram: String?
        public var verificationMethod: String?
        public var verificationResults: String?
        public var statementDescription: String?
        public var deviceDetails: Square.DeviceDetails?
        public var cardPaymentTimeline: Square.CardPaymentTimeline?
        public var refundRequiresCardPresence: Bool?
        public var errors: [Square.Error]?
        public var appliedCardSurchargeDetails: Square.CardSurchargeDetails?
        public var walletType: String?

        @inline(never)
        public init(
            status: String? = nil,
            card: Square.Card? = nil,
            entryMethod: String? = nil,
            cvvStatus: String? = nil,
            avsStatus: String? = nil,
            authResultCode: String? = nil,
            applicationIdentifier: String? = nil,
            applicationName: String? = nil,
            applicationCryptogram: String? = nil,
            verificationMethod: String? = nil,
            verificationResults: String? = nil,
            statementDescription: String? = nil,
            deviceDetails: Square.DeviceDetails? = nil,
            cardPaymentTimeline: Square.CardPaymentTimeline? = nil,
            refundRequiresCardPresence: Bool? = nil,
            errors: [Square.Error]? = nil,
            appliedCardSurchargeDetails: Square.CardSurchargeDetails? = nil,
            walletType: String? = nil
        ) {
            self.status = status
            self.card = card
            self.entryMethod = entryMethod
            self.cvvStatus = cvvStatus
            self.avsStatus = avsStatus
            self.authResultCode = authResultCode
            self.applicationIdentifier = applicationIdentifier
            self.applicationName = applicationName
            self.applicationCryptogram = applicationCryptogram
            self.verificationMethod = verificationMethod
            self.verificationResults = verificationResults
            self.statementDescription = statementDescription
            self.deviceDetails = deviceDetails
            self.cardPaymentTimeline = cardPaymentTimeline
            self.refundRequiresCardPresence = refundRequiresCardPresence
            self.errors = errors
            self.appliedCardSurchargeDetails = appliedCardSurchargeDetails
            self.walletType = walletType
        }
    }
}
