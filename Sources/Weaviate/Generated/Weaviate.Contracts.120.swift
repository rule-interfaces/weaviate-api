public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Shards: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema.Item {
    public var shards: Weaviate.Path.Schema.Item.Shards { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Schema.Item.Shards {
    public func list(tenant: String? = nil) async throws(Weaviate.Failure) -> [Weaviate.ShardStatusGetResponse] {
        try await self.contract.schema.shards.list(className: self.className, WeaviateContracts.API.Schema.Shards.Request.ListQuery(tenant: tenant))
    }
}
