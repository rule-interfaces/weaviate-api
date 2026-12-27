public import Weaviate_Types

extension Weaviate.Path.Replication.Rebalance {
    public struct Stop: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Replication.Rebalance {
    public var stop: Weaviate.Path.Replication.Rebalance.Stop { .init(contract: contract) }
}

extension Weaviate.Path.Replication.Rebalance.Stop {
    public func create() async throws(Weaviate.Failure) { try await self.contract.replication.rebalance.stop.create() }
}
