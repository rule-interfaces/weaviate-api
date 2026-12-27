public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Shard: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let shardName: String
    }
}

extension Weaviate.Path.Schema.Item {
    public func shard(_ shardName: String) -> Weaviate.Path.Schema.Item.Shard { .init(contract: contract, className: className, shardName: shardName) }
}

extension Weaviate.Path.Schema.Item.Shard {
    public func update(status: String? = nil) async throws(Weaviate.Failure) -> Weaviate.ShardStatus {
        try await self.contract.schema.shards.update(className: self.className, shardName: self.shardName, WeaviateContracts.API.Schema.Shards.Request.Update(status: status))
    }
}
