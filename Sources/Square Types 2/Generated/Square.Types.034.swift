public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateItemModifierListsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(errors: [Square.Error]? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.errors = errors
            self.updatedAt = updatedAt
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateItemTaxesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(errors: [Square.Error]? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.errors = errors
            self.updatedAt = updatedAt
        }
    }
}
