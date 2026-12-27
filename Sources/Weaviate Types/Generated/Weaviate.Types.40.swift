import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorConfig: Hashable, Sendable, JSON.Coded {
        public var vectorizer: JSON?
        @Named("vectorIndexType")
        public var vectorIndexType: String?
        @Named("vectorIndexConfig")
        public var vectorIndexConfig: JSON?

        public init(vectorizer: JSON? = nil, vectorIndexType: String? = nil, vectorIndexConfig: JSON? = nil) {
            self.vectorizer = vectorizer
            self.vectorIndexType = vectorIndexType
            self.vectorIndexConfig = vectorIndexConfig
        }
    }
}
