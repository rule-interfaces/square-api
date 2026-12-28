public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhaseInput: Hashable, Sendable, JSON.Coded {
        public var ordinal: Int64
        public var orderTemplateId: String?

        public init(ordinal: Int64, orderTemplateId: String? = nil) {
            self.ordinal = ordinal
            self.orderTemplateId = orderTemplateId
        }
    }
}
