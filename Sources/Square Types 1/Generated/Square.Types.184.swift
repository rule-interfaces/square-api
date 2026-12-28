public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCollectionOptions: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var body: String
        public var inputType: Square.DataCollectionOptions.InputType
        public var collectedData: Square.CollectedData?

        public init(title: String, body: String, inputType: Square.DataCollectionOptions.InputType, collectedData: Square.CollectedData? = nil) {
            self.title = title
            self.body = body
            self.inputType = inputType
            self.collectedData = collectedData
        }
    }
}

extension Square.DataCollectionOptions.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "PHONE_NUMBER": .phoneNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .phoneNumber: "PHONE_NUMBER"
        case .other(let value): value
        }
    }
}

extension Square.DataCollectionOptions {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phoneNumber
        case other(String)
    }
}
