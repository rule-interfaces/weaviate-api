public import Weaviate_Types

extension Weaviate.Path.WellKnown {
    public struct Ready: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.WellKnown {
    public var ready: Weaviate.Path.WellKnown.Ready { .init(contract: contract) }
}

extension Weaviate.Path.WellKnown.Ready {
    public func get() async throws(Weaviate.Failure) { try await self.contract.wellKnown.ready.get() }
}
