public import Weaviate_Types

extension Weaviate.Path.Replication {
    public struct Rebalance: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication {
    public var rebalance: Weaviate.Path.Replication.Rebalance { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Rebalance {
    public func get(consistency: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.ReplicationRebalancePlan {
        try await self.contract.replication.rebalance.get(WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders(consistency: consistency))
    }

    public func create(sourceNodes: [String]? = nil, targetNodes: [String]? = nil, collections: [String]? = nil) async throws(Weaviate.Failure) -> Weaviate.ReplicationRebalanceCreateResponse {
        try await self.contract.replication.rebalance.create(WeaviateContracts.API.Replication.Rebalance.Request.Create(sourceNodes: sourceNodes, targetNodes: targetNodes, collections: collections))
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.replication.rebalance.delete() }
}
