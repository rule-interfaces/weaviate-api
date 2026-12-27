public import JSON
public import Weaviate_Types

extension Weaviate.Path {
    public struct Schema: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var schema: Weaviate.Path.Schema { .init(contract: contract) }
}

extension Weaviate.Path.Schema {
    public func get(consistency: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.Schema {
        try await self.contract.schema.get(WeaviateContracts.API.Schema.Request.GetHeaders(consistency: consistency))
    }

    public func create(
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
    ) async throws(Weaviate.Failure) -> Weaviate.Class {
        try await self.contract.schema.create(
            WeaviateContracts.API.Schema.Request.Create(
                class: `class`,
                vectorConfig: vectorConfig,
                vectorIndexType: vectorIndexType,
                vectorIndexConfig: vectorIndexConfig,
                shardingConfig: shardingConfig,
                replicationConfig: replicationConfig,
                invertedIndexConfig: invertedIndexConfig,
                multiTenancyConfig: multiTenancyConfig,
                objectTtlConfig: objectTtlConfig,
                vectorizer: vectorizer,
                moduleConfig: moduleConfig,
                description: description,
                properties: properties
            )
        )
    }
}
