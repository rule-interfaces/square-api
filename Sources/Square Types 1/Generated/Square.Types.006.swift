public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttribute: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: JSON?
        public var version: Int64?
        public var visibility: Square.CustomAttribute.Visibility?
        public var definition: Square.CustomAttributeDefinition?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            key: String? = nil,
            value: JSON? = nil,
            version: Int64? = nil,
            visibility: Square.CustomAttribute.Visibility? = nil,
            definition: Square.CustomAttributeDefinition? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.key = key
            self.value = value
            self.version = version
            self.visibility = visibility
            self.definition = definition
            self.updatedAt = updatedAt
            self.createdAt = createdAt
        }
    }
}

extension Square.CustomAttribute.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIBILITY_HIDDEN": .visibilityHidden
            case "VISIBILITY_READ_ONLY": .visibilityReadOnly
            case "VISIBILITY_READ_WRITE_VALUES": .visibilityReadWriteValues
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visibilityHidden: "VISIBILITY_HIDDEN"
        case .visibilityReadOnly: "VISIBILITY_READ_ONLY"
        case .visibilityReadWriteValues: "VISIBILITY_READ_WRITE_VALUES"
        case .other(let value): value
        }
    }
}

extension Square.CustomAttribute {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visibilityHidden
        case visibilityReadOnly
        case visibilityReadWriteValues
        case other(String)
    }
}
