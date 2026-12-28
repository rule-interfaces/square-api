public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogEcomSeoData: Hashable, Sendable, JSON.Coded {
        public var pageTitle: String?
        public var pageDescription: String?
        public var permalink: String?

        public init(pageTitle: String? = nil, pageDescription: String? = nil, permalink: String? = nil) {
            self.pageTitle = pageTitle
            self.pageDescription = pageDescription
            self.permalink = permalink
        }
    }
}
