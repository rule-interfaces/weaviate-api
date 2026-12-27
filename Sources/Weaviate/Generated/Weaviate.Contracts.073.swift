public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Replication {
    public struct Scale: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication {
    public var scale: Weaviate.Path.Replication.Scale { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Scale {
    public func get(collection: String, replicationFactor: Int64) async throws(Weaviate.Failure) -> Weaviate.ReplicationScalePlan {
        try await self.contract.replication.scale.get(WeaviateContracts.API.Replication.Scale.Request.GetQuery(collection: collection, replicationFactor: replicationFactor))
    }

    public func create(
        planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        collection: String,
        shardScaleActions: [String: WeaviateContracts.API.Replication.Scale.Request.Create.ShardScaleActions]
    ) async throws(Weaviate.Failure) -> Weaviate.ReplicationScaleApplyResponse {
        try await self.contract.replication.scale.create(WeaviateContracts.API.Replication.Scale.Request.Create(planId: planId, collection: collection, shardScaleActions: shardScaleActions))
    }
}
