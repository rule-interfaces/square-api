public import IETF_RFC_9110
public import Square_Types_1

extension Square {
    @frozen public struct Version: Hashable, Sendable {
        public let text: Swift::String

        public init(_ text: Swift::String) {
            self.text = text
        }
    }
}

extension Square.Version {
    public static var described: Self { .init("2026-12-16") }

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Square-Version") }
}
