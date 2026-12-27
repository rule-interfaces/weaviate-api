import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyIndexStatus: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("dataType")
        public var dataType: String?
        public var description: String?
        public var indexes: [Weaviate.IndexStatus]?

        public init(name: String? = nil, dataType: String? = nil, description: String? = nil, indexes: [Weaviate.IndexStatus]? = nil) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.indexes = indexes
        }
    }
}
