public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutEntry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var payoutId: String
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Square.PayoutEntry.TypeValue?
        public var grossAmountMoney: Square.Money?
        public var feeAmountMoney: Square.Money?
        public var netAmountMoney: Square.Money?
        public var typeAppFeeRevenueDetails: Square.PaymentBalanceActivityAppFeeRevenueDetail?
        public var typeAppFeeRefundDetails: Square.PaymentBalanceActivityAppFeeRefundDetail?
        public var typeAutomaticSavingsDetails: Square.PaymentBalanceActivityAutomaticSavingsDetail?
        public var typeAutomaticSavingsReversedDetails: Square.PaymentBalanceActivityAutomaticSavingsReversedDetail?
        public var typeChargeDetails: Square.PaymentBalanceActivityChargeDetail?
        public var typeDepositFeeDetails: Square.PaymentBalanceActivityDepositFeeDetail?
        public var typeDepositFeeReversedDetails: Square.PaymentBalanceActivityDepositFeeReversedDetail?
        public var typeDisputeDetails: Square.PaymentBalanceActivityDisputeDetail?
        public var typeFeeDetails: Square.PaymentBalanceActivityFeeDetail?
        public var typeFreeProcessingDetails: Square.PaymentBalanceActivityFreeProcessingDetail?
        public var typeHoldAdjustmentDetails: Square.PaymentBalanceActivityHoldAdjustmentDetail?
        public var typeOpenDisputeDetails: Square.PaymentBalanceActivityOpenDisputeDetail?
        public var typeOtherDetails: Square.PaymentBalanceActivityOtherDetail?
        public var typeOtherAdjustmentDetails: Square.PaymentBalanceActivityOtherAdjustmentDetail?
        public var typeRefundDetails: Square.PaymentBalanceActivityRefundDetail?
        public var typeReleaseAdjustmentDetails: Square.PaymentBalanceActivityReleaseAdjustmentDetail?
        public var typeReserveHoldDetails: Square.PaymentBalanceActivityReserveHoldDetail?
        public var typeReserveReleaseDetails: Square.PaymentBalanceActivityReserveReleaseDetail?
        public var typeSquareCapitalPaymentDetails: Square.PaymentBalanceActivitySquareCapitalPaymentDetail?
        public var typeSquareCapitalReversedPaymentDetails: Square.PaymentBalanceActivitySquareCapitalReversedPaymentDetail?
        public var typeTaxOnFeeDetails: Square.PaymentBalanceActivityTaxOnFeeDetail?
        public var typeThirdPartyFeeDetails: Square.PaymentBalanceActivityThirdPartyFeeDetail?
        public var typeThirdPartyFeeRefundDetails: Square.PaymentBalanceActivityThirdPartyFeeRefundDetail?
        public var typeSquarePayrollTransferDetails: Square.PaymentBalanceActivitySquarePayrollTransferDetail?
        public var typeSquarePayrollTransferReversedDetails: Square.PaymentBalanceActivitySquarePayrollTransferReversedDetail?

        @inline(never)
        public init(
            id: String,
            payoutId: String,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Square.PayoutEntry.TypeValue? = nil,
            grossAmountMoney: Square.Money? = nil,
            feeAmountMoney: Square.Money? = nil,
            netAmountMoney: Square.Money? = nil,
            typeAppFeeRevenueDetails: Square.PaymentBalanceActivityAppFeeRevenueDetail? = nil,
            typeAppFeeRefundDetails: Square.PaymentBalanceActivityAppFeeRefundDetail? = nil,
            typeAutomaticSavingsDetails: Square.PaymentBalanceActivityAutomaticSavingsDetail? = nil,
            typeAutomaticSavingsReversedDetails: Square.PaymentBalanceActivityAutomaticSavingsReversedDetail? = nil,
            typeChargeDetails: Square.PaymentBalanceActivityChargeDetail? = nil,
            typeDepositFeeDetails: Square.PaymentBalanceActivityDepositFeeDetail? = nil,
            typeDepositFeeReversedDetails: Square.PaymentBalanceActivityDepositFeeReversedDetail? = nil,
            typeDisputeDetails: Square.PaymentBalanceActivityDisputeDetail? = nil,
            typeFeeDetails: Square.PaymentBalanceActivityFeeDetail? = nil,
            typeFreeProcessingDetails: Square.PaymentBalanceActivityFreeProcessingDetail? = nil,
            typeHoldAdjustmentDetails: Square.PaymentBalanceActivityHoldAdjustmentDetail? = nil,
            typeOpenDisputeDetails: Square.PaymentBalanceActivityOpenDisputeDetail? = nil,
            typeOtherDetails: Square.PaymentBalanceActivityOtherDetail? = nil,
            typeOtherAdjustmentDetails: Square.PaymentBalanceActivityOtherAdjustmentDetail? = nil,
            typeRefundDetails: Square.PaymentBalanceActivityRefundDetail? = nil,
            typeReleaseAdjustmentDetails: Square.PaymentBalanceActivityReleaseAdjustmentDetail? = nil,
            typeReserveHoldDetails: Square.PaymentBalanceActivityReserveHoldDetail? = nil,
            typeReserveReleaseDetails: Square.PaymentBalanceActivityReserveReleaseDetail? = nil,
            typeSquareCapitalPaymentDetails: Square.PaymentBalanceActivitySquareCapitalPaymentDetail? = nil,
            typeSquareCapitalReversedPaymentDetails: Square.PaymentBalanceActivitySquareCapitalReversedPaymentDetail? = nil,
            typeTaxOnFeeDetails: Square.PaymentBalanceActivityTaxOnFeeDetail? = nil,
            typeThirdPartyFeeDetails: Square.PaymentBalanceActivityThirdPartyFeeDetail? = nil,
            typeThirdPartyFeeRefundDetails: Square.PaymentBalanceActivityThirdPartyFeeRefundDetail? = nil,
            typeSquarePayrollTransferDetails: Square.PaymentBalanceActivitySquarePayrollTransferDetail? = nil,
            typeSquarePayrollTransferReversedDetails: Square.PaymentBalanceActivitySquarePayrollTransferReversedDetail? = nil
        ) {
            self.id = id
            self.payoutId = payoutId
            self.effectiveAt = effectiveAt
            self.type = type
            self.grossAmountMoney = grossAmountMoney
            self.feeAmountMoney = feeAmountMoney
            self.netAmountMoney = netAmountMoney
            self.typeAppFeeRevenueDetails = typeAppFeeRevenueDetails
            self.typeAppFeeRefundDetails = typeAppFeeRefundDetails
            self.typeAutomaticSavingsDetails = typeAutomaticSavingsDetails
            self.typeAutomaticSavingsReversedDetails = typeAutomaticSavingsReversedDetails
            self.typeChargeDetails = typeChargeDetails
            self.typeDepositFeeDetails = typeDepositFeeDetails
            self.typeDepositFeeReversedDetails = typeDepositFeeReversedDetails
            self.typeDisputeDetails = typeDisputeDetails
            self.typeFeeDetails = typeFeeDetails
            self.typeFreeProcessingDetails = typeFreeProcessingDetails
            self.typeHoldAdjustmentDetails = typeHoldAdjustmentDetails
            self.typeOpenDisputeDetails = typeOpenDisputeDetails
            self.typeOtherDetails = typeOtherDetails
            self.typeOtherAdjustmentDetails = typeOtherAdjustmentDetails
            self.typeRefundDetails = typeRefundDetails
            self.typeReleaseAdjustmentDetails = typeReleaseAdjustmentDetails
            self.typeReserveHoldDetails = typeReserveHoldDetails
            self.typeReserveReleaseDetails = typeReserveReleaseDetails
            self.typeSquareCapitalPaymentDetails = typeSquareCapitalPaymentDetails
            self.typeSquareCapitalReversedPaymentDetails = typeSquareCapitalReversedPaymentDetails
            self.typeTaxOnFeeDetails = typeTaxOnFeeDetails
            self.typeThirdPartyFeeDetails = typeThirdPartyFeeDetails
            self.typeThirdPartyFeeRefundDetails = typeThirdPartyFeeRefundDetails
            self.typeSquarePayrollTransferDetails = typeSquarePayrollTransferDetails
            self.typeSquarePayrollTransferReversedDetails = typeSquarePayrollTransferReversedDetails
        }
    }
}

extension Square.PayoutEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUSTMENT": .adjustment
            case "APP_FEE_REFUND": .appFeeRefund
            case "APP_FEE_REVENUE": .appFeeRevenue
            case "AUTOMATIC_SAVINGS": .automaticSavings
            case "AUTOMATIC_SAVINGS_REVERSED": .automaticSavingsReversed
            case "CHARGE": .charge
            case "DEPOSIT_FEE": .depositFee
            case "DEPOSIT_FEE_REVERSED": .depositFeeReversed
            case "DISPUTE": .dispute
            case "ESCHEATMENT": .escheatment
            case "FEE": .fee
            case "FREE_PROCESSING": .freeProcessing
            case "HOLD_ADJUSTMENT": .holdAdjustment
            case "INITIAL_BALANCE_CHANGE": .initialBalanceChange
            case "MONEY_TRANSFER": .moneyTransfer
            case "MONEY_TRANSFER_REVERSAL": .moneyTransferReversal
            case "OPEN_DISPUTE": .openDispute
            case "OTHER": .other
            case "OTHER_ADJUSTMENT": .otherAdjustment
            case "PAID_SERVICE_FEE": .paidServiceFee
            case "PAID_SERVICE_FEE_REFUND": .paidServiceFeeRefund
            case "REDEMPTION_CODE": .redemptionCode
            case "REFUND": .refund
            case "RELEASE_ADJUSTMENT": .releaseAdjustment
            case "RESERVE_HOLD": .reserveHold
            case "RESERVE_RELEASE": .reserveRelease
            case "RETURNED_PAYOUT": .returnedPayout
            case "SQUARE_CAPITAL_PAYMENT": .squareCapitalPayment
            case "SQUARE_CAPITAL_REVERSED_PAYMENT": .squareCapitalReversedPayment
            case "SUBSCRIPTION_FEE": .subscriptionFee
            case "SUBSCRIPTION_FEE_PAID_REFUND": .subscriptionFeePaidRefund
            case "SUBSCRIPTION_FEE_REFUND": .subscriptionFeeRefund
            case "TAX_ON_FEE": .taxOnFee
            case "THIRD_PARTY_FEE": .thirdPartyFee
            case "THIRD_PARTY_FEE_REFUND": .thirdPartyFeeRefund
            case "PAYOUT": .payout
            case "AUTOMATIC_BITCOIN_CONVERSIONS": .automaticBitcoinConversions
            case "AUTOMATIC_BITCOIN_CONVERSIONS_REVERSED": .automaticBitcoinConversionsReversed
            case "CREDIT_CARD_REPAYMENT": .creditCardRepayment
            case "CREDIT_CARD_REPAYMENT_REVERSED": .creditCardRepaymentReversed
            case "LOCAL_OFFERS_CASHBACK": .localOffersCashback
            case "LOCAL_OFFERS_FEE": .localOffersFee
            case "PERCENTAGE_PROCESSING_ENROLLMENT": .percentageProcessingEnrollment
            case "PERCENTAGE_PROCESSING_DEACTIVATION": .percentageProcessingDeactivation
            case "PERCENTAGE_PROCESSING_REPAYMENT": .percentageProcessingRepayment
            case "PERCENTAGE_PROCESSING_REPAYMENT_REVERSED": .percentageProcessingRepaymentReversed
            case "PROCESSING_FEE": .processingFee
            case "PROCESSING_FEE_REFUND": .processingFeeRefund
            case "UNDO_PROCESSING_FEE_REFUND": .undoProcessingFeeRefund
            case "GIFT_CARD_LOAD_FEE": .giftCardLoadFee
            case "GIFT_CARD_LOAD_FEE_REFUND": .giftCardLoadFeeRefund
            case "UNDO_GIFT_CARD_LOAD_FEE_REFUND": .undoGiftCardLoadFeeRefund
            case "BALANCE_FOLDERS_TRANSFER": .balanceFoldersTransfer
            case "BALANCE_FOLDERS_TRANSFER_REVERSED": .balanceFoldersTransferReversed
            case "GIFT_CARD_POOL_TRANSFER": .giftCardPoolTransfer
            case "GIFT_CARD_POOL_TRANSFER_REVERSED": .giftCardPoolTransferReversed
            case "SQUARE_PAYROLL_TRANSFER": .squarePayrollTransfer
            case "SQUARE_PAYROLL_TRANSFER_REVERSED": .squarePayrollTransferReversed
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "ADJUSTMENT"
        case .appFeeRefund: "APP_FEE_REFUND"
        case .appFeeRevenue: "APP_FEE_REVENUE"
        case .automaticSavings: "AUTOMATIC_SAVINGS"
        case .automaticSavingsReversed: "AUTOMATIC_SAVINGS_REVERSED"
        case .charge: "CHARGE"
        case .depositFee: "DEPOSIT_FEE"
        case .depositFeeReversed: "DEPOSIT_FEE_REVERSED"
        case .dispute: "DISPUTE"
        case .escheatment: "ESCHEATMENT"
        case .fee: "FEE"
        case .freeProcessing: "FREE_PROCESSING"
        case .holdAdjustment: "HOLD_ADJUSTMENT"
        case .initialBalanceChange: "INITIAL_BALANCE_CHANGE"
        case .moneyTransfer: "MONEY_TRANSFER"
        case .moneyTransferReversal: "MONEY_TRANSFER_REVERSAL"
        case .openDispute: "OPEN_DISPUTE"
        case .other: "OTHER"
        case .otherAdjustment: "OTHER_ADJUSTMENT"
        case .paidServiceFee: "PAID_SERVICE_FEE"
        case .paidServiceFeeRefund: "PAID_SERVICE_FEE_REFUND"
        case .redemptionCode: "REDEMPTION_CODE"
        case .refund: "REFUND"
        case .releaseAdjustment: "RELEASE_ADJUSTMENT"
        case .reserveHold: "RESERVE_HOLD"
        case .reserveRelease: "RESERVE_RELEASE"
        case .returnedPayout: "RETURNED_PAYOUT"
        case .squareCapitalPayment: "SQUARE_CAPITAL_PAYMENT"
        case .squareCapitalReversedPayment: "SQUARE_CAPITAL_REVERSED_PAYMENT"
        case .subscriptionFee: "SUBSCRIPTION_FEE"
        case .subscriptionFeePaidRefund: "SUBSCRIPTION_FEE_PAID_REFUND"
        case .subscriptionFeeRefund: "SUBSCRIPTION_FEE_REFUND"
        case .taxOnFee: "TAX_ON_FEE"
        case .thirdPartyFee: "THIRD_PARTY_FEE"
        case .thirdPartyFeeRefund: "THIRD_PARTY_FEE_REFUND"
        case .payout: "PAYOUT"
        case .automaticBitcoinConversions: "AUTOMATIC_BITCOIN_CONVERSIONS"
        case .automaticBitcoinConversionsReversed: "AUTOMATIC_BITCOIN_CONVERSIONS_REVERSED"
        case .creditCardRepayment: "CREDIT_CARD_REPAYMENT"
        case .creditCardRepaymentReversed: "CREDIT_CARD_REPAYMENT_REVERSED"
        case .localOffersCashback: "LOCAL_OFFERS_CASHBACK"
        case .localOffersFee: "LOCAL_OFFERS_FEE"
        case .percentageProcessingEnrollment: "PERCENTAGE_PROCESSING_ENROLLMENT"
        case .percentageProcessingDeactivation: "PERCENTAGE_PROCESSING_DEACTIVATION"
        case .percentageProcessingRepayment: "PERCENTAGE_PROCESSING_REPAYMENT"
        case .percentageProcessingRepaymentReversed: "PERCENTAGE_PROCESSING_REPAYMENT_REVERSED"
        case .processingFee: "PROCESSING_FEE"
        case .processingFeeRefund: "PROCESSING_FEE_REFUND"
        case .undoProcessingFeeRefund: "UNDO_PROCESSING_FEE_REFUND"
        case .giftCardLoadFee: "GIFT_CARD_LOAD_FEE"
        case .giftCardLoadFeeRefund: "GIFT_CARD_LOAD_FEE_REFUND"
        case .undoGiftCardLoadFeeRefund: "UNDO_GIFT_CARD_LOAD_FEE_REFUND"
        case .balanceFoldersTransfer: "BALANCE_FOLDERS_TRANSFER"
        case .balanceFoldersTransferReversed: "BALANCE_FOLDERS_TRANSFER_REVERSED"
        case .giftCardPoolTransfer: "GIFT_CARD_POOL_TRANSFER"
        case .giftCardPoolTransferReversed: "GIFT_CARD_POOL_TRANSFER_REVERSED"
        case .squarePayrollTransfer: "SQUARE_PAYROLL_TRANSFER"
        case .squarePayrollTransferReversed: "SQUARE_PAYROLL_TRANSFER_REVERSED"
        case .otherValue(let value): value
        }
    }
}

extension Square.PayoutEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case appFeeRefund
        case appFeeRevenue
        case automaticSavings
        case automaticSavingsReversed
        case charge
        case depositFee
        case depositFeeReversed
        case dispute
        case escheatment
        case fee
        case freeProcessing
        case holdAdjustment
        case initialBalanceChange
        case moneyTransfer
        case moneyTransferReversal
        case openDispute
        case other
        case otherAdjustment
        case paidServiceFee
        case paidServiceFeeRefund
        case redemptionCode
        case refund
        case releaseAdjustment
        case reserveHold
        case reserveRelease
        case returnedPayout
        case squareCapitalPayment
        case squareCapitalReversedPayment
        case subscriptionFee
        case subscriptionFeePaidRefund
        case subscriptionFeeRefund
        case taxOnFee
        case thirdPartyFee
        case thirdPartyFeeRefund
        case payout
        case automaticBitcoinConversions
        case automaticBitcoinConversionsReversed
        case creditCardRepayment
        case creditCardRepaymentReversed
        case localOffersCashback
        case localOffersFee
        case percentageProcessingEnrollment
        case percentageProcessingDeactivation
        case percentageProcessingRepayment
        case percentageProcessingRepaymentReversed
        case processingFee
        case processingFeeRefund
        case undoProcessingFeeRefund
        case giftCardLoadFee
        case giftCardLoadFeeRefund
        case undoGiftCardLoadFeeRefund
        case balanceFoldersTransfer
        case balanceFoldersTransferReversed
        case giftCardPoolTransfer
        case giftCardPoolTransferReversed
        case squarePayrollTransfer
        case squarePayrollTransferReversed
        case otherValue(String)
    }
}
