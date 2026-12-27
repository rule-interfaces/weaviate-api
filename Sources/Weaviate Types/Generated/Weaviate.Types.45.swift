import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Class: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorConfig")
        public var vectorConfig: [String: Weaviate.VectorConfig]?
        @Named("vectorIndexType")
        public var vectorIndexType: String?
        @Named("vectorIndexConfig")
        public var vectorIndexConfig: JSON?
        @Named("shardingConfig")
        public var shardingConfig: JSON?
        @Named("replicationConfig")
        public var replicationConfig: Weaviate.ReplicationConfig?
        @Named("invertedIndexConfig")
        public var invertedIndexConfig: Weaviate.InvertedIndexConfig?
        @Named("multiTenancyConfig")
        public var multiTenancyConfig: Weaviate.MultiTenancyConfig?
        @Named("objectTtlConfig")
        public var objectTtlConfig: Weaviate.ObjectTtlConfig?
        public var vectorizer: String?
        @Named("moduleConfig")
        public var moduleConfig: JSON?
        public var description: String?
        public var properties: [Weaviate.Property]?

        public init(
            class: String? = nil,
            vectorConfig: [String: Weaviate.VectorConfig]? = nil,
            vectorIndexType: String? = nil,
            vectorIndexConfig: JSON? = nil,
            shardingConfig: JSON? = nil,
            replicationConfig: Weaviate.ReplicationConfig? = nil,
            invertedIndexConfig: Weaviate.InvertedIndexConfig? = nil,
            multiTenancyConfig: Weaviate.MultiTenancyConfig? = nil,
            objectTtlConfig: Weaviate.ObjectTtlConfig? = nil,
            vectorizer: String? = nil,
            moduleConfig: JSON? = nil,
            description: String? = nil,
            properties: [Weaviate.Property]? = nil
        ) {
            self.`class` = `class`
            self.vectorConfig = vectorConfig
            self.vectorIndexType = vectorIndexType
            self.vectorIndexConfig = vectorIndexConfig
            self.shardingConfig = shardingConfig
            self.replicationConfig = replicationConfig
            self.invertedIndexConfig = invertedIndexConfig
            self.multiTenancyConfig = multiTenancyConfig
            self.objectTtlConfig = objectTtlConfig
            self.vectorizer = vectorizer
            self.moduleConfig = moduleConfig
            self.description = description
            self.properties = properties
        }
    }
}
