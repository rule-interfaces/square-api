public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationDetails: Hashable, Sendable, JSON.Coded {
        public var cardDetails: Square.DestinationDetailsCardRefundDetails?
        public var cashDetails: Square.DestinationDetailsCashRefundDetails?
        public var externalDetails: Square.DestinationDetailsExternalRefundDetails?

        @inline(never)
        public init(
            cardDetails: Square.DestinationDetailsCardRefundDetails? = nil,
            cashDetails: Square.DestinationDetailsCashRefundDetails? = nil,
            externalDetails: Square.DestinationDetailsExternalRefundDetails? = nil
        ) {
            self.cardDetails = cardDetails
            self.cashDetails = cashDetails
            self.externalDetails = externalDetails
        }
    }
}
