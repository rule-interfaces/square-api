public import Square_Types_1

extension Square {
    @frozen public struct Secret: Hashable, Sendable {
        public let text: Swift::String

        public init(_ text: Swift::String) {
            self.text = text
        }
    }
}

extension Square.Secret: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift::String) {
        self.init(value)
    }
}

extension Square.Secret: CustomStringConvertible, CustomReflectable {
    public var description: Swift::String { "hidden" }

    public var customMirror: Mirror { Mirror(self, children: []) }
}
