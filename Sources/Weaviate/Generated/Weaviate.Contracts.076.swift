public import Weaviate_Types

extension Weaviate.Path.Replication.Rebalance {
    public struct Approve: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication.Rebalance {
    public var approve: Weaviate.Path.Replication.Rebalance.Approve { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Rebalance.Approve {
    public func create() async throws(Weaviate.Failure) { try await self.contract.replication.rebalance.approve.create() }
}
