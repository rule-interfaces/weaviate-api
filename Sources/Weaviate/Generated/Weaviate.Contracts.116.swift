public import JSON
public import Weaviate_Types

extension Weaviate.Path.Schema {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema {
    public func callAsFunction(_ className: String) -> Weaviate.Path.Schema.Item { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Schema.Item {
    public func get(consistency: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.Class {
        try await self.contract.schema.get(className: self.className, WeaviateContracts.API.Schema.Request.GetClassNameHeaders(consistency: consistency))
    }

    public func update(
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
        try await self.contract.schema.update(
            className: self.className,
            WeaviateContracts.API.Schema.Request.Update(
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

    public func delete() async throws(Weaviate.Failure) { try await self.contract.schema.delete(className: self.className) }
}
