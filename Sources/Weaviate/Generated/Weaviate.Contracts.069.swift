public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Replication.Replicate {
    public struct ForceDelete: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication.Replicate {
    public var forceDelete: Weaviate.Path.Replication.Replicate.ForceDelete { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Replicate.ForceDelete {
    public func create(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        collection: String? = nil,
        shard: String? = nil,
        node: String? = nil,
        dryRun: Bool? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateForceDeleteResponse {
        try await self.contract.replication.replicate.forceDelete.create(
            WeaviateContracts.API.Replication.Replicate.ForceDelete.Request.Create(id: id, collection: collection, shard: shard, node: node, dryRun: dryRun)
        )
    }
}
