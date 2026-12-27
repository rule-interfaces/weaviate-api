import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var rel: String?
        public var name: String?
        @Named("documentationHref")
        public var documentationHref: String?

        public init(href: String? = nil, rel: String? = nil, name: String? = nil, documentationHref: String? = nil) {
            self.href = href
            self.rel = rel
            self.name = name
            self.documentationHref = documentationHref
        }
    }
}
