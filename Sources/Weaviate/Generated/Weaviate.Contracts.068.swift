public import Weaviate_Types

extension Weaviate.Path.Replication {
    public struct Replicate: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication {
    public var replicate: Weaviate.Path.Replication.Replicate { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Replicate {
    public func create(
        sourceNode: String,
        targetNode: String,
        collection: String,
        shard: String,
        type: WeaviateContracts.API.Replication.Replicate.Request.Create.TypeValue? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateReplicaResponse {
        try await self.contract.replication.replicate.create(
            WeaviateContracts.API.Replication.Replicate.Request.Create(sourceNode: sourceNode, targetNode: targetNode, collection: collection, shard: shard, type: type)
        )
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.replication.replicate.delete() }
}
