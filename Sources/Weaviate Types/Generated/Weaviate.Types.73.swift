public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorResponse: Hashable, Sendable, JSON.Coded {
        public var error: [Weaviate.ErrorResponse.Error]?

        public init(error: [Weaviate.ErrorResponse.Error]? = nil) {
            self.error = error
        }
    }
}

extension Weaviate.ErrorResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
