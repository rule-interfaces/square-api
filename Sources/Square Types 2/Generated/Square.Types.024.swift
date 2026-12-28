public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogObjectBatch: Hashable, Sendable, JSON.Coded {
        public var objects: [Square.CatalogObject]

        public init(objects: [Square.CatalogObject]) {
            self.objects = objects
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpsertCatalogObjectsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var objects: [Square.CatalogObject]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var idMappings: [Square.CatalogIdMapping]?

        public init(
            errors: [Square.Error]? = nil,
            objects: [Square.CatalogObject]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            idMappings: [Square.CatalogIdMapping]? = nil
        ) {
            self.errors = errors
            self.objects = objects
            self.updatedAt = updatedAt
            self.idMappings = idMappings
        }
    }
}
