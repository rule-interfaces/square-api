public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxIds: Hashable, Sendable, JSON.Coded {
        public var euVat: String?
        public var frSiret: String?
        public var frNaf: String?
        public var esNif: String?
        public var jpQii: String?

        public init(euVat: String? = nil, frSiret: String? = nil, frNaf: String? = nil, esNif: String? = nil, jpQii: String? = nil) {
            self.euVat = euVat
            self.frSiret = frSiret
            self.frNaf = frNaf
            self.esNif = esNif
            self.jpQii = jpQii
        }
    }
}
