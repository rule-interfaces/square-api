public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var amountMoney: Square.Money?
        public var tipMoney: Square.Money?
        public var totalMoney: Square.Money?
        public var appFeeMoney: Square.Money?
        public var appFeeAllocations: [JSON]?
        public var approvedMoney: Square.Money?
        public var processingFee: [Square.ProcessingFee]?
        public var refundedMoney: Square.Money?
        public var status: String?
        public var delayDuration: String?
        public var delayAction: String?
        public var delayedUntil: String?
        public var sourceType: String?
        public var cardDetails: Square.CardPaymentDetails?
        public var cashDetails: Square.CashPaymentDetails?
        public var bankAccountDetails: Square.BankAccountPaymentDetails?
        public var electronicMoneyDetails: Square.ElectronicMoneyDetails?
        public var externalDetails: Square.ExternalPaymentDetails?
        public var walletDetails: Square.DigitalWalletDetails?
        public var buyNowPayLaterDetails: Square.BuyNowPayLaterDetails?
        public var squareAccountDetails: Square.SquareAccountDetails?
        public var locationId: String?
        public var orderId: String?
        public var referenceId: String?
        public var customerId: String?
        public var employeeId: String?
        public var teamMemberId: String?
        public var refundIds: [String]?
        public var riskEvaluation: Square.RiskEvaluation?
        public var terminalCheckoutId: String?
        public var buyerEmailAddress: String?
        public var billingAddress: Square.Address?
        public var shippingAddress: Square.Address?
        public var note: String?
        public var statementDescriptionIdentifier: String?
        public var capabilities: [String]?
        public var receiptNumber: String?
        public var receiptUrl: String?
        public var deviceDetails: Square.DeviceDetails?
        public var applicationDetails: Square.ApplicationDetails?
        public var buyerCurrencyExchange: JSON?
        public var isOfflinePayment: Bool?
        public var offlinePaymentDetails: Square.OfflinePaymentDetails?
        public var versionToken: String?

        @inline(never)
        public init(
            id: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            amountMoney: Square.Money? = nil,
            tipMoney: Square.Money? = nil,
            totalMoney: Square.Money? = nil,
            appFeeMoney: Square.Money? = nil,
            appFeeAllocations: [JSON]? = nil,
            approvedMoney: Square.Money? = nil,
            processingFee: [Square.ProcessingFee]? = nil,
            refundedMoney: Square.Money? = nil,
            status: String? = nil,
            delayDuration: String? = nil,
            delayAction: String? = nil,
            delayedUntil: String? = nil,
            sourceType: String? = nil,
            cardDetails: Square.CardPaymentDetails? = nil,
            cashDetails: Square.CashPaymentDetails? = nil,
            bankAccountDetails: Square.BankAccountPaymentDetails? = nil,
            electronicMoneyDetails: Square.ElectronicMoneyDetails? = nil,
            externalDetails: Square.ExternalPaymentDetails? = nil,
            walletDetails: Square.DigitalWalletDetails? = nil,
            buyNowPayLaterDetails: Square.BuyNowPayLaterDetails? = nil,
            squareAccountDetails: Square.SquareAccountDetails? = nil,
            locationId: String? = nil,
            orderId: String? = nil,
            referenceId: String? = nil,
            customerId: String? = nil,
            employeeId: String? = nil,
            teamMemberId: String? = nil,
            refundIds: [String]? = nil,
            riskEvaluation: Square.RiskEvaluation? = nil,
            terminalCheckoutId: String? = nil,
            buyerEmailAddress: String? = nil,
            billingAddress: Square.Address? = nil,
            shippingAddress: Square.Address? = nil,
            note: String? = nil,
            statementDescriptionIdentifier: String? = nil,
            capabilities: [String]? = nil,
            receiptNumber: String? = nil,
            receiptUrl: String? = nil,
            deviceDetails: Square.DeviceDetails? = nil,
            applicationDetails: Square.ApplicationDetails? = nil,
            buyerCurrencyExchange: JSON? = nil,
            isOfflinePayment: Bool? = nil,
            offlinePaymentDetails: Square.OfflinePaymentDetails? = nil,
            versionToken: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.amountMoney = amountMoney
            self.tipMoney = tipMoney
            self.totalMoney = totalMoney
            self.appFeeMoney = appFeeMoney
            self.appFeeAllocations = appFeeAllocations
            self.approvedMoney = approvedMoney
            self.processingFee = processingFee
            self.refundedMoney = refundedMoney
            self.status = status
            self.delayDuration = delayDuration
            self.delayAction = delayAction
            self.delayedUntil = delayedUntil
            self.sourceType = sourceType
            self.cardDetails = cardDetails
            self.cashDetails = cashDetails
            self.bankAccountDetails = bankAccountDetails
            self.electronicMoneyDetails = electronicMoneyDetails
            self.externalDetails = externalDetails
            self.walletDetails = walletDetails
            self.buyNowPayLaterDetails = buyNowPayLaterDetails
            self.squareAccountDetails = squareAccountDetails
            self.locationId = locationId
            self.orderId = orderId
            self.referenceId = referenceId
            self.customerId = customerId
            self.employeeId = employeeId
            self.teamMemberId = teamMemberId
            self.refundIds = refundIds
            self.riskEvaluation = riskEvaluation
            self.terminalCheckoutId = terminalCheckoutId
            self.buyerEmailAddress = buyerEmailAddress
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.note = note
            self.statementDescriptionIdentifier = statementDescriptionIdentifier
            self.capabilities = capabilities
            self.receiptNumber = receiptNumber
            self.receiptUrl = receiptUrl
            self.deviceDetails = deviceDetails
            self.applicationDetails = applicationDetails
            self.buyerCurrencyExchange = buyerCurrencyExchange
            self.isOfflinePayment = isOfflinePayment
            self.offlinePaymentDetails = offlinePaymentDetails
            self.versionToken = versionToken
        }
    }
}
