public import Weaviate_Types

extension Weaviate.Path.Replication.Replicate {
    public struct List: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication.Replicate {
    public var list: Weaviate.Path.Replication.Replicate.List { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Replicate.List {
    public func get(
        targetNode: String? = nil,
        collection: String? = nil,
        shard: String? = nil,
        includeHistory: Bool? = nil
    ) async throws(Weaviate.Failure) -> [Weaviate.ReplicationReplicateDetailsReplicaResponse] {
        try await self.contract.replication.replicate.list.get(
            WeaviateContracts.API.Replication.Replicate.List.Request.GetQuery(targetNode: targetNode, collection: collection, shard: shard, includeHistory: includeHistory)
        )
    }
}
