import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphQLQuery: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String?
        public var query: String?
        public var variables: JSON?

        public init(operationName: String? = nil, query: String? = nil, variables: JSON? = nil) {
            self.operationName = operationName
            self.query = query
            self.variables = variables
        }
    }
}
