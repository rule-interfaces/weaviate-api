public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRerank: Hashable, Sendable, JSON.Coded {
        public var property: String
        public var query: String?

        public init(property: String, query: String? = nil) {
            self.property = property
            self.query = query
        }
    }
}
