public import Coder
public import IETF_RFC_3339
import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.GiftCards {
    public struct Activities: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.GiftCards {
    public var activities: Square.Path.GiftCards.Activities { .init(contract: contract) }
}

extension Square.Path.GiftCards.Activities {
    public func list(
        giftCardId: String? = nil,
        type: String? = nil,
        locationId: String? = nil,
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        sortOrder: String? = nil
    ) async throws(Square.Failure) -> Square.ListGiftCardActivitiesResponse {
        try await self.contract.giftCards.activities.list(
            SquareContracts2.GiftCards.Activities.Request.ListQuery(
                giftCardId: giftCardId,
                type: type,
                locationId: locationId,
                beginTime: beginTime,
                endTime: endTime,
                limit: limit,
                cursor: cursor,
                sortOrder: sortOrder
            )
        )
    }

    public func create(idempotencyKey: String, giftCardActivity: Square.GiftCardActivity) async throws(Square.Failure) -> Square.CreateGiftCardActivityResponse {
        try await self.contract.giftCards.activities.create(SquareContracts2.GiftCards.Activities.Request.Create(idempotencyKey: idempotencyKey, giftCardActivity: giftCardActivity))
    }
}
