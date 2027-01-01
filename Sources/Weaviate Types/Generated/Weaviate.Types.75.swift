public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphQLError: Hashable, Sendable, JSON.Coded {
        public var locations: [Weaviate.GraphQLError.Locations]?
        public var message: String?
        public var path: [String]?

        public init(locations: [Weaviate.GraphQLError.Locations]? = nil, message: String? = nil, path: [String]? = nil) {
            self.locations = locations
            self.message = message
            self.path = path
        }
    }
}

extension Weaviate.GraphQLError {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var column: Int64?
        public var line: Int64?

        public init(column: Int64? = nil, line: Int64? = nil) {
            self.column = column
            self.line = line
        }
    }
}
