public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
        public var attributes: Square.DeviceAttributes
        public var id: String?
        public var components: [Square.Component]?
        public var status: Square.DeviceStatus?

        public init(attributes: Square.DeviceAttributes, id: String? = nil, components: [Square.Component]? = nil, status: Square.DeviceStatus? = nil) {
            self.attributes = attributes
            self.id = id
            self.components = components
            self.status = status
        }
    }
}
