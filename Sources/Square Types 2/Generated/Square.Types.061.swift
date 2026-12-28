public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivity: Hashable, Sendable, JSON.Coded {
        public var type: Square.GiftCardActivity.TypeValue
        public var locationId: String
        public var id: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var giftCardId: String?
        public var giftCardGan: String?
        public var giftCardBalanceMoney: Square.Money?
        public var loadActivityDetails: Square.GiftCardActivityLoad?
        public var activateActivityDetails: Square.GiftCardActivityActivate?
        public var redeemActivityDetails: Square.GiftCardActivityRedeem?
        public var clearBalanceActivityDetails: Square.GiftCardActivityClearBalance?
        public var deactivateActivityDetails: Square.GiftCardActivityDeactivate?
        public var adjustIncrementActivityDetails: Square.GiftCardActivityAdjustIncrement?
        public var adjustDecrementActivityDetails: Square.GiftCardActivityAdjustDecrement?
        public var refundActivityDetails: Square.GiftCardActivityRefund?
        public var unlinkedActivityRefundActivityDetails: Square.GiftCardActivityUnlinkedActivityRefund?
        public var importActivityDetails: Square.GiftCardActivityImport?
        public var blockActivityDetails: Square.GiftCardActivityBlock?
        public var unblockActivityDetails: Square.GiftCardActivityUnblock?
        public var importReversalActivityDetails: Square.GiftCardActivityImportReversal?
        public var transferBalanceToActivityDetails: Square.GiftCardActivityTransferBalanceTo?
        public var transferBalanceFromActivityDetails: Square.GiftCardActivityTransferBalanceFrom?

        @inline(never)
        public init(
            type: Square.GiftCardActivity.TypeValue,
            locationId: String,
            id: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            giftCardId: String? = nil,
            giftCardGan: String? = nil,
            giftCardBalanceMoney: Square.Money? = nil,
            loadActivityDetails: Square.GiftCardActivityLoad? = nil,
            activateActivityDetails: Square.GiftCardActivityActivate? = nil,
            redeemActivityDetails: Square.GiftCardActivityRedeem? = nil,
            clearBalanceActivityDetails: Square.GiftCardActivityClearBalance? = nil,
            deactivateActivityDetails: Square.GiftCardActivityDeactivate? = nil,
            adjustIncrementActivityDetails: Square.GiftCardActivityAdjustIncrement? = nil,
            adjustDecrementActivityDetails: Square.GiftCardActivityAdjustDecrement? = nil,
            refundActivityDetails: Square.GiftCardActivityRefund? = nil,
            unlinkedActivityRefundActivityDetails: Square.GiftCardActivityUnlinkedActivityRefund? = nil,
            importActivityDetails: Square.GiftCardActivityImport? = nil,
            blockActivityDetails: Square.GiftCardActivityBlock? = nil,
            unblockActivityDetails: Square.GiftCardActivityUnblock? = nil,
            importReversalActivityDetails: Square.GiftCardActivityImportReversal? = nil,
            transferBalanceToActivityDetails: Square.GiftCardActivityTransferBalanceTo? = nil,
            transferBalanceFromActivityDetails: Square.GiftCardActivityTransferBalanceFrom? = nil
        ) {
            self.type = type
            self.locationId = locationId
            self.id = id
            self.createdAt = createdAt
            self.giftCardId = giftCardId
            self.giftCardGan = giftCardGan
            self.giftCardBalanceMoney = giftCardBalanceMoney
            self.loadActivityDetails = loadActivityDetails
            self.activateActivityDetails = activateActivityDetails
            self.redeemActivityDetails = redeemActivityDetails
            self.clearBalanceActivityDetails = clearBalanceActivityDetails
            self.deactivateActivityDetails = deactivateActivityDetails
            self.adjustIncrementActivityDetails = adjustIncrementActivityDetails
            self.adjustDecrementActivityDetails = adjustDecrementActivityDetails
            self.refundActivityDetails = refundActivityDetails
            self.unlinkedActivityRefundActivityDetails = unlinkedActivityRefundActivityDetails
            self.importActivityDetails = importActivityDetails
            self.blockActivityDetails = blockActivityDetails
            self.unblockActivityDetails = unblockActivityDetails
            self.importReversalActivityDetails = importReversalActivityDetails
            self.transferBalanceToActivityDetails = transferBalanceToActivityDetails
            self.transferBalanceFromActivityDetails = transferBalanceFromActivityDetails
        }
    }
}

extension Square.GiftCardActivity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATE": .activate
            case "LOAD": .load
            case "REDEEM": .redeem
            case "CLEAR_BALANCE": .clearBalance
            case "DEACTIVATE": .deactivate
            case "ADJUST_INCREMENT": .adjustIncrement
            case "ADJUST_DECREMENT": .adjustDecrement
            case "REFUND": .refund
            case "UNLINKED_ACTIVITY_REFUND": .unlinkedActivityRefund
            case "IMPORT": .`import`
            case "BLOCK": .block
            case "UNBLOCK": .unblock
            case "IMPORT_REVERSAL": .importReversal
            case "TRANSFER_BALANCE_FROM": .transferBalanceFrom
            case "TRANSFER_BALANCE_TO": .transferBalanceTo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activate: "ACTIVATE"
        case .load: "LOAD"
        case .redeem: "REDEEM"
        case .clearBalance: "CLEAR_BALANCE"
        case .deactivate: "DEACTIVATE"
        case .adjustIncrement: "ADJUST_INCREMENT"
        case .adjustDecrement: "ADJUST_DECREMENT"
        case .refund: "REFUND"
        case .unlinkedActivityRefund: "UNLINKED_ACTIVITY_REFUND"
        case .`import`: "IMPORT"
        case .block: "BLOCK"
        case .unblock: "UNBLOCK"
        case .importReversal: "IMPORT_REVERSAL"
        case .transferBalanceFrom: "TRANSFER_BALANCE_FROM"
        case .transferBalanceTo: "TRANSFER_BALANCE_TO"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activate
        case load
        case redeem
        case clearBalance
        case deactivate
        case adjustIncrement
        case adjustDecrement
        case refund
        case unlinkedActivityRefund
        case `import`
        case block
        case unblock
        case importReversal
        case transferBalanceFrom
        case transferBalanceTo
        case other(String)
    }
}
