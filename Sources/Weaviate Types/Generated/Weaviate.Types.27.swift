public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphQLResponse: Hashable, Sendable, JSON.Coded {
        public var data: [String: JSON]?
        public var errors: [Weaviate.GraphQLError]?

        public init(data: [String: JSON]? = nil, errors: [Weaviate.GraphQLError]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
