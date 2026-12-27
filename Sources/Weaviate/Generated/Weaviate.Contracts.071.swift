public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Replication.Replicate {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Replication.Replicate {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Weaviate.Path.Replication.Replicate.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Replication.Replicate.Item {
    public func get(includeHistory: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateDetailsReplicaResponse {
        try await self.contract.replication.replicate.get(id: self.id, WeaviateContracts.API.Replication.Replicate.Request.GetQuery(includeHistory: includeHistory))
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.replication.replicate.delete(id: self.id) }

    public func cancel() async throws(Weaviate.Failure) { try await self.contract.replication.replicate.cancel(id: self.id) }
}
