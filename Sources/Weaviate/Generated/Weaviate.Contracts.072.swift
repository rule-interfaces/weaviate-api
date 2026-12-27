public import Weaviate_Types

extension Weaviate.Path.Replication {
    public struct ShardingState: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication {
    public var shardingState: Weaviate.Path.Replication.ShardingState { .init(contract: contract) }
}

extension Weaviate.Path.Replication.ShardingState {
    public func get(collection: String? = nil, shard: String? = nil) async throws(Weaviate.Failure) -> Weaviate.ReplicationShardingStateResponse {
        try await self.contract.replication.shardingState.get(WeaviateContracts.API.Replication.ShardingState.Request.GetQuery(collection: collection, shard: shard))
    }
}
