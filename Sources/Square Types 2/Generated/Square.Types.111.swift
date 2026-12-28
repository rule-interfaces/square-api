public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccount: Hashable, Sendable, JSON.Coded {
        public var programId: String
        public var id: String?
        public var balance: Int64?
        public var lifetimePoints: Int64?
        public var customerId: String?
        public var enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mapping: Square.LoyaltyAccountMapping?
        public var expiringPointDeadlines: [Square.LoyaltyAccountExpiringPointDeadline]?

        public init(
            programId: String,
            id: String? = nil,
            balance: Int64? = nil,
            lifetimePoints: Int64? = nil,
            customerId: String? = nil,
            enrolledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mapping: Square.LoyaltyAccountMapping? = nil,
            expiringPointDeadlines: [Square.LoyaltyAccountExpiringPointDeadline]? = nil
        ) {
            self.programId = programId
            self.id = id
            self.balance = balance
            self.lifetimePoints = lifetimePoints
            self.customerId = customerId
            self.enrolledAt = enrolledAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.mapping = mapping
            self.expiringPointDeadlines = expiringPointDeadlines
        }
    }
}
