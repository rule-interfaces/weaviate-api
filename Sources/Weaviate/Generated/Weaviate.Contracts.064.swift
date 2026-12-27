public import Weaviate_Types

extension Weaviate.Path.WellKnown {
    public struct Live: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.WellKnown {
    public var live: Weaviate.Path.WellKnown.Live { .init(contract: contract) }
}

extension Weaviate.Path.WellKnown.Live {
    public func get() async throws(Weaviate.Failure) { try await self.contract.wellKnown.live.get() }
}
