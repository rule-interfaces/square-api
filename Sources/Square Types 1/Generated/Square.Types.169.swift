public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElectronicMoneyDetails: Hashable, Sendable, JSON.Coded {
        public var felicaDetails: Square.FelicaDetails?

        public init(felicaDetails: Square.FelicaDetails? = nil) {
            self.felicaDetails = felicaDetails
        }
    }
}
