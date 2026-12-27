public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizeResponse: Hashable, Sendable, JSON.Coded {
        public var indexed: [String]?
        public var query: [String]?

        public init(indexed: [String]? = nil, query: [String]? = nil) {
            self.indexed = indexed
            self.query = query
        }
    }
}
